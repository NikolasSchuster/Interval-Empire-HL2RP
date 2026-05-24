FACTION.name = "Сверхчеловеческий Патруль [NIGHTMARES]"
FACTION.description = "A transhuman Overwatch soldier produced by the Combine."
FACTION.color = Color(19, 79, 92, 255)
FACTION.isDefault = false
FACTION.alignment = ALIGNMENT_COMBINE
FACTION.runSounds = {[0] = "NPC_CombineS.RunFootstepLeft", [1] = "NPC_CombineS.RunFootstepRight"}

-- Char Create stuff
FACTION.noGender = true
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/shopa.png", "smooth mips")
function FACTION:OnCharacterCreated(client, character)
	character:SetAttrib("str", 20)
	character:SetAttrib("end", 25)
end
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
FACTION.skinChange = false
FACTION.allLanguages = true
FACTION.alwaysDatafile = true
FACTION.allowForcefieldPassage = true

FACTION.noSmuggler = true

-- Tables
FACTION.models = {
	"models/player/soldier_stripped.mdl"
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
local tags = {"CGS:",}

function FACTION:GetDefaultName(client)
	return "С77.NIGHTMARES."..table.Random(tags)..math.random(3, 999), true
end


function FACTION:OnTransferred(character)
	character:SetName(self:GetDefaultName())
	character:SetModel(self.models[1])
end
function FACTION:ModifyPlayerStep(ply, data)
	if ( data.ladder or data.submerged ) then
		return
	end

	local extraSounds = {}

	data.snd = string.Replace(data.snd, ".stepright", "")
	data.snd = string.Replace(data.snd, ".stepleft", "")

	for i = 1, 4 do
		extraSounds[#extraSounds + 1] = "player/footsteps/" .. data.snd .. i .. ".wav"
	end

	for _, v in ipairs(extraSounds) do
		EmitSound(v, ply:GetPos(), ply:EntIndex(), CHAN_AUTO, data.volume * (data.running and 0.5 or 0.4))
	end

	data.snd = "npc/combine_soldier/gear" .. math.random(1, 4) .. ".wav"
	data.volume = data.volume * (data.running and 0.5 or 0.4)
end

FACTION_NIGHTMARES = FACTION.index