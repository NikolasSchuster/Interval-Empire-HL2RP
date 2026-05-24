ITEM.name = 'Костюм бармена'
ITEM.description = "Форма Бармена с разгрузками для патрон и рюкзаком с различными товарами."
ITEM.category = "[Униформа] Приверженцы"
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
			0.95, -- Пулестойкость
			0.95, -- Радиация
			0.95, -- Огонь
			0.95, -- Разрыв
			0.95 -- Взрыв
}

ITEM.protect = 0.95
ITEM.model = "models/willardnetworks/update_items/peacoat_item.mdl"
ITEM.replacements = "models/player/niik/paragon.mdl"