PLUGIN.name = 'ForceFields'
PLUGIN.description = 'Better forcefields.'
PLUGIN.author = 'Mr.Mono @> Interval Imperium'
PLUGIN.version = 1.2

ix.util.Include 'cl_plugin.lua'
ix.util.Include 'sh_hooks.lua'
ix.util.Include 'sv_plugin.lua'
ix.util.Include 'sv_hooks.lua'

Interval = Interval or {}

local printTitle = SERVER and "> Interval [SV]: " or "> Interval [CL]: "
local TAB = "   "

function Interval.PrintSuccess(text)
	MsgC(TAB, Color(255, 165, 0), printTitle, color_white, text .. "\n")
end

Interval.PrintSuccess("'"..PLUGIN.name.." | Version "..PLUGIN.version.."' Successful loaded")

PLUGIN.modes = {
	[1] = {
		function(client, ent)
			if IsValid(client) then
				return !client:IsCombine()
			end
			return true
		end,
		"Combine access only",
		Color(0, 4, 255)
	},
	[2] = {
		function(client, ent)
			return client:GetCharacter():GetInventory():HasItem("cid")
		end,
		"Active",
		Color(240, 132, 8)
	},
	[3] = {
		function(client, ent)
			return false
		end,
		"Inactive",
		Color(200, 0, 0)
	},
}
