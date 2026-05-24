local PLUGIN = PLUGIN

PLUGIN.name = "Combine Hud"
PLUGIN.author = "mono.developer"
PLUGIN.description = ""

stability = stability or {}
ix.ii = ix.ii or {}

ix.ii.notifications = ix.ii.notifications or {}

PLUGIN.teams = {}

function PLUGIN:GetReceivers()
	local recievers = {}

	for _, client in pairs(player.GetAll()) do
		if (client:IsCombine()) then
			table.insert(recievers, client)
		end
	end

	return recievers
end

ix.util.Include('cl_hud.lua')
ix.util.Include('cl_boot.lua')
ix.util.Include('cl_hooks.lua')
ix.util.Include('cl_plugin.lua')
ix.util.Include('sv_hooks.lua')
ix.util.Include('sv_plugin.lua')


ix.chat.Register("ptradio", {
    description = "",
    prefix = {"/PTRadio", "/PTR"},
    font = "ixRadioFont",
    indicator = "chatPerforming",
    deadCanChat = false,
    color = Color(21, 146, 42), -- 21, 56, 146
    CanSay = function(self, speaker, text)
        return speaker:IsCombine() and speaker.curTeam
    end,
    OnChatAdd = function(self, speaker, text)
        if not ( IsValid(speaker) ) then
            return
        end

        chat.AddText(Color(21, 146, 42), "[ОТРЯД] "..speaker:Nick().." <:: ", text, " ::>")
    end,
    CanHear = function(self, speaker, receiver)
        return speaker.curTeam == receiver.curTeam
    end,
})

ix.command.Add("PTCreate", {
	description = "@cmdPTCreate",
	arguments = bit.bor(ix.type.number, ix.type.optional),
	OnRun = function(self, client, index)
		if (!client:IsCombine()) then
			return "@CannotUseTeamCommands"
		end

		if (!index) then
			return client:RequestString("@cmdPTCreate", "@cmdCreatePTDesc", function(text) ix.command.Run(client, "PTCreate", {text}) end, "")
		end

		return PLUGIN:CreateTeam(client, index)
	end
})

ix.command.Add("PTJoin", {
	description = "@cmdPTJoin",
	arguments = ix.type.number,
	OnRun = function(self, client, index)
		if (!client:IsCombine()) then
			return "@CannotUsePTCommands"
		end

		return PLUGIN:JoinTeam(client, index)
	end
})

ix.command.Add("PTLeave", {
	description = "@cmdPTLeave",
	OnRun = function(self, client)
		if (!client:IsCombine()) then
			return "@CannotUsePTCommands"
		end

		return PLUGIN:LeaveTeam(client)
	end
})

ix.command.Add("PTLead", {
	description = "@cmdPTLead",
	arguments = bit.bor(ix.type.player, ix.type.optional),
	OnRun = function(self, client, target)
		if (!client:IsCombine()) then
			return "@CannotUseTeamCommands"
		end

		if (target == client or !target) then
			target = client
		end

		local index = target.curTeam

		if (!PLUGIN.teams[index]) then return "@TargetNoCurrentTeam" end

		if (!client:IsCombine()) then
			if (client.curTeam != target.curTeam) then return "@TargetNotSameTeam" end

			if (PLUGIN.teams[index]["owner"]) then
				if (target == client) then return "@TeamAlreadyHasOwner" end
				if (!client.isTeamOwner) then return "@CannotPromoteTeamMembers" end
			end
		end

		if (target == client or !target) then
			if (PLUGIN:SetTeamOwner(index, target)) then
				return "@TeamOwnerAssume"
			end
		end

		return PLUGIN:SetTeamOwner(index, target)
	end
})

ix.command.Add("PTKick", {
	description = "@cmdPTKick",
	arguments = ix.type.player,
	OnRun = function(self, client, target)
		if (!client:IsCombine()) then
			return "@CannotUseTeamCommands"
		end

		local index = target.curTeam

		if (!PLUGIN.teams[index]) then return "@TargetNoCurrentTeam" end

		if (client.curTeam != target.curTeam and !client:IsCombine()) then return "@TargetNotSameTeam" end

		if (!client.isTeamOwner and !client:IsCombine()) then return "@CannotKickTeamMembers" end

		PLUGIN:LeaveTeam(target)

		return "@KickedFromTeam", target:GetName()
	end
})

ix.command.Add("PTReassign", {
	description = "@cmdPTReassign",
	arguments = {bit.bor(ix.type.number, ix.type.optional), bit.bor(ix.type.number, ix.type.optional)},
	OnRun = function(self, client, newIndex, oldIndex)
		if (!client:IsCombine()) then
			return "@CannotUseTeamCommands"
		end

		local index = client.curTeam

		if (!oldIndex and index) then
			oldIndex = index
		end

		if (!client:IsCombine()) then
			if (!PLUGIN.teams[oldIndex]) then return "@NoCurrentTeam" end
			if (!client.isTeamOwner) then return "@CannotReassignTeamIndex" end
		end

		if (newIndex and oldIndex) then
			return PLUGIN:ReassignTeam(oldIndex, newIndex)
		else
			return client:RequestString("@cmdPTReassign", "@cmdReassignPTDesc", function(text) ix.command.Run(client, "PTReassign", {text, oldIndex}) end, "")
		end
	end
})

if SERVER then
	function ix.ii.AddNotification(client, text, color, duration, snd)
		if isnumber(client) then
			for _, pl in ipairs(ix.ii.FindByAlignment(client)) do
				netstream.Start(pl, "hlwNotify", text, color, duration, snd)
			end

			return true
		end

		netstream.Start(client, "hlwNotify", text, color, duration, snd)
	end
else
	netstream.Hook("hlwNotify", function(text, color, duration, snd)
		ix.ii.AddNotification(text, color, duration, snd)
	end)

	function ix.ii.AddNotification(text, color, duration, snd)
		local notif = {}
		notif.text = text
		notif.color = color
		notif.duration = duration or 5
		notif.start = CurTime()
		notif.finish = CurTime() + notif.duration
		notif.sound = snd or "npc/roller/mine/rmine_predetonate.wav"

		table.insert(ix.ii.notifications, notif)

		if #ix.ii.notifications == 1 then
			surface.PlaySound(notif.sound or "npc/roller/mine/rmine_predetonate.wav")
		end

		-- Add to console
		MsgC(color, text .. "\n")
	end
end


local function IsOverwatchCharacter(character)
	local eliteFaction = (FACTION_OTA or _G.FACTION_OTA) or (FACTION_SYNTH or _G.FACTION_SYNTH)
	return character and character.GetFaction and eliteFaction and character:GetFaction() == eliteFaction
end

local function SetBootPreference(client, state)
	local character = IsValid(client) and client:GetCharacter()
	if character then
		character:SetData("hudBootDisabled", state)
		if character.Save then
			character:Save()
		end
	end
	if IsValid(client) and client.SetData then
		client:SetData("hudBootDisabled", state)
	end
	if IsValid(client) then
		client:SetLocalVar("hudBootDisabled", state)
	end
end

ix.config.Add("Boot CMB", ix.type.bool, true, {
    description = "Вкл или Выкл интерфейс загрузки",
    category = "Альянс",
})

if SERVER then
	util.AddNetworkString("ixCombineHUDBootup")
	util.AddNetworkString("ixCombineHUDBootupTest")

	
	//local function IsOverwatchCharacter(character)
	//	local eliteFaction = (FACTION_OTA or _G.FACTION_OTA) or (FACTION_SYNTH or _G.FACTION_SYNTH)
	//	return character and character.GetFaction and eliteFaction and character:GetFaction() == eliteFaction
	//end
	
	local function IsOverwatchCharacter(character)
		return character and character:IsCombine()
	end
	
	function PLUGIN:PlayerLoadedCharacter(client, character, oldChar)
		if not IsValid(client) or not character then return end
		if ix.config.Get('Boot CMB', false) then return end

		local isOverwatch = IsOverwatchCharacter(character)
		if isOverwatch then
			net.Start("ixCombineHUDBootup")
			net.WriteBool(isOverwatch)
			net.WriteUInt(character:GetID() or 0, 32)
			net.Send(client)
		end
	end
end
ix.command.Add("TestHUDBoot", {
	alias = {"testhudboot"},
	description = "Превью Загрузки у Combine.",
	adminOnly = true,
	arguments = {
		ix.type.optionalString
	},
	OnRun = function(self, client, variant)
		local isOverwatch = (variant or ""):lower() == "overwatch"
		net.Start("ixCombineHUDBootup")
		net.WriteBool(isOverwatch)
		net.Send(client)
	end
})
