ITEM.name = 'Костюм химической защиты'
ITEM.description = "Производимый одним из оборонных Советских НИИ данный комбинезон предоставляет отличную альтернативу другим научным комбинезонам, изготовленным в кустарных условиях. Представляет из себя отличное сочетание системы дыхания с замкнутым циклом. За счёт удачного подбора материалов является хорошим выбором."
ITEM.category = "[Униформа] Приверженцы"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true
ITEM.price = 10000
ITEM.newSkin = 0
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 4
ITEM.resistance = true
ITEM.NoRemove = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.95, -- Пулестойкость
			0.95, -- Радиация
			0.95, -- Огонь
			0.95, -- Разрыв
			0.95 -- Взрыв
}

ITEM.protect = 0.95
ITEM.model = "models/willardnetworks/update_items/cajacket1_item.mdl"
ITEM.replacements = "models/humans/group03/chemsuit.mdl"