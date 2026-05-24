PLUGIN.name = "Equipments Inventory"
PLUGIN.author = "76561198019479709"
PLUGIN.description = ""

ix.char.RegisterVar("equipID", { field = "equipID", fieldType = ix.type.number, default = 0, isLocal = true, bNoDisplay = true })

ix.equipment = ix.equipment or { inventories = {}, SLOT_SIZE = 88, SLOT_GAP = 16 }
ix.equipment.slots = {}
ix.equipment.map = {}
ix.equipment.SLOT_SIZE = 88
ix.equipment.SLOT_GAP = 16

local SLOT_SIZE = ix.equipment.SLOT_SIZE
local SLOT_GAP = ix.equipment.SLOT_GAP

do
	local slots = ix.equipment.slots
	local map = ix.equipment.map

	function ix.equipment.RegisterSlots(data)
		local isServer = SERVER

		for k, v in ipairs(data) do
			if isServer then
				v.x, v.y, v.icon = nil, nil, nil
			else
				if v.icon and type(v.icon) ~= "IMaterial" then
					v.icon = nil
				end
			end

			v.index = k
			map[v.id] = v
			slots[k] = v
		end
	end

	function ix.equipment.GetSlotDataByID(id)
		return map[id]
	end
end

FindMetaTable("Player").GetEquipInventory = function(self)
    local character = self:GetCharacter()
    if not character then return end
    return ix.equipment.inventories[character:GetEquipID()]
end

ix.meta.character.GetEquipInventory = function(self)
	return ix.equipment.inventories[self:GetEquipID()]
end

local function MAT(name) return Material("equipment_plugin_icons/inventory/"..name..".png", "smooth") end
ix.equipment.RegisterSlots({
	{ w = 1, h = 1, x = 0, y = SLOT_SIZE + SLOT_GAP, slot = "backpack", id = 1, icon = MAT("inv_backpack") }, -- Рюкзак
	{ w = 1, h = 1, x = 0, y = (SLOT_SIZE + SLOT_GAP) * 2, slot = "bag", id = 2, icon = MAT("inv_bag") }, -- Малая сумка

	{ w = 1, h = 1, x = SLOT_SIZE + SLOT_GAP, y = 0, slot = "helmet", id = 3, icon = MAT("inv_cap") }, -- Шапка
	{ w = 1, h = 1, x = SLOT_SIZE + SLOT_GAP, y = SLOT_SIZE + SLOT_GAP, slot = "head_glasses", id = 4, icon = MAT("inv_glasses") }, -- Очки
	{ w = 1, h = 1, x = SLOT_SIZE + SLOT_GAP, y = (SLOT_SIZE + SLOT_GAP) * 2, slot = "unloading", id = 5, icon = MAT("inv_jacket") }, -- Куртка
	{ w = 1, h = 1, x = SLOT_SIZE + SLOT_GAP, y = (SLOT_SIZE + SLOT_GAP) * 3, slot = "armor", id = 6, icon = MAT("inv_armor") }, -- Броня
	{ w = 1, h = 1, x = SLOT_SIZE + SLOT_GAP, y = (SLOT_SIZE + SLOT_GAP) * 4, slot = "head_gasmask", id = 7, icon = MAT("inv_respirator") }, -- Противогаз

	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 2, y = 0, slot = "head_balaclava", id = 8, icon = MAT("inv_balaclava") }, -- Балаклава
	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 2, y = SLOT_SIZE + SLOT_GAP, slot = "head_mask", id = 9, icon = MAT("inv_mask") }, -- Маска
	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 2, y = (SLOT_SIZE + SLOT_GAP) * 2, slot = "hands", id = 10, icon = MAT("inv_gloves") }, -- Перчатки
	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 2, y = (SLOT_SIZE + SLOT_GAP) * 3, slot = "belt", id = 11, icon = MAT("inv_belt") }, -- Ремень
	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 2, y = (SLOT_SIZE + SLOT_GAP) * 4, slot = "legs", id = 12, icon = MAT("inv_pants") }, -- Штаны

	{ w = 2, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 3, y = 0, slot = "weapon_primary", id = 13, icon = MAT("mp5"), iconSizeW = 75, iconSizeH = SLOT_SIZE * 0.5 }, -- Автомат
	{ w = 2, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 3, y = SLOT_SIZE + SLOT_GAP, slot = "weapon_secondary", id = 14, icon = MAT("usp"), iconSizeW = 75, iconSizeH = SLOT_SIZE * 0.5 }, -- Пистолет
	{ w = 2, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 3, y = (SLOT_SIZE + SLOT_GAP) * 2, slot = "weapon_melee", id = 15, icon = MAT("baton"), iconSizeW = SLOT_SIZE, iconSizeH = SLOT_SIZE }, -- Холодное оружие

	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 3, y = (SLOT_SIZE + SLOT_GAP) * 3, slot = "radio", id = 16, icon = MAT("inv_radio_set") }, -- Радио
	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 3, y = (SLOT_SIZE + SLOT_GAP) * 4, slot = "armband", id = 17, icon = MAT("inv_bandage") }, -- Повязка

	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 4, y = (SLOT_SIZE + SLOT_GAP) * 3, slot = "patch", id = 18, icon = MAT("inv_drive") }, -- Погоны/Наплечники
	{ w = 1, h = 1, x = (SLOT_SIZE + SLOT_GAP) * 4, y = (SLOT_SIZE + SLOT_GAP) * 4, slot = "medal", id = 19, icon = MAT("inv_medal") }, -- Медаль
})

if SERVER then
	AddCSLuaFile("sh_meta.lua")
	include("sh_meta.lua")
	AddCSLuaFile("cl_derma.lua")
	include("sv_plugin.lua")
else
	include("sh_meta.lua")
	include("cl_derma.lua")
end

hook.Add("CanTransferItem", "equipment_inventory", function(itemObject, curInv, inventory)
	if itemObject.invID == 0 then return end
	if itemObject.isBag then return end

	local bagInventory
	if curInv and curInv.vars and curInv.vars.isBag then
		bagInventory = curInv
	elseif inventory and inventory.vars and inventory.vars.isBag then
		bagInventory = inventory
	end

	if not bagInventory then return end
	local equip_inventory = bagInventory:GetOwner()
	if not equip_inventory then return end

	local character = equip_inventory:GetCharacter()
	if not character then return end

	local equipment_inventory = character:GetEquipInventory()

	local bagItem
	for slotID, item in equipment_inventory:Iter() do
		if item.isBag and item:GetInventory():GetID() == bagInventory:GetID() then
			bagItem = item
			break
		end
	end

	-- print(bagInventory.vars.itemID)
	-- local bagItem = ix.item.instances[bagInventory.vars.itemID]
	if not bagItem then
		return
	end

	local equipment_inventory = ix.equipment.inventories[bagItem.invID]
	if equipment_inventory then
		print("[debug] Allow item transfer")
		return true
	end -- Если сумка экипирована в слот, то разрешаем переносить вещи

	-- local client = bagInventory:GetOwner()
	-- if not IsValid(client) then return false end
	-- local character = client:GetCharacter()

	-- local equipment_inventory = character and ix.equipment.inventories[character:GetEquipID()]
	-- if not equipment_inventory then return false end

	-- for k, v in pairs(equipment_inventory.slots) do
		-- if v.isBag and v:GetInventory():GetID() == bagInventory:GetID() then
			-- return true
		-- end
	-- end

	return false
end)

-- old_inventory = ix.equipment.inventories
-- new_inventory = ix.item.inventories
hook.Add("EquipmentInventory_MoveItem", "equipment_inventory_move_item", function(itemObject, old_inventory, new_inventory)
	print(itemObject, old_inventory, new_inventory)
	if itemObject.isBag and new_inventory.vars.isBag then return false end
end)

if CLIENT then
	net.Receive("ixEquipmentInventorySync", function()
		local invID = net.ReadUInt(32)
		local owner = net.ReadUInt(32)
		local encoded = net.ReadData(net.ReadUInt(16))
		local slots = pon.decode(util.Decompress(encoded))
		local inventory = ix.equipment.Create(invID)
		inventory:SetOwner(owner)

		for _, v in ipairs(slots) do
			local item = ix.item.New(v[2], v[3])
			item.data = {}

			if v[4] then
				item.data = v[4]
			end

			item.equip_slot_id = v[1]
			item.invID = invID
			inventory.slots[ v[1] ] = item
		end
	end)

	net.Receive("ixEquipmentInventoryEquip", function()
		local character = LocalPlayer():GetCharacter()
		if not character then return end

		local item_id = net.ReadUInt(32)
		local item = ix.item.instances[item_id]
		if not item then return end

		local invID = character:GetEquipID()
		local inventory = ix.equipment.inventories[invID]
		if not inventory then return end

		local slot_id = net.ReadUInt(8)
		item.invID = invID
		item.equip_slot_id = slot_id
		inventory.slots[slot_id] = item

		local panel = ix.gui.equipment_inventory

		if panel and panel:IsValid() then
			local panel2 = panel.slots[slot_id]
			panel2.isEmpty = false
			if IsValid(panel2.item) then panel2.item:Remove() end

			panel2:AddIcon( item, inventory.id )
			panel2.itemID = item.id
			panel2:SetHelixTooltip(function(tooltip)
				ix.hud.PopulateItemTooltip(tooltip, item)
			end)

			if item.isBag then
				local panel3 = ix.gui.inv_backpack_panel
				if not IsValid(panel3) then return end
				panel3:RebuildSlots()
			end
		end
	end)

	net.Receive("ixEquipmentInventoryDrop", function()
		local item_id = net.ReadUInt(32)
		local slot_id = net.ReadUInt(8)
		local item = ix.item.instances[item_id]
		local invID

		if item then
			invID = item.invID
			item.equip_slot_id = nil
			item.invID = 0
		end

		local character = LocalPlayer():GetCharacter()
		local inventory = character and character:GetEquipInventory()

		if not inventory and invID then
			inventory = ix.equipment.inventories[invID]
		end

		if inventory then
			inventory.slots[slot_id] = nil
		end

		local panel = ix.gui.equipment_inventory

		if panel and panel:IsValid() then
			local panel2 = panel.slots[slot_id]
			panel2.isEmpty = true
			if IsValid(panel2.item) then panel2.item:Remove() end

			if item.isBag then
				local panel3 = ix.gui.inv_backpack_panel
				if not IsValid(panel3) then return end
				panel3:RebuildSlots()
			end
		end
	end)

	net.Receive("ixEquipmentInventoryClear", function()
		local character = LocalPlayer():GetCharacter()
		local inventory = character and character:GetEquipInventory()
		if not inventory then return end

		for i = 1, #ix.equipment.slots do
			inventory.slots[ ix.equipment.slots[i].id ] = nil
		end

		local panel = ix.gui.equipment_inventory

		if panel and panel:IsValid() then
			local rebuildSlots = false

			for i = 1, #ix.equipment.slots do
				local panel2 = panel.slots[ ix.equipment.slots[i].id ]
				panel2.isEmpty = true
				if IsValid(panel2.item) then panel2.item:Remove() end

				if item.isBag then
					rebuildSlots = true
				end
			end

			if rebuildSlots then
				local panel3 = ix.gui.inv_backpack_panel
				if not IsValid(panel3) then return end
				panel3:RebuildSlots()
			end
		end
	end)

	net.Receive("ixEquipmentInventoryMove", function()
		local item = ix.item.instances[net.ReadUInt(32)]
		if not item then return end

		local slot_id = net.ReadUInt(8)
		local new_invID = net.ReadUInt(32)
		local old_inventory = ix.equipment.inventories[item.invID]
		local x, y = net.ReadUInt(6), net.ReadUInt(6)
		local character = LocalPlayer():GetCharacter()

		if not old_inventory then
			local invID = character and character:GetEquipID()
			old_inventory = invID and ix.equipment.inventories[invID]
		end

		if old_inventory then
			old_inventory.slots[slot_id] = nil
		end

		item.equip_slot_id = nil
		item.invID = new_invID
		local new_inventory = ix.item.inventories[new_invID]

		if not new_inventory then
			new_inventory = character and character:GetInventory()
		end

		if new_inventory then
			new_inventory.slots[x] = new_inventory.slots[x] or {}
			new_inventory.slots[x][y] = item
		end

		new_invID = character and new_invID == character:GetInventory():GetID() and 1 or new_invID
		local panel = ix.gui["inv" .. new_invID]

		if panel and panel:IsValid() then
			local icon = panel:AddIcon(item:GetModel() or "models/props_junk/popcan01a.mdl", x, y, item.width, item.height, item:GetSkin())

			if icon then
				icon:SetHelixTooltip(function(tooltip)
					ix.hud.PopulateItemTooltip(tooltip, item)
				end)

				icon.itemID = item.id
				panel.panels[item.id] = icon
			end
		end

		panel = ix.gui.equipment_inventory
		if panel and panel:IsValid() then
			local panel2 = panel.slots[slot_id]
			panel2.isEmpty = true
			if IsValid(panel2.item) then panel2.item:Remove() end

			if item.isBag then
				local panel3 = ix.gui.inv_backpack_panel
				if not IsValid(panel3) then return end
				panel3:RebuildSlots()
			end
		end
	end)
end