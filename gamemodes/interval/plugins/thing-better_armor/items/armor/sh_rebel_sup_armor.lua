ITEM.name = 'Защитный костюм H.E.V'
ITEM.description = "Высокотехнологичная защита с усиленными бронепластинами и системами жизнеобеспечения, созданная для экстремальных условий. Have a very safe day."
ITEM.category = "[Униформа] Сопротивления"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = false
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 7
ITEM.resistance = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.3, -- Пулестойкость
			0.3, -- Радиация
			0.3, -- Огонь
			0.3, -- Разрыв
			0.3 -- Взрыв
}

ITEM.protect = 0.35
ITEM.model = "models/jofoyo/hev_mark3_body.mdl"
ITEM.replacements = "models/jofoyo/hev_mark3_human.mdl"
ITEM.bodyGroups = {
	["Helmet"] = 1,
}