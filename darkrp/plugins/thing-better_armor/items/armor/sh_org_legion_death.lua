ITEM.name = 'Снаряжение [Легиона Смерти]'
ITEM.description = "С виду хлипковат, но на деле достаточно прочный бронежилет, собранный из того, что первым попалось под руку."
ITEM.category = "[Униформа] Легион смерти"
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
ITEM.model = "models/willardnetworks/update_items/peacoat_item.mdl"
ITEM.replacements = "models/magma/reich/officer_reich.mdl"