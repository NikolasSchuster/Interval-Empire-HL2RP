ITEM.name = "Backpack"
ITEM.description = "A backpack to hold items."
ITEM.model = "models/props_c17/suitcase001a.mdl"
ITEM.category = "Backpack"
ITEM.width = 1
ITEM.height = 1
ITEM.invWidth = 3
ITEM.invHeight = 2
ITEM.isBackpack = true
ITEM.isBag = true

ITEM.equip_slot = "backpack"

ITEM.functions.EquipUn = {
	name = "unequip",
	icon = CLIENT and "icon16/cross.png",

	OnRun = SERVER and function(item)
		ix.equipment.UnEquipItem( item, item.player )
		return false
	end,

	OnCanRun = function(item)
		if IsValid(item.entity) then return false end
		return item.equip_slot_id ~= nil
	end
}

ITEM.functions.Equip = {
	name = "equip",
	icon = CLIENT and "icon16/tick.png",

	OnRun = SERVER and function(item)
		ix.equipment.EquipItem( item, item.player )
		return false
	end,

	OnCanRun = function(item)
		if IsValid(item.entity) then return false end
		return item.equip_slot_id == nil
	end
}

-- NOTE: Не используется
-- ITEM.functions.combine = {
	-- OnRun = SERVER and function(item, data)
		-- ix.item.instances[data[1]]:Transfer(item:GetData("id"), nil, nil, item.player)

		-- return false
	-- end,
	-- OnCanRun = function(item, data)
		-- local index = item:GetData("id", "")

		-- if (index) then
			-- local inventory = ix.item.inventories[index]
			-- if not inventory then return false end

			-- local bagItem = ix.item.instances[inventory.vars.itemID]
			-- if not bagItem then return false end

			-- local equipment_inventory = ix.equipment.inventories[bagItem.invID]
			-- return equipment_inventory ~= nil
		-- end

		-- return false
	-- end
-- }

function ITEM:GetInventory()
	local index = self:GetData("id")

	if (index) then
		return ix.item.inventories[index]
	end
end

ITEM.GetInv = ITEM.GetInventory

if SERVER then
	ITEM.postHooks.drop = function(item, result)
		local query = mysql:Update("ix_inventories")
			query:Update("character_id", 0)
			query:Where("inventory_id", item:GetData("id"))
			query:Limit(1)
		query:Execute()
	end

	function ITEM:OnLoadout(client)
		if self.equip_slot_id ~= nil then
			self:Equip(client)
		end
	end

	function ITEM:Equip(client)
		if (self.bodyGroups) then
			local character = client:GetCharacter()
			local groups = {}

			for k, value in pairs(self.bodyGroups) do
				local index = client:FindBodygroupByName(k)

				if (index > -1) then
					groups[index] = value
				end
			end

			local newGroups = character:GetData("groups", {})

			for index, value in pairs(groups) do
				newGroups[index] = value
				client:SetBodygroup(index, value)
			end

			character:SetData("groups", newGroups)
		end
	end

	function ITEM:Unequip(client)
		if not self.bodyGroups then return end
		local character = client:GetCharacter()

		local groups = character:GetData("groups", {})

		for k in pairs(self.bodyGroups) do
			local index = client:FindBodygroupByName(k)

			if (index > -1) then
				client:SetBodygroup(index, 0)

				if (groups[index]) then
					groups[index] = nil
				end
			end
		end

		character:SetData("groups", groups)
	end

	function ITEM:OnInstanced(invID)
		if self:GetData("id") then return end

		local inventory = ix.item.inventories[invID]
		local uniqueID = self.uniqueID
		local owner = inventory and inventory.owner

		ix.inventory.New(owner or 0, self.uniqueID, function(inv)
			local client = inv:GetOwner()

			if inventory and inventory.vars then
				inventory.vars.isBag, inventory.vars.itemID = uniqueID, self.id
			end
			
			self:SetData("id", inv:GetID())

			if (IsValid(client)) then
				local character = client:GetCharacter()
				inv.owner = character and client:GetCharacter():GetID() or owner
				inv:Sync(client)
				inv:AddReceiver(client)
			end
		end)
	end

	function ITEM:OnSendData()
		local index = self:GetData("id")
		local client = self.player
		local uniqueID, itemID = self.uniqueID, self.id
		local owner = client:GetCharacter():GetID()

		if (index) then
			local inventory = ix.item.inventories[index]

			if (inventory) then
				inventory.vars.isBag, inventory.vars.itemID = uniqueID, itemID
				inventory.owner = owner
				inventory:Sync(client)
				inventory:AddReceiver(client)
			else
				ix.inventory.Restore(index, self.invWidth, self.invHeight, function(inv)
					inv.vars.isBag, inv.vars.itemID = uniqueID, itemID
					inv:SetOwner(owner, true)
					if not client:IsValid() then return end
					inv:AddReceiver(client)
				end)
			end
		else
			ix.inventory.New(owner, uniqueID, function(inv)
				inv.vars.isBag, inv.vars.itemID = uniqueID, itemID
				self:SetData("id", inv:GetID())
				inv.owner = owner
				if not client:IsValid() then return end
				inv:Sync(client)
				inv:AddReceiver(client)
			end)
		end
	end

	function ITEM:OnRemoved()
		local index = self:GetData("id")
		if not index then return end

		local query = mysql:Delete("ix_items")
			query:Where("inventory_id", index)
		query:Execute()

		query = mysql:Delete("ix_inventories")
			query:Where("inventory_id", index)
		query:Execute()
	end

	function ITEM:OnTransferred(curInv, inventory)
		local bagInventory = self:GetInventory()

		if (isfunction(curInv.GetOwner)) then
			local owner = curInv:GetOwner()

			if (IsValid(owner)) then
				bagInventory:RemoveReceiver(owner)
			end
		end

		if (isfunction(inventory.GetOwner)) then
			local owner = inventory:GetOwner()

			if (IsValid(owner)) then
				bagInventory:AddReceiver(owner)
				bagInventory:SetOwner(owner)
			end
		else
			bagInventory:SetOwner(nil)
		end
	end
end

function ITEM:CanTransfer(oldInventory, newInventory)
	local index = self:GetData("id")

	if (newInventory) then
		if (newInventory.vars and newInventory.vars.isBag) then
			return false
		end

		local index2 = newInventory:GetID()

		if (index == index2) then
			return false
		end

		for k, _ in self:GetInventory():Iter() do
			if (k:GetData("id") == index2) then
				return false
			end
		end
	end

	return !newInventory or newInventory:GetID() != oldInventory:GetID() or newInventory.vars.isBag
end

function ITEM:OnRegistered()
	-- NOTE: Обязательно везде в equipments base, иначе будут ошибки
	self.functions.drop = { -- NOTE: Вызываю здесь, иначе он не перезаписывает старый ITEM.functions.drop
		icon = CLIENT and "icon16/world.png",

		OnRun = SERVER and function(item)
			local client = item.player
			local bSuccess = false
			local error_string

			if item.equip_slot_id ~= nil then
				bSuccess = ix.equipment.DropItem( item, client )
			else
				bSuccess, error_string = item:Transfer(nil, nil, nil, client)

				if (!bSuccess and isstring(error_string)) then
					client:NotifyLocalized(error_string)
					return false
				end
			end

			if bSuccess then
				client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
			end

			return false
		end,

		OnCanRun = function(item)
			return !IsValid(item.entity) and !item.noDrop
		end
	}

	ix.inventory.Register(self.uniqueID, self.invWidth, self.invHeight, true)
end