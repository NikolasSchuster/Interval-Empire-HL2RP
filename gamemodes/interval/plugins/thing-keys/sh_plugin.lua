PLUGIN.name = "Лучшие замки"
PLUGIN.author = "GeFake"
PLUGIN.doorlock = PLUGIN.doorlocks or {}
local PLUGIN = PLUGIN

ix.util.Include("sh_commands.lua")
ix.util.Include("sv_plugin.lua")

local CHAR_META = ix.meta.character

function CHAR_META:IsHighRank()
    return false
end