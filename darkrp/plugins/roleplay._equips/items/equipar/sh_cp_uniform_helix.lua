
ITEM.name = "Униформа [HELIX]"
ITEM.description = "Форма сотрудника HELIX. Форма с крестом, в который по какой-то там устаревшей конвенции нельзя стрелять, но увы, это уже не работает, как это задумывалось. Теперь этот крест - обычный опозновательный знак, куда надо целиться."
ITEM.model = "models/wn7new/metropolice/cpuniform.mdl"
ITEM.width = 2
ITEM.height = 2
ITEM.newSkin = 6
ITEM.category = "[Униформа] Гражданская оборона"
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
ITEM.replacements = {
    ["models/humans/pandafishizens/male_01.mdl"] = "models/rised_project/metropolice/rised_mpf_01.mdl",
    ["models/humans/pandafishizens/male_02.mdl"] = "models/rised_project/metropolice/rised_mpf_02.mdl",
    ["models/humans/pandafishizens/male_03.mdl"] = "models/rised_project/metropolice/rised_mpf_03.mdl",
    ["models/humans/pandafishizens/male_04.mdl"] = "models/rised_project/metropolice/rised_mpf_04.mdl",
    ["models/humans/pandafishizens/male_05.mdl"] = "models/rised_project/metropolice/rised_mpf_05.mdl",
    ["models/humans/pandafishizens/male_06.mdl"] = "models/rised_project/metropolice/rised_mpf_06.mdl",
    ["models/humans/pandafishizens/male_07.mdl"] = "models/rised_project/metropolice/rised_mpf_07.mdl",
    ["models/humans/pandafishizens/male_08.mdl"] = "models/rised_project/metropolice/rised_mpf_08.mdl",
    ["models/humans/pandafishizens/male_09.mdl"] = "models/rised_project/metropolice/rised_mpf_09.mdl",
    ["models/humans/pandafishizens/male_10.mdl"] = "models/rised_project/metropolice/rised_mpf_08.mdl",
    ["models/humans/pandafishizens/male_11.mdl"] = "models/rised_project/metropolice/rised_mpf_04.mdl",
    ["models/humans/pandafishizens/male_12.mdl"] = "models/rised_project/metropolice/rised_mpf_03.mdl",
    ["models/humans/pandafishizens/male_15.mdl"] = "models/rised_project/metropolice/rised_mpf_09.mdl",
    ["models/humans/pandafishizens/male_16.mdl"] = "models/rised_project/metropolice/rised_mpf_02.mdl",

    ["models/humans/pandafishizens/female_01.mdl"] = "models/rised_project/metropolice/rised_mpf_01fem.mdl",
    ["models/humans/pandafishizens/female_02.mdl"] = "models/rised_project/metropolice/rised_mpf_02fem.mdl",
    ["models/humans/pandafishizens/female_03.mdl"] = "models/rised_project/metropolice/rised_mpf_03fem.mdl",
    ["models/humans/pandafishizens/female_04.mdl"] = "models/rised_project/metropolice/rised_mpf_04fem.mdl",
    ["models/humans/pandafishizens/female_05.mdl"] = "models/rised_project/metropolice/rised_mpf_017fem.mdl",
    ["models/humans/pandafishizens/female_06.mdl"] = "models/rised_project/metropolice/rised_mpf_02fem.mdl",
    ["models/humans/pandafishizens/female_07.mdl"] = "models/rised_project/metropolice/rised_mpf_07fem.mdl",
    ["models/humans/pandafishizens/female_11.mdl"] = "models/rised_project/metropolice/rised_mpf_017fem.mdl",
    ["models/humans/pandafishizens/female_17.mdl"] = "models/rised_project/metropolice/rised_mpf_017fem.mdl",
    ["models/humans/pandafishizens/female_18.mdl"] = "models/rised_project/metropolice/rised_mpf_017fem.mdl",
    ["models/humans/pandafishizens/female_19.mdl"] = "models/rised_project/metropolice/rised_mpf_07fem.mdl",
    ["models/humans/pandafishizens/female_24.mdl"] = "models/rised_project/metropolice/rised_mpf_04fem.mdl",
    ["models/humans/pandafishizens/female_25.mdl"] = "models/rised_project/metropolice/rised_mpf_03fem.mdl",
}