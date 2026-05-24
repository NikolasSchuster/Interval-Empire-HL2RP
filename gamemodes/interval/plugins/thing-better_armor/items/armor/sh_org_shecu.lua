ITEM.name = 'Комплект Штурмовика'
ITEM.description = "Снаряжение штурмового бойца подразделения HECU."
ITEM.category = "[Униформа] Штурмовика H.E.C.U"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 4
ITEM.resistance = true
ITEM.NoRemove = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.50, -- Пулестойкость
			0.85, -- Радиация
			0.85, -- Огонь
			0.85, -- Разрыв
			0.85 -- Взрыв
}

ITEM.protect = 0.65
ITEM.model = "models/willardnetworks/clothingitems_conscripts/torso_vest_2.mdl"
ITEM.replacements = "models/hecu_fix/male_02.mdl"