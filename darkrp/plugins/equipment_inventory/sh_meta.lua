local META = ix.meta.equipment or ix.middleclass("ix_equipment_inventory")
META.slots = META.slots or {}

function META:__tostring()
	return "equipment_inventory[" .. self:GetID() .. "]"
end

function META:Initialize(id)
	self.isEquipment = true
	self.id = id
	self.slots = {}
end

function META:GetID()
	return self.id or 0
end

function META:GetOwner()
	local owner = ix.char.loaded[self.owner]

	if owner then
		local client = owner:GetPlayer()

		if client and client:IsValid() then
			return client
		end
	end
end

function META:SetOwner(owner)
	self.owner = owner
end

function META:GetItemAt(slot_id)
	return self.slots[slot_id]
end

function META:GetItemAtSlot(equip_slot)
	for slotID, item in self:Iter() do
		if item.equip_slot == equip_slot then
			return item
		end
	end

	return nil
end

function META:HasItem(uniqueID)
	for k, v in pairs(self.slots) do
		if v.uniqueID == uniqueID then
			return v
		end
	end
end

function META:Iter()
	local index, item, id = 1
	local slots = ix.equipment.slots
	local max = #slots

	return function()
		item = nil

		repeat
			if index > max then return nil end
			id = slots[index].id
			item = self.slots[id]
			index = index + 1
		until item

		if item then return id, item end
	end
end

if SERVER then
	function META:Sync(client, owner)
		local slots = {}

		for slotID, item in self:Iter() do
			slots[#slots + 1] = { slotID, item.uniqueID, item.id, item.data }
		end

		local encoded = util.Compress(pon.encode(slots))
		local len = #encoded

		net.Start("ixEquipmentInventorySync")
			net.WriteUInt(self:GetID(), 32)
			net.WriteUInt(owner, 32)
			net.WriteUInt(len, 16)
			net.WriteData(encoded, len)
		net.Send(client)

		for _, item in pairs(self.slots) do
			if item.isBag then continue end
			item:Call("OnSendData", client)
		end
	end
end

ix.meta.equipment = META

function ix.equipment.Create(id)
	local inventory = ix.meta.equipment:New(id)
	ix.equipment.inventories[id] = inventory
	return inventory
end