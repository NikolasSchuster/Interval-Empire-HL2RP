ITEM.name = "Специальный тактический бронежилет ГО 〔Браво〕"
ITEM.description = "Тяжёлая штурмовая броня с полужёстким корпусом, защитой от автоматического оружия. Часто используется в городских и нежилых боевых операциях."
ITEM.category = "[Униформа] Гражданская оборона"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 5
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.60, -- Пулестойкость
			0.60, -- Радиация
			0.60, -- Огонь
			0.60, -- Разрыв
			0.60 -- Взрыв
}

ITEM.protect = 0.65
ITEM.model = "models/lrh/items/cp_lca_vest.mdl"
ITEM.bodyGroups = {
	["Armor"] = 5,
}