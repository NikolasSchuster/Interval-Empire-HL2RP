local PLUGIN = PLUGIN

function PLUGIN:DatabaseConnected()
    local query = mysql:Create("ix_properties")
        query:Create("id", "INT(11) UNSIGNED NOT NULL AUTO_INCREMENT")
        query:Create("name", "VARCHAR(50) NOT NULL")
        query:Create("map", "VARCHAR(50) NOT NULL")
        query:Create("entities", "VARCHAR(255) NOT NULL")
        query:Create("lock_spawn", "INT(2) UNSIGNED NOT NULL DEFAULT '1'")
        query:Create("start_open", "INT(2) UNSIGNED NOT NULL DEFAULT '0'")
        query:Create("faction", "INT(11)")
        query:PrimaryKey("id")
    query:Execute()
end

PLUGIN.CachedDoors = {}
function PLUGIN:GetAllDoorData(fCallback)
    local select = mysql:Select("ix_properties")
        select:Select("id")
        select:Select("name")
        select:Select("entities")
        select:Select("lock_spawn")
        select:Select("start_open")
        select:Select("faction")
        select:Where("map", game.GetMap())
        select:Callback(function(results)
            PLUGIN.CachedDoors = results
            fCallback(results or {})
        end)
    select:Execute()
end

function PLUGIN:InitializeDoors(bInit)
    print("Инициализация дверей...")
    self:GetAllDoorData(function(data)
        for k, v in ipairs(data) do
            local bLock = tobool(v.lock_spawn)
            local bOpen = tobool(v.start_open)
            local faction = v.faction or nil

            local EntIds = util.JSONToTable(v.entities)
            if not EntIds or istable(EntIds) and #EntIds == 0 then print("L ", EntIds) goto next_ end

            for _, EntId in ipairs(EntIds) do
                local doorFound = false
                for _, door in pairs(ents.GetAll()) do
                    if IsValid(door) and door:IsDoor() then
                        if door:CreatedByMap() and door.MapCreationID and door:MapCreationID() == EntId then
                            doorFound = true
                        else
                            local doorPos = door:GetPos()
                            local savedPos = string.Split(EntId, ",")
                            if #savedPos == 3 then
                                local x, y, z = tonumber(savedPos[1]), tonumber(savedPos[2]), tonumber(savedPos[3])
                                if x and y and z then
                                    local distance = doorPos:Distance(Vector(x, y, z))
                                    if distance < 50 then
                                        doorFound = true
                                    end
                                end
                            end
                        end
                        
                        if doorFound then
                            if bInit then
                                if bOpen then
                                    door:Fire("unlock")
                                    door:Fire("open")
                                end
                                if bLock then
                                    door:Fire("lock")
                                end
                            end

                            door.KeyRequired = v.name

                            if faction and ix.faction.Get(faction) then
                                door.ixFactionID = ix.faction.Get(faction).uniqueID
                                door:SetNetVar("faction", faction)
                            end
                            break
                        end
                    end
                end
                ::skip::
            end
            ::next_::
        end
    end)
end

hook.Add("InitPostEntity", "InitializeDoorsHelix", function()
    print("[HELIX DOORS] Загрузка...")
    timer.Simple(10, function()
        PLUGIN:InitializeDoors(true)
        print("[HELIX DOORS] Двери инициализированы!")
    end)
end)

function PLUGIN:WriteProperty(name, lock_spawn, start_open, entities)
    net.WriteString(name or "Unknown")
    net.WriteBool(tobool(lock_spawn))
    net.WriteBool(tobool(start_open))
    
    local len = #entities
    net.WriteUInt(len, 8)
    for i = 1, len do
        net.WriteEntity(entities[i])
    end
end

util.AddNetworkString("ixKeysDataRequest")
function PLUGIN:WriteProperties(pPlayer)
    self:GetAllDoorData(function(data)
        print("Подготовка к записи следующих данных...")
        PrintTable(data or {"нет данных, что за фигня?"})
        net.Start("ixKeysDataRequest")
        net.WriteUInt(#data, 12)
        for k,v in ipairs(data) do
            local bLock = tobool(v.lock_spawn)
            local bOpen = tobool(v.start_open)
            local EntIds = util.JSONToTable(v.entities)
            if not EntIds or istable(EntIds) and #EntIds == 0 then print("L ", EntIds) goto next_ end
            local tEntities = {}
            
            for k, v in ipairs(EntIds) do

                local Entity
                for k2, v2 in pairs(ents.GetAll()) do
                    if IsValid(v2) and v2:CreatedByMap() and v2.MapCreationID and v2:MapCreationID() == v then
                        Entity = v2
                    end
                end

                table.insert(tEntities, Entity)
                ::skip::
            end
            self:WriteProperty(v.name or "Invalid Name", bLock, bOpen, tEntities)
            ::next_::
        end
        net.Send(pPlayer)
    end)
end

function PLUGIN:RequestProperties(pPlayer)
    if not CAMI.PlayerHasAccess(pPlayer, "Helix - Door Configurator", nil) then
        return
    end
    self:WriteProperties(pPlayer)
end

function PLUGIN:DeleteProperty(sName, sMap)
    local select = mysql:Select("ix_properties")
        select:Select("id")
        select:Where("name", sName)
        select:Where("map", sMap)
        select:Limit(1)
        select:Callback(function(data)
            if istable(data) and #data > 0 then
                local id = data[1].id
                local delete = mysql:Delete("ix_properties")
                    delete:Where("id", id)
                    delete:Where("map", sMap)
                    delete:Where("name", sName)
                delete:Execute()
                print("Удален объект [id]["..sName.."]")
            end
        end)
    select:Execute()
end

function PLUGIN:CreateProperty(sName, tEntities, bOpen, bLock, faction)
    if not sName then
        return
    end

    bSpawn = tostring(bSpawn)
    bLock = tostring(bLock)
    bOpen = tostring(bOpen)
    faction = tonumber(faction)

    bSpawn = bSpawn == nil and 0 or bSpawn == 'true' and 1 or 0
    bLock = bLock == nil and 1 or bLock == 'true' and 1 or 0
    bOpen = bOpen == nil and 0 or bOpen == 'true' and 1 or 0

    local tData = {}
    for k, v in ipairs(tEntities) do
        if IsValid(v) then
            local curName

            if v.MapCreationID and v:MapCreationID() then
                curName = v:MapCreationID()
            else
                local pos = v:GetPos()
                curName = pos.x .. "," .. pos.y .. "," .. pos.z
            end

            if curName then
                table.insert(tData, curName)
            end
        end
    end

    if table.IsEmpty(tData) then return end

    local sData = util.TableToJSON(tData)
    local select = mysql:Select("ix_properties")
        select:Where("name", sName)
        select:Where("map", game.GetMap())
        select:Callback(function(results)
            if not results or #results == 0 then
                local insert = mysql:Insert("ix_properties")
                    insert:Insert("name", sName)
                    insert:Insert("map", game.GetMap())
                    insert:Insert("entities", sData)
                    insert:Insert("lock_spawn", bLock)
                    insert:Insert("start_open", bOpen)
                    insert:Insert("faction", faction)
                insert:Execute()
            end
        end)
    select:Execute()
end

function PLUGIN:ReadProperty()
    local tData = {
        name = net.ReadString(),
        lock = net.ReadBool(),
        open = net.ReadBool(),
        faction = net.ReadInt(8),
        entities = {}
    }

    local iEntities = net.ReadUInt(8)
    for i = 1, iEntities do
        tData.entities[i] = net.ReadEntity()
    end
    return tData
end

util.AddNetworkString("ixKeysCreateProperty")
net.Receive("ixKeysCreateProperty", function(_, pPlayer)
    if not CAMI.PlayerHasAccess(pPlayer, "Helix - Door Configurator", nil) then
		ix.util.DebugLog(Format("Exploit ixKeysCreateProperty: %s (%s)", pPlayer:Name(), pPlayer:SteamID()))
        return
    end

    local p = PLUGIN:ReadProperty()
    print("Объект: ", p)
    PrintTable(p or {"жирный L"})
    if p.name == nil or p.lock == nil or p.open == nil or p.entities == nil then
        print("отсутствуют данные :(")
        return
    end

    PLUGIN:CreateProperty(p.name, p.entities, p.open, p.lock, p.faction)

    net.Start("ixKeysCreateProperty")
    net.WriteBool(true)
    net.Send(pPlayer)

    timer.Simple(1.5, function()
        PLUGIN:InitializeDoors(false)
    end)
end)

function PLUGIN:PlayerDeleteProperty(pPlayer, sName)
    if not CAMI.PlayerHasAccess(pPlayer, "Helix - Door Configurator", nil) then
		ix.util.DebugLog(Format("Exploit PlayerDeleteProperty: %s (%s)", pPlayer:Name(), pPlayer:SteamID()))
        return
    end

    self:DeleteProperty(sName, game.GetMap())
end

net.Receive("ixKeysDataRequest", function(_, pPlayer)
    PLUGIN:RequestProperties(pPlayer)
end)

util.AddNetworkString("ixKeysDeleteProperty")
net.Receive("ixKeysDeleteProperty", function(_, pPlayer)
    if not CAMI.PlayerHasAccess(pPlayer, "Helix - Door Configurator", nil) then
		ix.util.DebugLog(Format("Exploit ixKeysDeleteProperty: %s (%s)", pPlayer:Name(), pPlayer:SteamID()))
        return
    end

    local sName = net.ReadString()
    if not sName then return end
    PLUGIN:PlayerDeleteProperty(pPlayer, sName)
end)

function PLUGIN:FindDoorByIdentifier(identifier)
    for _, door in pairs(ents.GetAll()) do
        if IsValid(door) and door:IsDoor() and door:CreatedByMap() and door.MapCreationID and door.MapCreationID() == identifier then
            return door
        end
    end
    
    local savedPos = string.Split(identifier, ",")
    if #savedPos == 3 then
        local x, y, z = tonumber(savedPos[1]), tonumber(savedPos[2]), tonumber(savedPos[3])
        if x and y and z then
            for _, door in pairs(ents.GetAll()) do
                if IsValid(door) and door:IsDoor() then
                    local distance = door:GetPos():Distance(Vector(x, y, z))
                    if distance < 50 then -- Погрешность 50 единиц
                        return door
                    end
                end
            end
        end
    end
    
    return nil
end