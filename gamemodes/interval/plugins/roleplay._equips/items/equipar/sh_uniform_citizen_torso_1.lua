
ITEM.name = "Потрёпанная рубашка зелёного цвета"
ITEM.description = "Её внешний вид оставляет желать лучшего — ткань выцветшая, местами потёртая, с заметными следами износа."
ITEM.model = "models/willardnetworks/clothingitems/torso_alyxcoat3.mdl"
ITEM.width = 2
ITEM.height = 2
ITEM.category = "[Униформа] Гражданская"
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
ITEM.equip_slot = "unloading"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bDropOnDeath = true
ITEM.bodyGroups = {
	["Torso"] = 1	
}