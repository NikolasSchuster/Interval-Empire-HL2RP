ITEM.name = "Чугунная броня"
ITEM.description = "Броня, сделанная из сковородок. Какой дебил на себя навесил сковородки, переиграл в свои компьютерные игры."
ITEM.category = "[Униформа] Сопротивления"
ITEM.outfitCategory = "armor"
ITEM.quality = "common" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = false
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 2
ITEM.weight = 2
ITEM.resistance = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.90, -- Пулестойкость
			0.90, -- Радиация
			0.90, -- Огонь
			0.90, -- Разрыв
			0.90 -- Взрыв
}

ITEM.protect = 0.95
ITEM.model = "models/willardnetworks/skills/explosive_material.mdl"
ITEM.bodyGroups = {
	["kevlar"] = 8,
}