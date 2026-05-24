FACTION.name = "Синтент SAK"
FACTION.description = "A transhuman Overwatch soldier produced by the Combine."
FACTION.color = Color(196, 30, 58)
FACTION.isDefault = false
FACTION.runSounds = {[0] = "NPC_CombineS.RunFootstepLeft", [1] = "NPC_CombineS.RunFootstepRight"}
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/cremator.png", "smooth mips")
FACTION.skinChange = true
function FACTION:OnCharacterCreated(client, character)
	character:SetAttrib("stm", 100)
	character:SetAttrib("end", 100)
end
-- Функция, которая вызывается при загрузке персонажа
function FACTION:OnCharacterLoaded(client, character)
end
FACTION.models = {
	"models/assaslek/player/assaslek.mdl"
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

-- Functions
local tags = {"SAK:",}

function FACTION:GetDefaultName(client)
	return "С77.SYNTENT."..table.Random(tags)..math.random(3, 999), true
end


FACTION_SAK = FACTION.index