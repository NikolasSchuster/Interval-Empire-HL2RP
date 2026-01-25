ITEM.name = 'Комплект Мрак'
ITEM.description = "Снаряжение для опытного бойца"
ITEM.category = "[Униформа] Теневого рая"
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
			0.7, -- Пулестойкость
			0.7, -- Радиация
			0.7, -- Огонь
			0.7, -- Разрыв
			0.7 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/willardnetworks/clothingitems/armor03_item.mdl"
ITEM.replacements = "models/player/killzone3/helghast.mdl"