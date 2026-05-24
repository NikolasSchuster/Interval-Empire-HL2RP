ITEM.name = "Кустарный бронированный жилет"
ITEM.description = "Грубо собранная, но внушающая хоть какое-то доверие защита. Выглядит неказисто, зато может спасти жизнь."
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
			0.85, -- Пулестойкость
			0.85, -- Радиация
			0.85, -- Огонь
			0.85, -- Разрыв
			0.85 -- Взрыв
}

ITEM.protect = 0.85
ITEM.model = "models/eft_props/gear/chestrigs/cr_ctacticall.mdl"
ITEM.bodyGroups = {
	["Kevlar"] = 1,
}