ITEM.name = "Armor Repair Kit Base"
ITEM.category = "Наборы для починки брони"
ITEM.description = "The repair kit repairs %s%% of the durability."
ITEM.model = "models/props_lab/box01a.mdl"
ITEM.useSound = "interface/inv_repair_kit.ogg"
ITEM.width = 1
ITEM.height = 1

-- Percentage of the difference between maximum and current durability. See in ITEM:UseRepair
ITEM.durability = 25

-- How many times can an item be used before it is removed?
ITEM.quantity = 1

-- Only allowed for weapons.
ITEM.isArmorKit = true

-- Функция для определения класса защиты на основе среднего значения защиты
local function GetArmorClass(damageValues)
	if not damageValues or #damageValues < 5 then
		return "Неизвестный класс"
	end
	
	-- Вычисляем среднее значение защиты (чем меньше значение, тем лучше защита)
	local totalProtection = 0
	for i = 1, 5 do
		totalProtection = totalProtection + damageValues[i]
	end
	local avgProtection = totalProtection / 5
	
	-- Определяем класс защиты на основе среднего значения
	if avgProtection >= 0.90 and avgProtection <= 0.99 then
		return "I-Класс Защиты"
	elseif avgProtection >= 0.80 and avgProtection < 0.90 then
		return "II-Класс Защиты"
	elseif avgProtection >= 0.70 and avgProtection < 0.80 then
		return "III-Класс Защиты"
	elseif avgProtection >= 0.60 and avgProtection < 0.70 then
		return "IV-Класс Защиты"
	elseif avgProtection >= 0.50 and avgProtection < 0.60 then
		return "V-Класс Защиты"
	elseif avgProtection >= 0.40 and avgProtection < 0.50 then
		return "VI-Класс Защиты"
	elseif avgProtection >= 0.30 and avgProtection < 0.40 then
		return "VII-Класс Защиты"
	elseif avgProtection >= 0.20 and avgProtection < 0.30 then
		return "VIII-Класс Защиты"
	elseif avgProtection >= 0.10 and avgProtection < 0.20 then
		return "IX-Класс Защиты"
	elseif avgProtection >= 0.00 and avgProtection < 0.09 then
		return "X-Класс Защиты"
	else
		return "Неизвестный класс"
	end
end

if (SERVER) then
	-- You can override this method in your item.
	-- item: The current used item.
	function ITEM:UseRepair(item, client)
		local durability = item:GetData("Durability", 100)
		item:SetData("Durability", math.min(100, durability + 50))
	end
end

if (CLIENT) then
	function ITEM:GetDescription()
		return Format(self.description, self.durability)
	end
end

ITEM.functions.Repair = {
	name = "Починить",
	tip = "filterTip",
	icon = "icon16/wrench.png",
	isMulti = true,
	multiOptions = function(item, client)
		local char = client:GetCharacter()
		local inv = char:GetInventory()
		local items = inv:GetItems()
		local result = {}

		for k, v in pairs(items) do
			if v.damage and v.resistance then
				local armorClass = GetArmorClass(v.damage)
				if armorClass == item.targetClass then
					local maxDurability = v.maxDurability or ix.config.Get("maxValueDurability", 100)
					local durability = v:GetData("Durability", maxDurability)

					table.insert(result, {
						name = Format("%s (Прочность: %s из %s)", v.name, durability, maxDurability),
						data = { v:GetID() }
					})
				end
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
				return false -- stop hacking you dumb fuck
			end
		end

		if (target) then
			client:RequestString("Введи число прочности", "Введённое число уменьшит запас ремкомплекта и повысит прочность брони. Текущий запас этого ремкомплекта: " .. item:GetData("repair", 60), function(amount)
				amount = tonumber(amount)
				if not amount then return false end
				if amount <= 0 then return false end
				if amount > item:GetData("repair", 60) then return false end
				
				local maxDurability = target.maxDurability or ix.config.Get("maxValueDurability", 100)
				local durability = target:GetData("Durability", maxDurability)
				local newDurability = math.min(maxDurability, durability + amount)
				local newCharge = math.max(0, item:GetData("repair", 60) - amount)

				item:SetData("repair", newCharge)
				target:SetData("Durability", newDurability)

				client:Notify("Теперь прочность этой брони: " .. math.Round(newDurability, 2) .. "%")

				if newCharge <= 0 then
					client:Notify("Ремкомплект истратил свою прочность и был удалён из инвентаря!")
					item:Remove()
				end

				client.dmg_bullet = target.damage[1]
				client.dmg_radiation = target.damage[2]
				client.dmg_burn = target.damage[3]
				client.dmg_slash = target.damage[4]
				client.dmg_explosive = target.damage[5]
				client.armorRadProtect = target.damage[2]

				return false
			end, item:GetData("repair", 60) / 2)

			-- target:SetData("Durability", newDurability)

			return false
		else
			return false
		end
		return false
	end,
	OnCanRun = function(item)
		return (!IsValid(item.entity))
	end
}