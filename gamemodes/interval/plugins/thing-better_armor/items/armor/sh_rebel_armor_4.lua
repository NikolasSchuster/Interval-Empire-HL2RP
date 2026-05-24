ITEM.name = "Старый советский бронежилет"
ITEM.description = "Надёжный, но тяжеловесный, с простой конструкцией и проверенной временем защитой."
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
			0.60, -- Пулестойкость
			0.60, -- Радиация
			0.60, -- Огонь
			0.60, -- Разрыв
			0.60 -- Взрыв
}

ITEM.protect = 0.65
ITEM.model = "models/eft_props/gear/armor/cr/cr_6b3.mdl"
ITEM.bodyGroups = {
	["Kevlar"] = 4,
}