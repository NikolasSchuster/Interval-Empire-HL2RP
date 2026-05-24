ITEM.name = 'Модифицированный Комплект AMU[MPM]'
ITEM.description = "Броня сделанная под нужны полевых юнитов поддержки Shori на фабрике Альянса. Броня не препятствуя подвижности юнитов, обладает достаточной защитой от пулевых и осколочных повреждений, и повышенной защитой в агресивных средах пребывания как повышенная радиоактивная устойчивость, химические и другие среды."
ITEM.category = "[Организации] Донат"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 5
ITEM.resistance = true
ITEM.NoRemove = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.5, -- Пулестойкость
			0.9, -- Радиация
			0.9, -- Огонь
			0.65, -- Разрыв
			0.9 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
ITEM.replacements = "models/player/sery_male.mdl"
ITEM.iconCam = {
	pos = Vector(-200, 0, 0),
	ang = Angle(-15.14, 0.01, 0),
	fov = 6.42
}