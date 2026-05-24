ITEM.name = "Униформа Дивизионного Командира"
ITEM.description = "Бронежилет сделанный на Земле из ресурсов Альянса. В состав бронежилета входят: Лихитовые пластины, пластины из кроцка и шорская ткань в двойном объеме. Степень защиты от разных типов урона - VIII"
ITEM.category = "[Униформа] Гражданская оборона"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 1000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 3
ITEM.resistance = true

-- II-Класс Защиты (среднее значение 0.94)
ITEM.damage = {
			0.7, -- Пулестойкость
			0.7, -- Радиация
			0.7, -- Огонь
			0.7, -- Разрыв
			0.7 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
ITEM.replacements = "models/gavnetimodels/bratishkamodels.mdl"
ITEM.bodyGroups = {
	["Kep"] = 1,
	["Armor"] = 1,
}
ITEM.iconCam = {
	pos = Vector(-200, 0, 0),
	ang = Angle(-15.14, 0.01, 0),
	fov = 6.42
}