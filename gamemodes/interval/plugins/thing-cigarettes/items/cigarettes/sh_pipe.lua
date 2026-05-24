ITEM.name = "Курительная трубка"
ITEM.description = "Классическая деревянная курительная трубка. Можно засыпать табак и наслаждаться ароматом."
ITEM.model = "models/hls/alyxports/tabletop_pipe.mdl"
ITEM.category = "Полезное"
ITEM.price = 120
ITEM.equip_slot = "head_mask"
ITEM.maxDurability = 100

if CLIENT then
	function PLUGIN:PopulateItemTooltip( tooltip, item )
		if item.maxDurability then
			local durability = item:GetData("durability", item.maxDurability)
			local row = tooltip:AddRowAfter( "description", "durabilityInfo" )
            row:SetText(("Прочность: %s%%"):format(durability))
			local color = Color(255, 255, 255)
			if durability < 30 then
				color = Color(255, 0, 0)
			elseif durability < 60 then
				color = Color(255, 165, 0)
			end
            row:SetTextColor(color)
            row:SizeToContents()
		end
	end
else
    function ITEM:OnInstanced()
        self:SetData("durability", self.maxDurability)
		self:SetData("isLit", false)
    end

	function ITEM:OnLoaded()
		if (!self:GetData("durability")) then
			self:SetData("durability", self.maxDurability)
		end
		if (self:GetData("isLit") == nil) then
			self:SetData("isLit", false)
		end
	end
end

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
		local client = item.player
		if item:GetData("isLit", false) then
			item:SetData("isLit", false)
			if client:GetNetVar("smoking", nil) then
				client:SetNetVar("smoking", false)
			end
			local timerName = "ixPipeDurability." .. client:SteamID64()
			if timer.Exists(timerName) then
				timer.Remove(timerName)
			end
		end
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
		local client = item.player
		if item:GetData("isLit", false) then
			item:SetData("isLit", false)
			if client:GetNetVar("smoking", nil) then
				client:SetNetVar("smoking", false)
			end
			local timerName = "ixPipeDurability." .. client:SteamID64()
			if timer.Exists(timerName) then
				timer.Remove(timerName)
			end
		end
		item:Unequip(client)
	end

	function ITEM:Equip(client)
		client:SH_EquipAccessory("pipe", false, true)
	end
	
	function ITEM:Unequip(client)
		client:SH_UnequipAccessory("pipe")
	end
end

ITEM.functions.Light = {
    name = 'Зажечь трубку',
    icon = 'icon16/fire.png',
    OnRun = function(item)
		local client = item.player
		
		if item.equip_slot_id == nil then
			client:Notify("Сначала надень трубку!")
			return false
		end

		if item:GetData("isLit", false) then
			client:Notify("Трубка уже зажжена!")
			return false
		end

		local durability = item:GetData("durability", item.maxDurability)
		if durability <= 0 then
			client:Notify("Трубка изношена и непригодна к использованию!")
			return false
		end

		item:SetData("isLit", true)
		client:EmitSound("weapons/light_start.mp3", 70, 100, 1)
		client:SetNetVar("smoking", true)

		local timerName = "ixPipeDurability." .. client:SteamID64()
		timer.Create(timerName, 2, 0, function()
			if not IsValid(client) then
				timer.Remove(timerName)
				return
			end

			local itemInstance = client:GetEquipInventory():GetItemAtSlot("head_mask")
			if not itemInstance or itemInstance.uniqueID ~= item.uniqueID then
				timer.Remove(timerName)
				return
			end

			if not itemInstance:GetData("isLit", false) then
				timer.Remove(timerName)
				return
			end

			local currentDurability = itemInstance:GetData("durability", itemInstance.maxDurability)
			currentDurability = math.max(0, currentDurability - 1)
			itemInstance:SetData("durability", currentDurability)

			if currentDurability <= 0 then
				itemInstance:SetData("isLit", false)
				client:SetNetVar("smoking", false)
				client:Notify("Трубка полностью выгорела!")
				timer.Remove(timerName)
			end
		end)

		timer.Create("ixPipeSmoke." .. client:SteamID64(), 180, 1, function()
			if IsValid(client) then
				local itemInstance = client:GetEquipInventory():GetItemAtSlot("head_mask")
				if itemInstance and itemInstance.uniqueID == item.uniqueID and itemInstance:GetData("isLit", false) then
					itemInstance:SetData("isLit", false)
					client:SetNetVar("smoking", false)
					local timerName2 = "ixPipeDurability." .. client:SteamID64()
					if timer.Exists(timerName2) then
						timer.Remove(timerName2)
					end
				end
			end
		end)

		return false
    end,
	OnCanRun = function(item)
		if IsValid(item.entity) then return false end
		return item.equip_slot_id ~= nil and not item:GetData("isLit", false)
	end
}

ITEM.functions.Extinguish = {
    name = 'Потушить трубку',
    icon = 'icon16/cancel.png',
    OnRun = function(item)
		local client = item.player
		
		if not item:GetData("isLit", false) then
			client:Notify("Трубка не зажжена!")
			return false
		end

		item:SetData("isLit", false)
		client:SetNetVar("smoking", false)
		
		local timerName = "ixPipeDurability." .. client:SteamID64()
		if timer.Exists(timerName) then
			timer.Remove(timerName)
		end

		local timerName2 = "ixPipeSmoke." .. client:SteamID64()
		if timer.Exists(timerName2) then
			timer.Remove(timerName2)
		end

		return false
    end,
	OnCanRun = function(item)
		if IsValid(item.entity) then return false end
		return item.equip_slot_id ~= nil and item:GetData("isLit", false)
	end
}

function ITEM:OnRegistered()
	self.functions.drop = {
		icon = CLIENT and "icon16/world.png",
		OnRun = SERVER and function(item)
			local client = item.player
			local bSuccess = false
			local error_string

			if item.equip_slot_id ~= nil then
				if item:GetData("isLit", false) then
					item:SetData("isLit", false)
					client:SetNetVar("smoking", false)
					local timerName = "ixPipeDurability." .. client:SteamID64()
					if timer.Exists(timerName) then
						timer.Remove(timerName)
					end
				end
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
