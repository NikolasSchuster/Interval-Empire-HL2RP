local PLUGIN = PLUGIN


function PLUGIN:ValidateMessage(client, message, silent)
    if(ContainsBannedWords(message)) then
        if(!silent) then
            client:Notify("Ваше сообщение содержит запрещенные слова.")
            PLUGIN:NotifyStaff(client:GetName() .. " пытался сделать объявление, содержащее запрещенные слова.")
        end

        return false
    end

    if(!InLegalRange(client)) then
        if(!silent) then
            client:Notify("Вы находитесь вне зоны действия консоли публичного оповещения.")
            ix.log.Add( client, "paConsoleIllegalRange" )
            PLUGIN:NotifyStaff(client:GetName() .. " предпринята попытка сделать объявление, находясь вне зоны действия консоли публичного оповещения. Возможно, пользователь злоупотребляет сетевыми сообщениями.")
        end
        return false
    end

    return true

end

function ContainsBannedWords(message)
    local bannedWords = {}
    bannedWords = StringToTable(ix.config.Get("bannedWords", ""), ",")

    for _, v in ipairs(bannedWords) do
        if(string.find(message:lower(), v)) then
            return true
        end
    end
    return false
end

function StringToTable(str, sep)
    local t = {}
    for substr in string.gmatch(str, "([^" .. sep .. "]+)") do
        toInsert = substr:gsub("\n", " ")
        table.insert(t, toInsert)
    end
    return t
end

function InLegalRange(client)
    local pos = client:GetPos()
    for _, v in ipairs(ents.FindByClass("ix_paconsole")) do
        if(math.Distance(pos.x, pos.y, v:GetPos().x, v:GetPos().y) < 100) then
            return true
        end
    end

    for _, v in ipairs(ents.FindByClass("ix_dpaconsole")) do
        if(math.Distance(pos.x, pos.y, v:GetPos().x, v:GetPos().y) < 100) then
            return true
        end
    end

    return false
end

function PLUGIN:ValidateChatClass(client, class)
    if(class == "pa" or class == "dpa") then
        return true
    end
    return false
end