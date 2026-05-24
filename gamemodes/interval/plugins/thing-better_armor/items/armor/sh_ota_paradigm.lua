ITEM.name = 'Модифицированный Комплект [PARADIGM]'
ITEM.description = ""
ITEM.category = "[Униформа] Сверхчеловеческого отдела"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 3000 -- Цена
ITEM.newSkin = 2 -- Скин
ITEM.width = 2 -- Ширина
ITEM.height = 3 -- Высота
ITEM.weight = 4 -- Вес
ITEM.resistance = true

-- V-Класс Защиты (среднее значение 0.64)
ITEM.damage = {
			0.75, -- Пулестойкость
			0.75, -- Радиация
			0.75, -- Огонь
			0.75, -- Разрыв
			0.75 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_beta.mdl"
ITEM.replacements = "models/combine_soldierproto.mdl"
ITEM.bodyGroups = {
	["TacticalLegs"] = 1,
	["Tactic"] = 1,
	["Radio"] = 1,
}