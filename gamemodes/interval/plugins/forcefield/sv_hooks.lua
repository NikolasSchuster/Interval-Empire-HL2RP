function PLUGIN:OnPlayerCorpseCreated(client, ragdoll)
	if IsValid(ragdoll) and client:GetNetVar("dissolve") then
		ragdoll:Remove()
	end
end
local PLUGIN = PLUGIN
util.AddNetworkString('ixTerminalRequest')
util.AddNetworkString('ixTerminalStopRequest')
net.Receive("ixTerminalRequest", function(len, player)
    if !player:Alive() then return end

    local terminal
    for k, v in pairs(ents.FindInSphere(player:GetPos(), 80)) do
        if v:GetClass() == "ix_forcefield_terminal" then
            terminal = v
            break
        end
    end

    if !IsValid(terminal) then 
        return 
    end
    
    if CurTime() < (player.nextTerminalRequest or 0) then return end

    local waypoint = {
        pos = terminal:GetPos(),
        noDistance = true,
        text = "Подан сигнал тревоги !",
        color = Color(255, 0, 0),
        addedBy = player,
        time = CurTime() + 20
    }

    terminal:EmitSound("combine_tech/civic_station/station_menu_alarm.wav")
    terminal:SetSkin(1)
    terminal:SetNetVar("isAlerting", true )
    player.nextTerminalRequest = CurTime() + 1
end)

net.Receive("ixTerminalStopRequest", function(len, player)
    if !player:Alive() then return end

    local terminal
    for k, v in pairs(ents.FindInSphere(player:GetPos(), 80)) do
        if v:GetClass() == "ix_forcefield_terminal" then
            terminal = v
            break
        end
    end

    if !IsValid(terminal) then 
        return 
    end
    
    terminal:SetSkin(0)
    terminal:StopSound("combine_tech/civic_station/station_menu_alarm.wav")
    terminal:SetNetVar("isAlerting", false )
end)

util.AddNetworkString("ixTerminalSetAllFieldsMode")


net.Receive("ixTerminalSetAllFieldsMode", function(len, client)
    local terminal = net.ReadEntity()
    local modeIndex = net.ReadUInt(8)

    if not IsValid(terminal) or terminal:GetClass() ~= "ix_forcefield_terminal" then return end
    if modeIndex < 1 or modeIndex > #PLUGIN.modes then return end

    if terminal:GetNetVar("hacked", false) then
        client:Notify("Терминал взломан, управление невозможно.")
        return
    end

    if not (client:IsCombine() or client:Team() == FACTION_ADMIN) then
        client:Notify("Доступ только для сотрудников ГО.")
        return
    end

    local fields = terminal:get_forcefields()
    if #fields == 0 then
        client:Notify("Нет подключенных полей.")
        return
    end

    for _, field in ipairs(fields) do
        field:SetDTInt(0, modeIndex)

        if modeIndex == 3 then
            field.on = false
            field:SetSkin(1)
            if IsValid(field.dummy) then
                field.dummy:SetSkin(1)
            end
            field:EmitSound("shield/deactivate.wav")
            field:SetCollisionGroup(COLLISION_GROUP_WORLD)
        elseif modeIndex == 2 then
            field.on = true
            field:SetSkin(0)
            if IsValid(field.dummy) then
                field.dummy:SetSkin(0)
            end
            field:EmitSound("shield/activate.wav")
            field:SetCollisionGroup(COLLISION_GROUP_NONE)
        elseif modeIndex == 1 then
            field.on = true
            field:SetSkin(2)
            if IsValid(field.dummy) then
                field.dummy:SetSkin(2)
            end
            field:EmitSound("shield/activate.wav")
            field:SetCollisionGroup(COLLISION_GROUP_NONE)
        end
    end

    --terminal:EmitSound("buttons/combine_button5.wav", 140, 100 + (modeIndex - 1) * 15)
    client:Notify("Все поля переключены в режим: " .. PLUGIN.modes[modeIndex][2])
    PLUGIN:SaveData()
end)