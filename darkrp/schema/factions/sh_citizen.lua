FACTION.name = "Гражданин"
FACTION.description = "Обычный гражданин под надзором Вселенского Союза."
FACTION.color = Color(53, 94, 59, 255)
FACTION.isDefault = true
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/citizengaz.png", "smooth mips")
FACTION.skinChange = true
FACTION.humanVoices = true

FACTION.models = {
	"models/humans/pandafishizens/female_01.mdl",
	"models/humans/pandafishizens/female_02.mdl",
	"models/humans/pandafishizens/female_03.mdl",
	"models/humans/pandafishizens/female_04.mdl",
	"models/humans/pandafishizens/female_05.mdl",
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
	["npc_combine_camera"] = D_HT,
	["npc_turret_ceiling"] = D_HT,
	["npc_cscanner"] = D_HT,
	["npc_combinedropship"] = D_HT,
	["npc_combinegunship"] = D_HT,
	["npc_combine_s"] = D_HT,
	["npc_helicopter"] = D_HT,
	["npc_metropolice"] = D_HT,
	["npc_rollermine"] = D_HT,
	["npc_clawscanner"] = D_HT,
	["npc_stalker"] = D_HT,
	["npc_strider"] = D_HT,
	["npc_turret_floor"] = D_HT,
	["npc_manhack"] = D_HT,
	["npc_hunter"] = D_HT,
	-- Ребелы
	["npc_citizen"] = D_NU,
	["npc_vortigaunt"] = D_NU
}

function FACTION:OnCharacterCreated(client, character)
	local inventory = character:GetInventory()
	inventory:Add("book_resist", 1)
	inventory:Add("transfer_papers", 1, {
		citizen_name = character:GetName(),
		unique = math.random(0001,1000),
		issue_date = tostring(TimeString)
	})
end
FACTION_CITIZEN = FACTION.index
