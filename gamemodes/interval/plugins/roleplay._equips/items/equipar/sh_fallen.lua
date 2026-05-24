
ITEM.name = "Униформа экзоскелет сторож"
ITEM.description = "Продвинутый боевой костюм, сочетающий в себе усиленные бронепластины, встроенные сенсоры и сервоприводы. Оснащён герметичным шлемом с оптическим модулем и системой жизнеобеспечения. Создан для операций в условиях повышенной угрозы и обеспечивает владельцу превосходство в бою и защиту от внешних факторов."
ITEM.model = "models/willardnetworks/update_items/armor01_item.mdl"
ITEM.width = 2
ITEM.height = 2
ITEM.category = "[Униформа] Падшего"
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
ITEM.replacements = "models/player/tech_titanfall2_pulsepilot_female.mdl"