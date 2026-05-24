local PLUGIN = PLUGIN
util.AddNetworkString("paConsole")
util.AddNetworkString("startAnnouncement")
util.AddNetworkString("finishPAConsole")

print("Rostd's Public Service Announcement plugin loaded.")


PLUGIN.messageInProgress = false

net.Receive("paConsole", function(len, ply)
    if(PLUGIN.messageInProgress) then ply:Notify("Сообщение уже отправлено, пожалуйста, дождитесь окончания отправки текущего сообщения.") return end
    local message = net.ReadString()
    local chatClass = net.ReadString()

    if(!chatClass) then chatClass = "pa" end

    if(!PLUGIN:ValidateChatClass(ply, chatClass)) then PLUGIN:NotifyStaff(ply:Name() .. " пытался отправить незаконное сетевое сообщение.") return end

    PLUGIN:HandleMessage(ply, message, chatClass)

end)


function PLUGIN:IsPriveleged(client)
    for k,v in ipairs(PLUGIN.allowedRanks) do
        local character = client:GetCharacter()
        if(Schema:IsCombineRank(character:GetName(), v)) then
            return true
        end
    end
    return false
end



function PLUGIN:NotifyStaff(message)
    for _, v in ipairs(player.GetAll()) do
        if(v:IsAdmin()) then
            v:Notify(message)
        end
    end
end




