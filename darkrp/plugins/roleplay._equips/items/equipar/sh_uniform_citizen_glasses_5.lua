
ITEM.name = "Сварочные очки"
ITEM.description = "Прочные очечи с  тёмными линзами, обеспечивают защиту глаз от ярких искр и интенсивного света во время работы."
ITEM.model = "models/eft_props/gear/eyewear/glasses_welder.mdl"
ITEM.category = "[Униформа] Гражданская"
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
	[HITGROUP_HEAD] = false  ,
	[HITGROUP_CHEST] = false  ,
	[HITGROUP_STOMACH] = false  ,
	[HITGROUP_LEFTARM] = false  ,
	[HITGROUP_RIGHTARM] = false  ,
	[HITGROUP_LEFTLEG] = false  ,
	[HITGROUP_RIGHTLEG] = false  ,
}

ITEM.quality = "common"
ITEM.equip_slot = "head_glasses"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bodyGroups = {
	["Glasses"] = 5
}
ITEM.bDropOnDeath = true