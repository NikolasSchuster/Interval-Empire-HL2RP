ITEM.name = 'Силовой боевой комплект [MURDER]'
ITEM.description = "Бронежилет из плотной прорезиненной ткани с титановыми пластинами внутри обеспечивает защиту торсовой части. Он способен выдержать несколько выстрелов в упор, что делает его незаменимым элементом снаряжения для работы в опасных условиях. Вентилируемая структура добавляет комфорт при носке."
ITEM.category = "[Униформа] Личных персонажей"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 5
ITEM.resistance = true
ITEM.NoRemove = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.7, -- Пулестойкость
			0.7, -- Радиация
			0.7, -- Огонь
			0.7, -- Разрыв
			0.7 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
ITEM.replacements = "models/kss/tsremastered/shilencer.mdl"
ITEM.iconCam = {
	pos = Vector(-200, 0, 0),
	ang = Angle(-15.14, 0.01, 0),
	fov = 6.42
}