ITEM.name = "Специальный бронежилет ГО 〔Ордер〕"
ITEM.description = "Более жёсткая конструкция с встроенными баллистическими пластинами. Предназначен для подавления беспорядков и действий в условиях умеренного вооружённого сопротивления."
ITEM.category = "[Униформа] Гражданская оборона"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 4
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.70, -- Пулестойкость
			0.70, -- Радиация
			0.70, -- Огонь
			0.70, -- Разрыв
			0.70 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/lrh/items/cp_lca_vest.mdl"
ITEM.bodyGroups = {
	["Armor"] = 2,
}