
ITEM.name = "Белая строительная каска"
ITEM.description = "Отличная защита головы на стройплощадке. Время немного её потрепало, но она по-прежнему надёжна."
ITEM.model = "models/willardnetworks/update_items/workercap_item.mdl"
ITEM.category = "[Униформа] Гражданская"
ITEM.weight = 0.2
ITEM.damage = {
    0.9, -- Пулестойкость
    0.9, -- Защита от порезов
    1, -- Электрозащита
    1, -- Термозащита
    1, -- Радиозащита
    1, -- Химзащита
    1, -- Взрывчатка
    1, -- Защита от падения
}
ITEM.Strengthneed = 0
ITEM.HitGroupScaleDmg = {
	[HITGROUP_HEAD] = true   ,
	[HITGROUP_CHEST] = false  ,
	[HITGROUP_STOMACH] = false  ,
	[HITGROUP_LEFTARM] = false  ,
	[HITGROUP_RIGHTARM] = false  ,
	[HITGROUP_LEFTLEG] = false  ,
	[HITGROUP_RIGHTLEG] = false  ,
}

ITEM.quality = "common"
ITEM.equip_slot = "helmet"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bodyGroups = {
	["Headgear"] = 9
}
ITEM.bDropOnDeath = true