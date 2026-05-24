ITEM.name = 'Модифицированный Комплект [SPIKE]'
ITEM.description = ""
ITEM.category = "[Униформа] Сверхчеловеческого отдела"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 3000 -- Цена
ITEM.width = 2 -- Ширина
ITEM.height = 3 -- Высота
ITEM.weight = 10 -- Вес
ITEM.resistance = true

-- V-Класс Защиты (среднее значение 0.64)
ITEM.damage = {
			0.30, -- Пулестойкость
			0.30, -- Радиация
			0.30, -- Огонь
			0.30, -- Разрыв
			0.30 -- Взрыв
}

ITEM.protect = 0.35
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
ITEM.replacements = "models/mamont/mamont_helix.mdl"