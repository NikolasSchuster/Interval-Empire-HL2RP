FACTION.name = "Мутанты"
FACTION.description = "Обычный гражданин под надзором Вселенского Союза."
FACTION.color = Color(53, 94, 59, 255)
FACTION.isDefault = true
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/citizengaz.png", "smooth mips")
FACTION.skinChange = true
FACTION.humanVoices = true
FACTION.maxHealth = 200

function FACTION:OnCharacterCreated(client, character)
	character:SetAttrib("stm", 50)
	character:SetAttrib("end", 50)
end

function FACTION:OnSpawn(client)
    client:SetMaxHealth(1000)
    client:SetHealth(1000)
end

FACTION.models = {
	"models/zekkriel/ichthyomonster.mdl"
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
	["npc_citizen"] = D_HT,
	["npc_vortigaunt"] = D_HT
}

FACTION_ZEN = FACTION.index
