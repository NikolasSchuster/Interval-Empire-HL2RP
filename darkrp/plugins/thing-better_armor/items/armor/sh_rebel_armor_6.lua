ITEM.name = "Кустарный бронежилет СЧОП"
ITEM.description = "Части этого бронежилета больше не служат предыдущим владельцам. Удобен, надёжен, тяжёл."
ITEM.category = "[Униформа] Сопротивления"
ITEM.outfitCategory = "armor"
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.quality = "uncommon"
ITEM.price = 500
ITEM.slin = 4
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 7
ITEM.resistance = true

-- I-Класс Защиты (среднее значение 0.995)
ITEM.damage = {
			0.40, -- Пулестойкость
			0.40, -- Радиация
			0.40, -- Огонь
			0.40, -- Разрыв
			0.40 -- Взрыв
}

ITEM.protect = 0.45
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
ITEM.bodyGroups = {
	["Kevlar"] = 6,
}