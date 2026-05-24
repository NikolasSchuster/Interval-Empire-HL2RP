ITEM.name = "Силовая броня ГО 〔Авангард〕"
ITEM.description = "Силовая броня нового поколения. Полный экзоскелет с усиленной защитой, автоматическим вводом мед препаратов в носителя и встроенным ИИ-помощником. Позволяет одному бойцу выполнять задачи отряда."
ITEM.category = "[Униформа] Гражданская оборона"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 6
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.50, -- Пулестойкость
			0.50, -- Радиация
			0.50, -- Огонь
			0.50, -- Разрыв
			0.50 -- Взрыв
}

ITEM.protect = 0.55
ITEM.model = "models/lrh/items/cp_lca_vest.mdl"
ITEM.bodyGroups = {
	["Armor"] = 4,
}