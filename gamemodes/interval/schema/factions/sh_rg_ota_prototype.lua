FACTION.name = "Конскрипт майор дрель"
FACTION.description = "Первый прототип счопа, После семичасовой войне"
FACTION.color = Color(205, 92, 92, 255)
FACTION.isDefault = false
FACTION.skinChange = true
-- Char Create stuff
FACTION.noGender = true
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/shopa.png", "smooth mips")


FACTION.alignment = ALIGNMENT_COMBINE
-- Scoreboard Stuff
FACTION.isGloballyRecognized = false
FACTION.separateUnknownTab = true

-- Gameplay stuff
FACTION.saveItemsAfterDeath = false

FACTION.isCombineFaction = true

FACTION.canSeeWaypoints = true
FACTION.canAddWaypoints = true
FACTION.canRemoveWaypoints = true
FACTION.canUpdateWaypoints = true

FACTION.allLanguages = true
FACTION.alwaysDatafile = true
FACTION.allowForcefieldPassage = true

FACTION.noSmuggler = true

-- Tables
FACTION.models = {
	"models/humans/pandafishizens/male_01.mdl",
	"models/humans/pandafishizens/male_02.mdl",
	"models/humans/pandafishizens/male_03.mdl",
	"models/humans/pandafishizens/male_04.mdl",
	"models/humans/pandafishizens/male_05.mdl",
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

FACTION_PROTOTYPE = FACTION.index