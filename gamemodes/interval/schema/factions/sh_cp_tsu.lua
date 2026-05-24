FACTION.name = "Гражданская Оборона [TSU]"
FACTION.description = "Сотрудник технического отдела, работающий в Гражданской Обороне."
FACTION.color = Color(184, 124, 32, 255)
FACTION.isDefault = false
-- Char Create Stuff
FACTION.alignment = ALIGNMENT_COMBINE
FACTION.banner = ix.util.GetMaterial("materials/willardnetworks/faction_imgs/metropolice.png", "smooth mips")
FACTION.skinChange = true
-- Scoreboard Stuff
FACTION.isGloballyRecognized = false
FACTION.separateUnknownTab = true

FACTION.isCombineFaction = true
FACTION.canSeeWaypoints = true
FACTION.canAddWaypoints = true


-- Tables
FACTION.runSounds = {[0] = "NPC_MetroPolice.RunFootstepLeft", [1] = "NPC_MetroPolice.RunFootstepRight"}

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

-- Functions
local tags = {"TSU:",}

function FACTION:GetDefaultName(client)
	return "С77.03."..table.Random(tags)..math.random(4, 9999), true
end

function FACTION:OnCharacterCreated(client, character)

    local inventory = character:GetInventory()
end

function FACTION:OnTransferred(character)
	character:SetName(self:GetDefaultName())
end

function FACTION:ModifyPlayerStep(ply, data)
	if not ( IsValid(ply) ) then
		return
	end

	local char = ply:GetCharacter()

	if not ( char ) then
		return
	end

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

	data.snd = "npc/metropolice/gear" .. math.random(1, 4) .. ".wav"
	data.volume = data.volume * (data.running and 0.5 or 0.4)
end


FACTION_TSU = FACTION.index
