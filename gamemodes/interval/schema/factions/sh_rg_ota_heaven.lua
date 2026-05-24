FACTION.name = "Сверхчеловеческий патруль [HEAVEN]"
FACTION.description = "Первый прототип счопа, После семичасовой войне"
FACTION.color = Color(139, 140, 122, 255)
FACTION.isDefault = false
FACTION.alignment = ALIGNMENT_COMBINE
FACTION.skinChange = true
FACTION.runSounds = {[0] = "NPC_CombineS.RunFootstepLeft", [1] = "NPC_CombineS.RunFootstepRight"}
-- Char Create stuff
FACTION.noGender = true
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/shopa.png", "smooth mips")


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
local tags = {"OHS:",}

function FACTION:GetDefaultName(client)
	return "С77.HEAVEN."..table.Random(tags)..math.random(3, 999), true
end


function FACTION:OnNameChanged(client, oldValue, value)
	local character = client:GetCharacter()

	if (!Schema:IsCombineRank(oldValue, "OIG") and Schema:IsCombineRank(value, "OIG")) then
		character:SetClass(CLASS_XS)
	end
end

function FACTION:OnTransferred(character)
	character:SetName(self:GetDefaultName())
	character:SetModel(self.models[1])
end

FACTION_HEAVEN = FACTION.index