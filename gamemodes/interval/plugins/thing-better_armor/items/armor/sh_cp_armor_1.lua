ITEM.name = "Легкий патрульный бронежилет ГО 〔Фокстрот〕"
ITEM.description = "Лёгкий бронекомплект из плотного синтетического волокна. Защита от ударов и осколков, используется в мирных патрулях и зонах низкой угрозы."
ITEM.category = "[Униформа] Гражданская оборона"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 2
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.90, -- Пулестойкость
			0.90, -- Радиация
			0.90, -- Огонь
			0.90, -- Разрыв
			0.90 -- Взрыв
}

ITEM.protect = 0.95
ITEM.model = "models/lrh/items/cp_lca_vest.mdl"
ITEM.bodyGroups = {
	["Armor"] = 1,
}