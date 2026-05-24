ITEM.name = 'Снаряжение [Ордена розы]'
ITEM.description = "Боевой комплект брони служителей таинственной организации, чьи мотивы не известны."
ITEM.category = "[Униформа] Ордена пламенной розы"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 3000 -- Цена
ITEM.width = 2 -- Ширина
ITEM.height = 3 -- Высота
ITEM.weight = 7 -- Вес
ITEM.resistance = true
ITEM.NoRemove = true

-- V-Класс Защиты (среднее значение 0.64)
ITEM.damage = {
			0.85, -- Пулестойкость
			0.90, -- Радиация
			0.90, -- Огонь
			0.90, -- Разрыв
			0.90 -- Взрыв
}

ITEM.protect = 0.95
ITEM.model = "models/willardnetworks/clothingitems_conscripts/torso_vest_2.mdl"
ITEM.replacements = "models/hassty/scp5k/npc/goc_bh.mdl"