ITEM.name = "Сигарета"
ITEM.description = "Обыкновенная довоенная сигарета из пачки"
ITEM.model = "models/cigarette.mdl"
ITEM.category = "Полезное"
ITEM.price = 25
ITEM.equip_slot = "head_mask"
ITEM.accessory = "cigarette1"
ITEM.help = "Ты можешь подкурить сигарету, которая находится во рту с помощью зажигалки или спичек\nЧтобы выбросить сигарету, воспользуйся появившейся иконкой быстрого доступа в инвентаре, которая находится под кнопкой 'Аксессуары'"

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
			client:Notify("Ты не можешь взять сигарету в рот с опущенным забралом шлема!")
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
		if client:GetNetVar("smoking", nil) then
			client:SetNetVar("smoking", false)
			if timer.Exists("ixCigarette." .. client:SteamID64()) then
				timer.Remove("ixCigarette." .. client:SteamID64())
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
		if client:GetNetVar("smoking", nil) then
			client:SetNetVar("smoking", false)
			if timer.Exists("ixCigarette." .. client:SteamID64()) then
				timer.Remove("ixCigarette." .. client:SteamID64())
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
				if client:GetNetVar("smoking", nil) then
					client:SetNetVar("smoking", false)
					if timer.Exists("ixCigarette." .. client:SteamID64()) then
						timer.Remove("ixCigarette." .. client:SteamID64())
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

ITEM.functions.GotoPack = {
    name = "Положить в пачку",
    tip = "equipTip",
    icon = "icon16/pill_add.png",
	isMulti = true,
	multiOptions = function(item, client)
		local char = client:GetCharacter()
		local inv = char:GetInventory()
		local items = inv:GetItems()
		local result = {}

		for k, v in pairs(items) do
			if (v.cigarettes and v.cigItem == item.uniqueID) then
				table.insert(result, {
					name = string.format("%s (%s из %s)", v.name, v:GetData("cigarettes", v.cigarettes), v.cigarettes),
					data = {v:GetID()}
				})
			end
		end

		return result
	end,
	OnRun = function(item, data)
		local client = item.player
		local char = client:GetCharacter()
		local inv = char:GetInventory()
		local items = inv:GetItems()
		local target

		if (data[1]) then
			target = ix.item.instances[data[1]]
			if (!items[target.id]) then
				return false
			end
		else
			return false
		end

		if (target) then
            local cigarettes = target:GetData("cigarettes", target.cigarettes)
            target:SetData("cigarettes", math.min(target.cigarettes, cigarettes + 1))
            
            return true
		else
			return false
		end

		return false
	end,
	OnCanRun = function(item)
		return not IsValid(item.entity)
	end
}