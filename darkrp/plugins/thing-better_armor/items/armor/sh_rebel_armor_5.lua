ITEM.name = "Тяжёлый бронежилет"
ITEM.description = "Действительно надёжная защита, обеспечивающая максимальную безопасность. Довольно тяжело носить."
ITEM.category = "[Униформа] Сопротивления"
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
			0.50, -- Пулестойкость
			0.50, -- Радиация
			0.50, -- Огонь
			0.50, -- Разрыв
			0.50 -- Взрыв
}

ITEM.protect = 0.55
ITEM.model = "models/eft_props/gear/armor/ar_korundvm.mdl"
ITEM.bodyGroups = {
	["Kevlar"] = 5,
}