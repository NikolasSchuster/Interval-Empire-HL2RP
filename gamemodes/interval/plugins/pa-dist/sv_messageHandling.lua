local PLUGIN = PLUGIN

function PLUGIN:HandleMessage(ply, message, chatClass)

    if(!PLUGIN:ValidateChatClass(ply, chatClass)) then
        PLUGIN:NotifyStaff(client:GetName() .. " предпринята попытка сделать объявление в нелегальном чате. Возможно, это злоупотребление сетевыми сообщениями.")
        return
    end
    message = message:gsub("^%l", string.upper)

    if(!PLUGIN:ValidateMessage(ply, message)) then return end

    if(true) then
        split = MessageToTable(message)
        messages = {}
        currentMessage = ""
        for k,v in ipairs(split) do
            if(#currentMessage + #v > 256 or string.byte(v, 1) == 10) then
                table.insert(messages, currentMessage)
                currentMessage = ""
            end
            currentMessage = currentMessage .. v
        end
        table.insert(messages, currentMessage)
        
    end
    MakeAnnouncement(ply, messages, chatClass)
end


function MessageToTable(str)
    local t = {}
    local f = function(w, p)
        if(w != "") then
            table.insert(t, w .. (p or ""))
        end
        return ""
    end

    str:gsub("([^%.%!%?]+[%.%!%?])", f) -- Capture everything up to and including punctuation
    local remainder = str:gsub("([^%.%!%?]+[%.%!%?])", "") -- Remove those captured parts
    if remainder:match("%S") then -- If there's something left that's not whitespace
        table.insert(t, remainder)
    end
    return t
end



function MakeAnnouncement(client, messages, chatClass)

    timer.Simple(0.25, function()
        PLUGIN.messageInProgress = true
    end)

    
    if(!chatClass) then chatClass = "pa" end
    local interactiveChatClass = chatClass .. "i"
    net.Start("startAnnouncement")
    net.Broadcast()
    local configPrefix = PLUGIN.configPrefixes[chatClass] or "pa"

    local intro = ix.config.Get(configPrefix .. "Intro")
    local outro = ix.config.Get(configPrefix .. "Outro")

    ix.chat.Send(client, interactiveChatClass, string.format("*%s*\n", intro))

    function sendChats(key)
        
        if(key > #messages) then
            local delay = (0.07 * #outro) + 1
            timer.Simple(0.1, function()
                ix.chat.Send(client, interactiveChatClass, string.format("*%s*", outro))
                PLUGIN.messageInProgress = false
            end)
            return
        end
        
        ix.chat.Send(client, chatClass, messages[key])
        
        local delay = (0.07 * #messages[key]) + 1
        timer.Simple(delay, function()
            sendChats(key + 1)
        end)
    end

    timer.Simple(7, function()
        sendChats(1)
    end)
end