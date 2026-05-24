
PLUGIN.name = "Announcement System"
PLUGIN.description = "Adds a public announcement terminal."
PLUGIN.author = "Rostd/N8zone(Formerly Generic)"

ix.util.Include("sv_plugin.lua")
ix.util.Include("sv_serialization.lua")
ix.util.Include("sv_hooks.lua")
ix.util.Include("sv_logging.lua")
ix.util.Include("sv_paMessageValidation.lua")
ix.util.Include("sv_messageHandling.lua")


ix.util.Include("cl_plugin.lua")
AddCSLuaFile("cl_plugin.lua")

PLUGIN.bannedWords = {"bad"} -- dont use this, use the config option instead. This may be removed in the future.

PLUGIN.allowedRanks = {"RL", "DISP", "CMD"}

PLUGIN.configPrefixes = {
    ["pa"] = "announcement",
    ["dpa"] = "dispatch"
}


ix.config.Add("announcementIntro", "Громкоговорители по всему городу начинают издавать резкий сигнал, после чего появляется голос, говорящий от лица Министерства.", nil, {
    category = "Public Announcements"
})

ix.config.Add("announcementOutro", "Динамики по всему городу тихо потрескивают в течение нескольких мгновений, прежде чем снова отключиться.", nil, {
    category = "Public Announcements"
})

ix.config.Add("dispatchIntro", "Громкоговорители по всему городу начинают издавать резкий сигнал, после чего появляется голос, говорящий от лица Диспетчера.", nil, {
    category = "Public Announcements"
})

ix.config.Add("dispatchOutro", "Динамики по всему городу тихо потрескивают в течение нескольких мгновений, прежде чем снова отключиться.", nil, {
    category = "Public Announcements"
})

ix.config.Add("announcementSound", "npc/combine_gunship/ping_search.wav", "The sound that plays when an announcement is made.", nil, {
    category = "Public Announcements"
})


ix.config.Add("maxMessages", 4, "The maximum amount of 256 character chunks allowed to be sent to the server.", nil, {
    data = {min = 1, max = 10},
    category = "Public Announcements"
})

ix.config.Add("Cooldown", 120, "The cooldown between announcements in seconds.", nil, {
    data = {min = 1, max = 3600},
    category = "Public Announcements"
})

ix.config.Add("bannedWords", "separateWordsByComma", "A list of words that are not allowed to be used in announcements.", nil, {
    category = "Public Announcements"
})

function PLUGIN:GenerateRandomTitle(prefix)
    if(!prefix) then prefix = "" end
    local id = math.random(0,5000)
    local id = string.format("%04d", id)
    return prefix .. "PAT-I." .. id
end




function PLUGIN:InitializedChatClasses()
    ix.chat.Register("dpa",{
        CanHear = 10000000,
        OnChatAdd = function(self, speaker, text)
            chat.AddText(Color(195, 39, 39),text) -- (77, 148, 255)
        end,
        description = "test",
        deadCanChat = false
    })

    ix.chat.Register("dpai",{
        CanHear = 10000000,
        OnChatAdd = function(self, speaker, text)
            chat.AddText(Color(210, 20, 20),text) -- (0, 102, 255)
        end,
        description = "test",
        italic = true,
        deadCanChat = false
    })

    ix.chat.Register("pa",{
        CanHear = 10000000,
        OnChatAdd = function(self, speaker, text)
            chat.AddText(Color(0, 179, 60),text) -- 
        end,
        description = "test",
        deadCanChat = false
    })

    ix.chat.Register("pai",{
        CanHear = 10000000,
        OnChatAdd = function(self, speaker, text)
            chat.AddText(Color(0, 153, 51),text) -- (0, 102, 255)
        end,
        description = "test",
        italic = true,
        deadCanChat = false
    })
end 
