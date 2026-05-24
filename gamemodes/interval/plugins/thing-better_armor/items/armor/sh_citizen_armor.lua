ITEM.name = "Зеленая жилетка"
ITEM.description = "Ничем не выделяющийся элемент одежды. Вряд ли способен защитить хоть от чего-то — разве что от лёгкого ветерка."
ITEM.category = "[Униформа] Сопротивления"
ITEM.outfitCategory = "armor"
ITEM.quality = "common" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = false
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 2
ITEM.resistance = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.94, -- Пулестойкость
			0.94, -- Радиация
			0.93, -- Огонь
			0.94, -- Разрыв
			0.93 -- Взрыв
}

ITEM.protect = 0.95
ITEM.model = "models/eft_props/gear/chestrigs/cr_vestwild.mdl"
ITEM.bodyGroups = {
	["kevlar"] = 7,
}