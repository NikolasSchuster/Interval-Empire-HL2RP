ITEM.name = "Патрульный бронежилет ГО 〔Сегмент〕"
ITEM.description = "Усиленный вариант с дополнительными креплениями для снаряжения и наслоениями ткани с антипроколом. Защита от пуль 9mm и холодного оружия, лёгкая баллистическая стойкость."
ITEM.category = "[Униформа] Гражданская оборона"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 3
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.80, -- Пулестойкость
			0.80, -- Радиация
			0.80, -- Огонь
			0.80, -- Разрыв
			0.80 -- Взрыв
}

ITEM.protect = 0.85
ITEM.model = "models/lrh/items/cp_lca_vest.mdl"
ITEM.bodyGroups = {
	["Armor"] = 3,
}