ITEM.name = "Бирюзовая Униформа"
ITEM.description = "Форма руководящих лиц рабочей партии."
ITEM.model = "models/willardnetworks/clothingitems/torso_ca_7.mdl"
ITEM.width = 2
ITEM.height = 2
ITEM.newSkin = 1
ITEM.category = "[Униформа] Партия союз"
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
    ["models/humans/pandafishizens/male_01.mdl"] = "models/player/scifi_male_01.mdl",
    ["models/humans/pandafishizens/male_02.mdl"] = "models/player/scifi_male_02.mdl",
    ["models/humans/pandafishizens/male_03.mdl"] = "models/player/scifi_male_03.mdl",
    ["models/humans/pandafishizens/male_04.mdl"] = "models/player/scifi_male_04.mdl",
    ["models/humans/pandafishizens/male_05.mdl"] = "models/player/scifi_male_05.mdl",
    ["models/humans/pandafishizens/male_06.mdl"] = "models/player/scifi_male_06.mdl",
    ["models/humans/pandafishizens/male_07.mdl"] = "models/player/scifi_male_07.mdl",
    ["models/humans/pandafishizens/male_08.mdl"] = "models/player/scifi_male_08.mdl",
    ["models/humans/pandafishizens/male_09.mdl"] = "models/player/scifi_male_09.mdl",
    ["models/humans/pandafishizens/male_10.mdl"] = "models/player/scifi_mp1.mdl",
    ["models/humans/pandafishizens/male_11.mdl"] = "models/player/scifi_mp3.mdl",
    ["models/humans/pandafishizens/male_12.mdl"] = "models/player/scifi_louis.mdl",
    ["models/humans/pandafishizens/male_15.mdl"] = "models/player/scifi_mp2.mdl",
    ["models/humans/pandafishizens/male_16.mdl"] = "models/player/scifi_plr.mdl",

    ["models/humans/pandafishizens/female_01.mdl"] = "models/player/scifi_female_01.mdl",
    ["models/humans/pandafishizens/female_02.mdl"] = "models/player/scifi_female_02.mdl",
    ["models/humans/pandafishizens/female_03.mdl"] = "models/player/scifi_female_03.mdl",
    ["models/humans/pandafishizens/female_04.mdl"] = "models/player/scifi_female_04.mdl",
    ["models/humans/pandafishizens/female_05.mdl"] = "models/player/scifi_fang.mdl",
    ["models/humans/pandafishizens/female_06.mdl"] = "models/player/scifi_female_06.mdl",
    ["models/humans/pandafishizens/female_07.mdl"] = "models/player/scifi_female_03.mdl",
    ["models/humans/pandafishizens/female_11.mdl"] = "models/player/scifi_hawke.mdl",
    ["models/humans/pandafishizens/female_17.mdl"] = "models/player/scifi_zoey.mdl",
    ["models/humans/pandafishizens/female_18.mdl"] = "models/player/scifi_hawke.mdl",
    ["models/humans/pandafishizens/female_19.mdl"] = "models/player/scifi_rochelle.mdl",
    ["models/humans/pandafishizens/female_24.mdl"] = "models/player/scifi_wraith.mdl",
    ["models/humans/pandafishizens/female_25.mdl"] = "models/player/scifi_rochelle.mdl",
}