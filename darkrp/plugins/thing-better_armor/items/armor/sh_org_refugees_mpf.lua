ITEM.name = 'Комплект MPF MASTER'
ITEM.description = "Одежда, переделанная под стиль Безумного Макса, ебись."
ITEM.category = "[Униформа] Личных персонажей"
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
			0.70, -- Пулестойкость
			0.90, -- Радиация
			0.90, -- Огонь
			0.85, -- Разрыв
			0.80 -- Взрыв
}

ITEM.protect = 0.85
ITEM.model = "models/lrh/items/cp_lca_vest.mdl"
ITEM.replacements = "models/zekkriel/pirate.mdl"
ITEM.bodyGroups = {
	["Clothes"] = 1,
	["Right leg"] = 1,
	["Left leg"] = 2,
	["Armor"] = 1,
}