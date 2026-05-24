FACTION.name = "Партиец коммандос"
FACTION.description = "Департамент Городского Совета Лоялистов"
FACTION.color = Color(117, 21, 30)
FACTION.isDefault = false
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/commandos.png", "smooth mips")
FACTION.skinChange = true
FACTION.humanVoices = true

FACTION.models = {
	"models/flex/cmbofs/male/male_09.mdl",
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


FACTION_PTYCMDO = FACTION.index
