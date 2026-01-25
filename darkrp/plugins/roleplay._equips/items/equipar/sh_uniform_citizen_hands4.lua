
ITEM.name = "Зелёные резиновые перчатки"
ITEM.description = "Простые, водонепроницаемые и практичные. Надёжно защищают руки от грязи и шприцов с неизвестным содержимым."
ITEM.model = "models/willardnetworks/clothingitems/gloves_medical.mdl"
ITEM.category = "[Униформа] Гражданский союз рабочих"
ITEM.weight = 0.2
ITEM.damage = {
    1, -- Пулестойкость
    1, -- Защита от порезов
    1, -- Электрозащита
    1, -- Термозащита
    1, -- Радиозащита
    1, -- Химзащита
    1, -- Взрывчатка
    1, -- Защита от падения
}
ITEM.Strengthneed = 0
ITEM.HitGroupScaleDmg = {
	[HITGROUP_HEAD] = false  ,
	[HITGROUP_CHEST] = false  ,
	[HITGROUP_STOMACH] = false  ,
	[HITGROUP_LEFTARM] = false  ,
	[HITGROUP_RIGHTARM] = false  ,
	[HITGROUP_LEFTLEG] = false  ,
	[HITGROUP_RIGHTLEG] = false  ,
}

ITEM.quality = "common"
ITEM.equip_slot = "hands"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bodyGroups = {
	["Hands"] = 4
}
ITEM.bDropOnDeath = true
