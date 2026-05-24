ITEM.name = "Укрепленный бронекомплект юнита [SEEKER]"
ITEM.description = "Легкию комплект брони, состояший из: разгрузки, наплечников, наколеников и рюкзак с радио."
ITEM.category = "[Униформа] Личный персонажей"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 1000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 3
ITEM.resistance = true
ITEM.NoRemove = true

-- II-Класс Защиты (среднее значение 0.94)
ITEM.damage = {
			0.7, -- Пулестойкость
			0.8, -- Радиация
			0.8, -- Огонь
			0.75, -- Разрыв
			0.8 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite_wpu.mdl"
ITEM.replacements = "models/dustenderbine/dustenderbine_pm.mdl"