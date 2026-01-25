ITEM.name = "Белая Повязка"
ITEM.description = "Она выглядит настолько благородно и изящно, что её могли бы носить только самые достойные из истинных граждан."
ITEM.model = "models/pk_armbandb/pk_armbandb.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.skin = 2
ITEM.category = "[Униформа] Повязки"
ITEM.weight = 0.1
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
ITEM.equip_slot = "armband"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bodyGroups = {
	["Armband"] = 10
}
ITEM.bDropOnDeath = true