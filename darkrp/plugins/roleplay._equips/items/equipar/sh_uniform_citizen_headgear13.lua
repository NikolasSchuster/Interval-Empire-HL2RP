ITEM.name = "Бронешлем «Алтын»"
ITEM.description = "Надёжная защита головы с высокой прочностью и улучшенной амортизацией ударов. При надевании невольно появляется желание материться по-русски."
ITEM.model = "models/eft_props/gear/helmets/helmet_maska_1sh_killa.mdl"
ITEM.category = "[Униформа] Гражданская"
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
ITEM.equip_slot = "helmet"
ITEM.IsMask = false 
--------------------Visuals--------------------

ITEM.outfitCategory = "Армор" -- название категории
ITEM.outfit_name = "Пидорасня" -- название оутфита
ITEM.bodyGroups = {
	["Headgear"] = 13
}
ITEM.bDropOnDeath = true
