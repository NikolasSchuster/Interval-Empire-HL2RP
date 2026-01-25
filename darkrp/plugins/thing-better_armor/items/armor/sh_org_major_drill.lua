ITEM.name = 'Особое Снаряжение Майора Конскриптов'
ITEM.description = "Особый броникостюм, похожий на СЧО, но для обычного человека."
ITEM.category = "[Униформа] Личных персонажей"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 4
ITEM.newSkin = 5
ITEM.resistance = true
ITEM.NoRemove = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.5, -- Пулестойкость
			0.1, -- Радиация
			0.8, -- Огонь
			0.75, -- Разрыв
			0.7 -- Взрыв
}

ITEM.protect = 0.45
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
ITEM.replacements = "models/player/combine_airex/combine_airex_pm.mdl"