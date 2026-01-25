util.AddNetworkString("ixEquipmentInventorySync")
util.AddNetworkString("ixEquipmentInventoryEquip")
util.AddNetworkString("ixEquipmentInventoryDrop")
util.AddNetworkString("ixEquipmentInventoryMove")
util.AddNetworkString("ixEquipmentInventoryAction")
util.AddNetworkString("ixEquipmentInventoryClear")

-- NOTE: PlayerInteractItem неуместен в EquipmentInventory

local function Inventory_New(owner, callback)
	local query = mysql:Insert("ix_inventories")
		query:Insert("inventory_type", "equipment")
		query:Insert("character_id", owner)
		query:Callback(function(result, status, lastID)
			callback(ix.equipment.Create(lastID))
		end)
	query:Execute()
end

local function Inventory_Restore(invID, callback)
	local query = mysql:Select("ix_items")
		query:Select("item_id") query:Select("inventory_id") query:Select("unique_id")
		query:Select("data") query:Select("character_id") query:Select("player_id")
		query:Select("x") -- equip_slot_id
		query:Where("inventory_id", invID)
		query:Callback(function(result)
			local inventory = ix.equipment.Create(invID)

			if (istable(result) and result[1] ~= nil) then
				for _, item in ipairs(result) do
					local equip_slot_id = tonumber(item.x)
					if not equip_slot_id or equip_slot_id == 0 then continue end

					if not ix.equipment.GetSlotDataByID(equip_slot_id) then continue end
					if inventory.slots[equip_slot_id] then continue end

					local itemID = tonumber(item.item_id)
					if not itemID then continue end

					local item2 = ix.item.New(item.unique_id, itemID)
					if not item2 then continue end

					local playerID = tostring(item.player_id)
					local data = util.JSONToTable(item.data or "[]")
					if data then item2.data = util.JSONToTable(item.data or "[]") end

					item2.gridX, item2.gridY = 1, 1
					item2.invID = invID
					item2.characterID = tonumber(item.character_id)
					item2.playerID = (playerID == "" or playerID == "NULL") and nil or playerID
					item2.equip_slot_id = equip_slot_id

					inventory.slots[equip_slot_id] = item2
					if item2.OnRestored then item2:OnRestored(item2, invID) end
				end
			end

			callback(inventory)
		end)
	query:Execute()
end

hook.Add("CharacterLoaded", "helix.equipment_inventory", function(character)
	local client = character:GetPlayer()
	local index = character:GetEquipID()
	local charID = character:GetID()

	if index != 0 then
		local inventory = ix.equipment.inventories[index]

		if (inventory) then
			inventory:SetOwner(charID)
			inventory:Sync(client, charID)
		else
			Inventory_Restore(index, function(inv)
				inv:SetOwner(charID)

				if client:IsValid() then
					inv:Sync(client, charID)
				end
			end)
		end
	else
		Inventory_New(charID, function(inv)
			character:SetEquipID(inv:GetID())
			inv:SetOwner(charID)

			if client:IsValid() then
				inv:Sync(client, charID)
			end
		end)
	end
end)

-- Блокируем взаимодействие с предметом, если он не экипирован
-- Нельзя вызывать вне эквип-инвентаря, иначе будут ошибки.
hook.Add("CanPlayerInteractItem", "equipment_inventory", function( _, _, item )
	if isnumber(item) then
		local itemObject = ix.item.instances[item]
		if not itemObject or itemObject.equip_slot_id ~= nil then return false end
	elseif item.equip_slot_id ~= nil then return false end
end)

hook.Add("PostPlayerLoadout", "equipment_inventory", function(client)
	local character = client:GetCharacter()
	if not character then return end
	local equipment_inventory = character:GetEquipInventory()
	if not equipment_inventory then return end

	for slotID, item in equipment_inventory:Iter() do
		if item.OnLoadout then item:OnLoadout(client) end

		if item.attribBoosts then
			for attribKey, attribValue in pairs(item.attribBoosts) do
				character:AddBoost(item.uniqueID, attribKey, attribValue)
			end
		end
	end
end)

hook.Add("CharacterPreSave", "equipment_inventory", function(character)
	local equipment_inventory = character:GetEquipInventory()
	if not equipment_inventory then return end
	local client = character:GetPlayer()

	for slotID, item in equipment_inventory:Iter() do
		if item.OnSave then item:OnSave(client) end
	end
end)

-- hook.Add("DatabaseConnected", "equipment_inventory", function()
	-- if mysql.module == "mysqloo" then
		-- timer.Simple(3, function()
			-- local queryObj = mysql.connection:query("ALTER TABLE ix_items ADD COLUMN equip_slot TEXT, ADD COLUMN equip_slot_id INT(11);")
			-- queryObj:setOption(mysqloo.OPTION_NAMED_FIELDS)
			-- queryObj:start()
		-- end)
	-- else
		-- sql.Begin()
		-- sql.Query("ALTER TABLE ix_items ADD COLUMN equip_slot TEXT;")
		-- sql.Query("ALTER TABLE ix_items ADD COLUMN equip_slot_id INTEGER;")
		-- sql.Commit()
	-- end
-- end)

-- @nets

net.Receive("ixEquipmentInventoryEquip", function(_, client)
	if not client:Alive() then return end

	local character = client:GetCharacter()
	if not character then return end

	local charID = character:GetID()
	if charID == 0 then return end

	local slot_id = net.ReadUInt(8)
	local equip_data = ix.equipment.GetSlotDataByID(slot_id)
	if not equip_data then return end

	local item_id = net.ReadUInt(32)
	local item = ix.item.instances[item_id]
	if not item or not item.equip_slot or equip_data.slot ~= item.equip_slot then return end

	local old_inventory = ix.item.inventories[item.invID]

	if old_inventory and old_inventory.owner == charID then
		local new_invID = character:GetEquipID()
		local new_inventory = ix.equipment.inventories[new_invID]
		if not new_inventory or new_inventory:GetItemAt(slot_id) then return end
		if (item.CanEquip and item:CanEquip(client, character) == false) then return end
		old_inventory:Remove(item_id, false, true, true)
		if item.Equip then item:Equip(client) end

		item.invID = new_invID
		item.equip_slot_id = slot_id
		new_inventory.slots[slot_id] = item

		local query = mysql:Update("ix_items")
			query:Update("inventory_id", new_invID)
			query:Update("x", slot_id) -- equip_slot_id
			query:Where("item_id", item_id)
			query:Limit(1)
		query:Execute()

		net.Start("ixEquipmentInventoryEquip")
			net.WriteUInt(item_id, 32)
			net.WriteUInt(slot_id, 8)
		net.Send(client)

		hook.Run("PlayerInteractItem", client, "equip", item)
	end
end)

net.Receive("ixEquipmentInventoryDrop", function(_, client)
	if not client:Alive() then return end

	local item_id = net.ReadUInt(32)
	local item = ix.item.instances[item_id]
	if not item then return end

	ix.equipment.DropItem( item, client, true )
	hook.Run("PlayerInteractItem", client, "drop", item)
end)

net.Receive("ixEquipmentInventoryMove", function(_, client)
	if not client:Alive() then return end

	local character = client:GetCharacter()
	if not character then return end

	local charID = character:GetID()
	if charID == 0 then return end

	local item_id = net.ReadUInt(32)
	local item = ix.item.instances[item_id]
	if not item or not item.equip_slot then return end

	local new_invID = net.ReadUInt(32)
	local new_inventory = ix.item.inventories[new_invID]
	if not new_inventory then return end
	if new_inventory.owner ~= charID then return end
	local old_inventory = ix.equipment.inventories[item.invID]
	local slot_id = item.equip_slot_id

	if slot_id and old_inventory and old_inventory.owner == charID and old_inventory:GetItemAt(slot_id) then
		local x, y = net.ReadUInt(6), net.ReadUInt(6)
		if not new_inventory:CanItemFit(x, y, item.width, item.height, item) then return end
		if hook.Run("EquipmentInventory_MoveItem", item, old_inventory, new_inventory) == false then return end
		if item.CanUnequip and item:CanUnequip(client, character) == false then return end
		if item.Unequip then item:Unequip(client) end

		item.gridX, item.gridY = x, y
		item.invID = new_invID
		item.equip_slot_id = nil
		old_inventory.slots[slot_id] = nil

		for x2 = 0, item.width - 1 do
			for y2 = 0, item.height - 1 do
				new_inventory.slots[x + x2] = new_inventory.slots[x + x2] or {}
				new_inventory.slots[x + x2][y + y2] = item
			end
		end

		local query = mysql:Update("ix_items")
			query:Update("inventory_id", new_invID)
			query:Update("x", x) query:Update("y", y)
			query:Where("item_id", item.id)
			query:Limit(1)
		query:Execute()

		net.Start("ixEquipmentInventoryMove")
			net.WriteUInt(item_id, 32)
			net.WriteUInt(slot_id, 8)
			net.WriteUInt(new_invID, 32)
			net.WriteUInt(x, 6) net.WriteUInt(y, 6)
		net.Send(client)

		hook.Run("PlayerInteractItem", client, "move", item)
	end
end)

net.Receive("ixEquipmentInventoryAction", function(_, client)
	if not client:Alive() then return end

	if (IsValid(client.ixRagdoll)) then
		client:NotifyLocalized("notNow")
		return
	end

	local character = client:GetCharacter()
	if not character then return end

	local inventory_id = character:GetEquipID()
	local equipment_inventory = ix.equipment.inventories[inventory_id]
	if not equipment_inventory then return end

	local item_id = net.ReadUInt(32)
	local item = ix.item.instances[item_id]
	if not item or not item.equip_slot_id or IsValid(item.entity) then return end
	if not equipment_inventory:GetItemAt(item.equip_slot_id) then return end

	local action = net.ReadString()
	local callback = item.functions[action]
	if not callback then return end
	local data = net.ReadTable()

	-- NOTE: Данный хук не подойдет, нужен свой под equipment
	-- if hook.Run("CanPlayerInteractItem", client, action, item, data) == false then return end

	item.player = client

	if callback.OnCanRun and callback.OnCanRun(item, data) == false then
		item.player = nil
		return
	end

	hook.Run("PlayerInteractItem", client, action, item)

	local result
	local hook_fn = item.hooks[action]

	if hook_fn then
		result = hook_fn(item, data)
	end

	if result == nil then
		result = callback.OnRun(item, data)
	end

	hook_fn = item.postHooks[action]

	if hook_fn then
		hook_fn(item, result, data)
	end

	item.player = nil
end)

-- @functions

function ix.equipment.ClearItems(client)
	net.Start("ixEquipmentInventoryClear")
	net.Send(client)
end

function ix.equipment.EquipItem( item, client )
	local character = client:GetCharacter()
	local inventory_id = character:GetEquipID()
	local equipment_inventory = ix.equipment.inventories[inventory_id]
	if not equipment_inventory then return false end

	local old_inventory = ix.item.inventories[item.invID]
	if not old_inventory then return false end
	local slot_id = 0

	for _, v in ipairs(ix.equipment.slots) do
		if v.slot == item.equip_slot and not equipment_inventory.slots[ v.id ] then
			slot_id = v.id
			break
		end
	end

	if slot_id == 0 then return false end
	if (item.CanEquip and item:CanEquip(client, character) == false) then return false end
	local item_id = item.id
	old_inventory:Remove(item_id, false, true, true)
	if item.Equip then item:Equip(client) end

	item.invID = inventory_id
	item.equip_slot_id = slot_id
	equipment_inventory.slots[slot_id] = item

	local query = mysql:Update("ix_items")
		query:Update("inventory_id", inventory_id)
		query:Update("x", slot_id) -- equip_slot_id
		query:Where("item_id", item_id)
		query:Limit(1)
	query:Execute()

	net.Start("ixEquipmentInventoryEquip")
		net.WriteUInt(item_id, 32)
		net.WriteUInt(slot_id, 8)
	net.Send(client)

	hook.Run("PlayerInteractItem", client, "equip", item)
	return true
end

function ix.equipment.UnEquipItem( item, client )
	local slot_id = item.equip_slot_id
	local character = client:GetCharacter()
	local equipment_inventory = character:GetEquipInventory()
	if not equipment_inventory or not equipment_inventory:GetItemAt(slot_id) then return false end

	local new_inventory = character:GetInventory()
	local x, y = new_inventory:FindEmptySlot(item.width, item.height, true)
	if not x then return false end
	if item.CanUnequip and item:CanUnequip(client, character) == false then return end
	local new_invID = new_inventory.id
	if item.Unequip then item:Unequip(client) end

	item.gridX, item.gridY = x, y
	item.invID = new_invID
	item.equip_slot_id = nil
	equipment_inventory.slots[slot_id] = nil

	for x2 = 0, item.width - 1 do
		for y2 = 0, item.height - 1 do
			new_inventory.slots[x + x2] = new_inventory.slots[x + x2] or {}
			new_inventory.slots[x + x2][y + y2] = item
		end
	end

	local query = mysql:Update("ix_items")
		query:Update("inventory_id", new_invID)
		query:Update("x", x) query:Update("y", y)
		query:Where("item_id", item.id)
		query:Limit(1)
	query:Execute()

	net.Start("ixEquipmentInventoryMove")
		net.WriteUInt(item.id, 32)
		net.WriteUInt(slot_id, 8)
		net.WriteUInt(new_invID, 32)
		net.WriteUInt(x, 6) net.WriteUInt(y, 6)
	net.Send(client)

	hook.Run("PlayerInteractItem", client, "unequip", item)
end

function ix.equipment.RemoveItem( item, client )
	local slot_id = item.equip_slot_id
	if not slot_id then return false end

	local character = client:GetCharacter()
	if not character then return false end

	local equip_inv = character:GetEquipInventory()
	if not equip_inv then return end

	if item.OnRemoved then
		item:OnRemoved()
	end

	equip_inv.slots[slot_id] = nil
	ix.item.instances[item.id] = nil

	local query = mysql:Delete("ix_items")
		query:Where("item_id", item.id)
	query:Execute()

	net.Start("ixEquipmentInventoryDrop")
		net.WriteUInt(item.id, 32)
		net.WriteUInt(slot_id, 8)
	net.Send(client)

	hook.Run("PlayerInteractItem", client, "drop", item)
end

function ix.equipment.DropItem( item, client, bHook )
	local slot_id = item.equip_slot_id
	if not slot_id then return false end

	local character = client:GetCharacter()
	if not character then return false end

	local charID = character:GetID()
	if charID == 0 then return false end

	local old_inventory = ix.equipment.inventories[item.invID]

	if old_inventory and old_inventory.owner == charID then
		if not old_inventory:GetItemAt(slot_id) then return false end

		if bHook then
			item.player = client
			local hook_fn = item.hooks["drop"]
			if hook_fn then hook_fn(item) end
			hook_fn = item.postHooks["drop"]
			if hook_fn then hook_fn(item) end
			item.player = nil
		end

		item.invID = 0
		item.equip_slot_id = nil
		ix.item.inventories[0][item.id] = item
		old_inventory.slots[slot_id] = nil

		local query = mysql:Update("ix_items")
			query:Update("inventory_id", 0) query:Update("x", 0)
			query:Where("item_id", item.id) 
			query:Limit(1)
		query:Execute()

		net.Start("ixEquipmentInventoryDrop")
			net.WriteUInt(item.id, 32)
			net.WriteUInt(slot_id, 8)
		net.Send(client)

		item:Spawn(client)
		hook.Run("PlayerInteractItem", client, "drop", item)
		return true
	end

	return false
end