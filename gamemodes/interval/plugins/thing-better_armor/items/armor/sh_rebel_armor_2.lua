ITEM.name = "Кустарный бронежилет"
ITEM.description = "Самодельная защита с разгрузкой. Выглядит грубо, но может сослужить хорошую службу в бою."
ITEM.category = "[Униформа] Сопротивления"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 3
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.80, -- Пулестойкость
			0.80, -- Радиация
			0.80, -- Огонь
			0.80, -- Разрыв
			0.80 -- Взрыв
}

ITEM.protect = 0.85
ITEM.model = "models/eft_props/gear/armor/cr/cr_tagilla.mdl"
ITEM.bodyGroups = {
	["Kevlar"] = 2,
}