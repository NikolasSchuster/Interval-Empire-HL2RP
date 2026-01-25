
ITEM.name = "Оранжевый рабочий жилет"
ITEM.description = "Яркий и заметный элемент одежды, предназначенный для работников ГСР."
ITEM.model = "models/willardnetworks/clothingitems/torso_alyxcoat9.mdl"
ITEM.width = 2
ITEM.height = 2
ITEM.category = "[Униформа] Гражданский союз рабочих"
ITEM.weight = 0.7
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
ITEM.equip_slot = "armor"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bDropOnDeath = true
ITEM.bodyGroups = {
	["Satchel"] = 4	
}