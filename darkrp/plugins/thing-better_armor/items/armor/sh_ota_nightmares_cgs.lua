ITEM.name = 'Модифицированный Комплект HIGHTMARES-CGS'
ITEM.description = "Броня бойца спец. отряда СЧОПА. Броня сделанная в промышленных условиях. Комплект идеально подходит под условия Битв, но не подходит для полевого боя в виду своей быстрой износке."
ITEM.category = "[Униформа] Сверхчеловеческого отдела"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 3000 -- Цена
ITEM.newSkin = 7 -- Скин
ITEM.skin = 3 -- Скин
ITEM.width = 2 -- Ширина
ITEM.height = 3 -- Высота
ITEM.weight = 6 -- Вес
ITEM.resistance = true

-- V-Класс Защиты (среднее значение 0.64)
ITEM.damage = {
			0.40, -- Пулестойкость
			0.40, -- Радиация
			0.40, -- Огонь
			0.40, -- Разрыв
			0.40 -- Взрыв
}

ITEM.protect = 0.45
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
ITEM.replacements = "models/combine_soldierproto.mdl"
ITEM.bodyGroups = {
	["TacticalLegs"] = 1,
	["Tactic"] = 1,
	["Radio"] = 1,
}
ITEM.iconCam = {
	pos = Vector(-200, 0, 0),
	ang = Angle(-15.14, 0.01, 0),
	fov = 6.42
}