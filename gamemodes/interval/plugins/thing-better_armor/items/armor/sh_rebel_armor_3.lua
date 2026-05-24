ITEM.name = "Кустарный полицейский бронежилет"
ITEM.description = "Надёжная и проверенная защита, рассчитанная на городские столкновения и удержание порядка."
ITEM.category = "[Униформа] Сопротивления"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 4
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.70, -- Пулестойкость
			0.70, -- Радиация
			0.70, -- Огонь
			0.70, -- Разрыв
			0.70 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/eft_props/gear/armor/ar_kirasa_black.mdl"
ITEM.bodyGroups = {
	["Kevlar"] = 3,
}