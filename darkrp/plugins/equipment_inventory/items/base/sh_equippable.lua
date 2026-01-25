ITEM.name = "Equipment Base"
ITEM.description = "An item that can be equipped."
ITEM.category = "Equipment"
ITEM.model = "models/props_junk/watermelon01.mdl"

ITEM.weight = 0.1
ITEM.equip_slot = "equipment_inv"
ITEM.width = 1
ITEM.height = 1

-- function ITEM:IsEquipped()
	-- return self.equip_slot_id ~= nil
-- end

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

if SERVER then
	function ITEM:OnLoadout(client)
		if self.equip_slot_id ~= nil then
			self:Equip(client)
		end
	end

	ITEM.postHooks.drop = function(item)
		if item.equip_slot_id == nil then return end
		item:Unequip(item.player)
	end

	function ITEM:Equip(client) end
	function ITEM:Unequip(client) end
end

function ITEM:OnRegistered()
	self.functions.drop = {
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
end