
ITEM.name = "Штаны разнорабочего"
ITEM.description = "Штаны от униформы желтого цвета, имеет явные признаки ношения до вас. В простонародии - шаровары."
ITEM.model = "models/willardnetworks/clothingitems/legs_citizen5.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.category = "[Униформа] Гражданский союз рабочих"
ITEM.weight = 0.5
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
	[HITGROUP_HEAD] = false    ,
	[HITGROUP_CHEST] = false    ,
	[HITGROUP_STOMACH] = false    ,
	[HITGROUP_LEFTARM] = false    ,
	[HITGROUP_RIGHTARM] = false    ,
	[HITGROUP_LEFTLEG] = false    ,
	[HITGROUP_RIGHTLEG] = false    ,
}

ITEM.quality = "common"
ITEM.equip_slot = "legs"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bDropOnDeath = true
ITEM.bodyGroups = {
	["Legs"] = 20
}