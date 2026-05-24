ITEM.name = 'Солдатская форма'
ITEM.description = "Стандартизированная форма ВС СССР производимая с 1980-ых годов до семичасовой войны. Является сбалансированной униформой с защитным камуфляжем."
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
ITEM.model = "models/willardnetworks/clothingitems_conscripts/torso_vest_1.mdl"
ITEM.replacements = "models/soldier_bvd_npc.mdl"
ITEM.bodyGroups = {
	["Vest"] = 1,
	["Mask"] = 3,
	["Legs"] = 0,
	["Torso"] = 0,
	["Hands"] = 0,
}