FACTION.name = "Партия Union"
FACTION.description = "Департамент Городского Совета Лоялистов"
FACTION.color = Color(95, 158, 160, 255)
FACTION.isDefault = false
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/event_combine.png", "smooth mips")
FACTION.skinChange = true
FACTION.humanVoices = true

FACTION.models = {
	"models/humans/pandafishizens/female_01.mdl",
	"models/humans/pandafishizens/female_02.mdl",
	"models/humans/pandafishizens/female_03.mdl",
	"models/humans/pandafishizens/female_04.mdl",
	"models/humans/pandafishizens/female_06.mdl",
	"models/humans/pandafishizens/female_07.mdl",
	"models/humans/pandafishizens/female_11.mdl",
	"models/humans/pandafishizens/female_17.mdl",
	"models/humans/pandafishizens/female_18.mdl",
	"models/humans/pandafishizens/female_19.mdl",
	"models/humans/pandafishizens/female_24.mdl",
	"models/humans/pandafishizens/female_25.mdl",
	"models/humans/pandafishizens/male_01.mdl",
	"models/humans/pandafishizens/male_02.mdl",
	"models/humans/pandafishizens/male_03.mdl",
	"models/humans/pandafishizens/male_04.mdl",
	"models/humans/pandafishizens/male_05.mdl",
	"models/humans/pandafishizens/female_05.mdl",
	"models/humans/pandafishizens/male_06.mdl",
	"models/humans/pandafishizens/male_07.mdl",
	"models/humans/pandafishizens/male_08.mdl",
	"models/humans/pandafishizens/male_09.mdl",
	"models/humans/pandafishizens/male_10.mdl",
	"models/humans/pandafishizens/male_11.mdl",
	"models/humans/pandafishizens/male_12.mdl",
	"models/humans/pandafishizens/male_15.mdl",
	"models/humans/pandafishizens/male_16.mdl"
}

FACTION.npcRelations = {
	-- Альянса
	["npc_combine_camera"] = D_NU,
	["npc_turret_ceiling"] = D_NU,
	["npc_cscanner"] = D_NU,
	["npc_combinedropship"] = D_NU,
	["npc_combinegunship"] = D_NU,
	["npc_combine_s"] = D_NU,
	["npc_helicopter"] = D_NU,
	["npc_metropolice"] = D_NU,
	["npc_rollermine"] = D_NU,
	["npc_clawscanner"] = D_NU,
	["npc_stalker"] = D_NU,
	["npc_strider"] = D_NU,
	["npc_turret_floor"] = D_NU,
	["npc_manhack"] = D_NU,
	["npc_hunter"] = D_NU,
	-- Ребелы
	["npc_citizen"] = D_HT,
	["npc_vortigaunt"] = D_HT
}

function FACTION:OnCharacterCreated(client, character)
	local inventory = character:GetInventory()
end

FACTION.Ranks = {
    [1] = {"Рекрут", nil, nil },
    [2] = {"Рядовой", nil, nil },
    [3] = {"Капрал", "icon16/medal_bronze_1.png", nil},
    [4] = {"Сержант", "icon16/medal_silver_1.png", nil},
    [5] = {"Лейтенант", "icon16/medal_silver_1.png", nil, true},
    [6] = {"Старший лейтенант", "icon16/medal_silver_1.png", nil, true},
    [7] = {"Командир", "icon16/medal_gold_1.png", nil, true}
}

FACTION_LOALIST = FACTION.index
