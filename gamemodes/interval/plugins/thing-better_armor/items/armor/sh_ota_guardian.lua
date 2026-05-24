ITEM.name = 'Модифицированный Комплект [GUARDIAN]'
ITEM.description = "Броня тюремного юнита-надзирателя. Броня сделанная специально для тюрем, где возможны бунты и нападения. Данная броня отлично защищает от всех видов урона, что позволяет быстро подавить бунт."
ITEM.category = "[Униформа] Сверхчеловеческого отдела"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 3000 -- Цена
ITEM.newSkin = 8 -- Скин
ITEM.skin = 3 -- Скин
ITEM.width = 2 -- Ширина
ITEM.height = 3 -- Высота
ITEM.weight = 6 -- Вес
ITEM.resistance = true

-- V-Класс Защиты (среднее значение 0.64)
ITEM.damage = {
			0.55, -- Пулестойкость
			0.55, -- Радиация
			0.55, -- Огонь
			0.55, -- Разрыв
			0.55 -- Взрыв
}

ITEM.protect = 0.55
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
ITEM.replacements = "models/combine_soldierproto.mdl"
ITEM.bodyGroups = {
	["TacticalLegs"] = 1,
	["Tactic"] = 1,
	["Radio"] = 1,
}