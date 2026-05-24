ITEM.name = "Кубинская сигара"
ITEM.description = "Премиальная кубинская сигара. Дорогой и изысканный табак для настоящих ценителей."
ITEM.model = "models/union/props/hartman_cigar_001.mdl"
ITEM.category = "Полезное"
ITEM.price = 150
ITEM.equip_slot = "head_mask"
ITEM.accessory = "cigar_cuban"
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
		local client = item.player
		local cigarette = client:HasCigarette()

		if cigarette then
			client:Notify("У тебя уже есть сигарета во рту!")
			return false
		end
		if client:GetNetVar("smoking", nil) then
			client:Notify("У тебя уже есть зажжённая сигарета!")
			return false
		end
		if client:GetLocalVar("visor_closed", nil) then
			client:Notify("Ты не можешь взять сигару в рот с опущенным забралом шлема!")
			return false
		end

		local durability = item:GetData("durability", item.maxDurability)
		if durability <= 0 then
			client:Notify("Сигара полностью выгорела!")
			item:Remove()
			return false
		end

		ix.equipment.EquipItem( item, client )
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
			client:SetNetVar("smoking", false)
			local timerName = "ixCigarDurability." .. client:SteamID64()
			if timer.Exists(timerName) then
				timer.Remove(timerName)
			end
			local timerName2 = "ixCigarette." .. client:SteamID64()
			if timer.Exists(timerName2) then
				timer.Remove(timerName2)
			end
		end
		ix.equipment.UnEquipItem( item, client )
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
			local timerName = "ixCigarDurability." .. client:SteamID64()
			if timer.Exists(timerName) then
				timer.Remove(timerName)
			end
			local timerName2 = "ixCigarette." .. client:SteamID64()
			if timer.Exists(timerName2) then
				timer.Remove(timerName2)
			end
		end
		item:Unequip(client)
	end

	function ITEM:Equip(client)
		client:EmitSound("weapons/fas2tfa/switch4.wav", 70, 65, 0.1)
		client:SH_EquipAccessory(self.accessory, false, true)
	end
	
	function ITEM:Unequip(client)
		client:EmitSound("weapons/fas2tfa/switch4.wav", 70, 65, 0.1)
		client:SH_UnequipAccessory(self.accessory)
	end
end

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
					local timerName = "ixCigarDurability." .. client:SteamID64()
					if timer.Exists(timerName) then
						timer.Remove(timerName)
					end
					local timerName2 = "ixCigarette." .. client:SteamID64()
					if timer.Exists(timerName2) then
						timer.Remove(timerName2)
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
