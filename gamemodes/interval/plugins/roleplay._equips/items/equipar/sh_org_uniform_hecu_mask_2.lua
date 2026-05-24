ITEM.name = "Противогаз медика HECU"
ITEM.description = ""
ITEM.model = "models/willardnetworks/update_items/m40_item.mdl"
ITEM.category = "[Униформа] HECU"
ITEM.width = 1
ITEM.height = 1
ITEM.weight = 1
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
ITEM.equip_slot = "head_gasmask"
ITEM.IsMask = true  
--------------------Visuals--------------------
ITEM.EQsound = "eftsounds/gear_backpack_use.wav"
ITEM.DEQsound = "eftsound/gear_helmet_drop.wav"
ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bDropOnDeath = true
ITEM.bodyGroups = {
	["Helmet"] = 4	
}