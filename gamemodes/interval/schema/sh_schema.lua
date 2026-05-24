
Schema.name = "Interval Imperial"
Schema.author = "nebulous.cloud"
Schema.description = "HL2RP Проект основанный на тематике Beta"

ix.sv = ix.sv or {}

ix.DX = ix.DX or ix.util.Include("libs/thirdparty/cl_rndx.lua")
-- Include netstream
ix.util.Include("libs/thirdparty/sh_netstream2.lua")
ix.util.Include("libs/thirdparty/cl_rndx.lua")

ix.util.Include("sh_configs.lua")
ix.util.Include("sh_commands.lua")

ix.util.Include("cl_schema.lua")
ix.util.Include("cl_hooks.lua")
ix.util.Include("sh_hooks.lua")
ix.util.Include("sh_voices.lua")
ix.util.Include("sv_schema.lua")
ix.util.Include("sv_hooks.lua")

ix.util.Include("sh_cassettes_items.lua")

ix.util.Include("meta/sh_player.lua")
ix.util.Include("meta/sv_player.lua")
ix.util.Include("meta/sh_character.lua")

ix.flag.Add("v", "Access to light blackmarket goods.")
ix.flag.Add("V", "Access to heavy blackmarket goods.")

ALIGNMENT_NEUTRAL = 0
ALIGNMENT_RESISTANCE = 1
ALIGNMENT_COMBINE = 2

ALIGNMENT_ENUMS = {
	[ALIGNMENT_NEUTRAL] = "Neutral",
	[ALIGNMENT_RESISTANCE] = "Resistance",
	[ALIGNMENT_COMBINE] = "Combine"
}

ALIGNMENT_ENEMIES = {
	[ALIGNMENT_COMBINE] = {ALIGNMENT_RESISTANCE},
	[ALIGNMENT_RESISTANCE] = {ALIGNMENT_COMBINE}
}

ix.colors = {
	red = Color(255,0,0,255),
	green = Color(0,255,0,255),
	blue = Color(0,0,255,255),
	yellow = Color(255,255,0,255),
	rebel = Color(255,150,0),
	combine = Color(0,150,255),
	[ALIGNMENT_NEUTRAL] = color_white,
	[ALIGNMENT_RESISTANCE] = Color(255,150,0),
	[ALIGNMENT_COMBINE] = Color(0,150,255)
}

function ix.FindByAlignment(alignment)
	local players = {}

	for client, character in ix.util.GetCharacters() do
		local charAlign = character:GetAlignment()

		if charAlign == alignment then
			table.insert(players, client)
		end
	end

	return players
end

function ix.GetOppositeAlignment(alignment)
	if alignment == ALIGNMENT_COMBINE then
		return ALIGNMENT_RESISTANCE
	elseif alignment == ALIGNMENT_RESISTANCE then
		return ALIGNMENT_COMBINE
	end
end

function ix.GetAlignmentName(alignment)
	if alignment == ALIGNMENT_COMBINE then
		return "Combine"
	elseif alignment == ALIGNMENT_RESISTANCE then
		return "Resistance"
	end
end

function ix.GetEnemiesOfAlignment(alignment)
	return ALIGNMENT_ENEMIES[alignment] or {}
end

function ix.IsEnemyOfAlignment(alignment, enemy)
	if isnumber(enemy) then
		return table.HasValue(ALIGNMENT_ENEMIES[alignment] or {}, enemy)
	else
		local character = enemy:GetCharacter()
		local enemyAlignment = character and character:GetAlignment()
		return character and table.HasValue(ALIGNMENT_ENEMIES[alignment] or {}, enemyAlignment) or table.HasValue(ALIGNMENT_ENEMIES[alignment] or {}, ALIGNMENT_NEUTRAL)
	end
end

function Schema:ZeroNumber(number, length)
	local amount = math.max(0, length - string.len(number))
	return string.rep("0", amount)..tostring(number)
end

function Schema:IsCombineRank(text, rank)
	return string.find(text, "[%D+]"..rank.."[%D+]")
end

do
	local CLASS = {}
	CLASS.color = Color(150, 100, 100)
	CLASS.format = "Dispatch broadcasts \"%s\""

	function CLASS:CanSay(speaker, text)
		if (!speaker:IsCombine()) then
			speaker:NotifyLocalized("notAllowed")

			return false
		end
	end

	function CLASS:OnChatAdd(speaker, text)
		chat.AddText(self.color, string.format(self.format, text))
	end

	ix.chat.Register("dispatch", CLASS)
end

do
	local CLASS = {}
	CLASS.color = Color(75, 150, 50)
	CLASS.format = "%s radios in \"%s\""

	function CLASS:CanHear(speaker, listener)
		local character = listener:GetCharacter()
		local inventory = character:GetInventory()
		local bHasRadio = false

		for k, v in pairs(inventory:GetItemsByUniqueID("handheld_radio", true)) do
			if (v:GetData("enabled", false) and speaker:GetCharacter():GetData("frequency") == character:GetData("frequency")) then
				bHasRadio = true
				break
			end
		end

		return bHasRadio
	end

	function CLASS:OnChatAdd(speaker, text)
		text = speaker:IsCombine() and string.format("<:: %s ::>", text) or text
		chat.AddText(self.color, string.format(self.format, speaker:Name(), text))
	end

	ix.chat.Register("radio", CLASS)
end

do
	local CLASS = {}
	CLASS.color = Color(255, 255, 175)
	CLASS.format = "%s radios in \"%s\""

	function CLASS:GetColor(speaker, text)
		if (LocalPlayer():GetEyeTrace().Entity == speaker) then
			return Color(175, 255, 175)
		end

		return self.color
	end

	function CLASS:CanHear(speaker, listener)
		if (ix.chat.classes.radio:CanHear(speaker, listener)) then
			return false
		end

		local chatRange = ix.config.Get("chatRange", 280)

		return (speaker:GetPos() - listener:GetPos()):LengthSqr() <= (chatRange * chatRange)
	end

	function CLASS:OnChatAdd(speaker, text)
		text = speaker:IsCombine() and string.format("<:: %s ::>", text) or text
		chat.AddText(self.color, string.format(self.format, speaker:Name(), text))
	end

	ix.chat.Register("radio_eavesdrop", CLASS)
end

do
	local CLASS = {}
	CLASS.color = Color(175, 125, 100)
	CLASS.format = "%s requests \"%s\""

	function CLASS:CanHear(speaker, listener)
		return listener:IsCombine() or speaker:Team() == FACTION_ADMIN
	end

	function CLASS:OnChatAdd(speaker, text)
		chat.AddText(self.color, string.format(self.format, speaker:Name(), text))
	end

	ix.chat.Register("request", CLASS)
end

do
	local CLASS = {}
	CLASS.color = Color(175, 125, 100)
	CLASS.format = "%s requests \"%s\""

	function CLASS:CanHear(speaker, listener)
		if (ix.chat.classes.request:CanHear(speaker, listener)) then
			return false
		end

		local chatRange = ix.config.Get("chatRange", 280)

		return (speaker:Team() == FACTION_CITIZEN and listener:Team() == FACTION_CITIZEN)
		and (speaker:GetPos() - listener:GetPos()):LengthSqr() <= (chatRange * chatRange)
	end

	function CLASS:OnChatAdd(speaker, text)
		chat.AddText(self.color, string.format(self.format, speaker:Name(), text))
	end

	ix.chat.Register("request_eavesdrop", CLASS)
end

do
	local CLASS = {}
	CLASS.color = Color(150, 125, 175)
	CLASS.format = "%s broadcasts \"%s\""

	function CLASS:CanSay(speaker, text)
		if (speaker:Team() != FACTION_ADMIN) then
			speaker:NotifyLocalized("notAllowed")

			return false
		end
	end

	function CLASS:OnChatAdd(speaker, text)
		chat.AddText(self.color, string.format(self.format, speaker:Name(), text))
	end

	ix.chat.Register("broadcast", CLASS)
end

ix.command.Add("Try", {
	description = "@cmdTry",
	arguments = nil,
	OnRun = function(self, client)
		local value = math.random(0, 100)

		ix.chat.Send(client, "try", value > 50 and "удачно" or "неудачно", nil, nil, {
			color = value > 50 and Color(176, 187, 173) or Color(206, 180, 180)
		})
	end
})

ix.chat.Register("try", {
	format = "** %s испытывает удачу. Результат: %s.",
	color = ix.config.Get("chatColor", Color(183, 173, 187)),
	CanHear = ix.config.Get("chatRange", 280),
	deadCanChat = true,
	OnChatAdd = function(self, speaker, text, bAnonymous, data)
		chat.AddText(data.color or self.color, string.format(self.format, speaker:Name(), text))
	end
})