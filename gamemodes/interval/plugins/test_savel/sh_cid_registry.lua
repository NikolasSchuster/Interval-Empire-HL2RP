-- Реестр всех CID карт (теперь с сохранением в файл)

ix.cid = ix.cid or {}
ix.cid.registry = ix.cid.registry or {}

-- Путь для сохранения реестра (только на сервере)
if SERVER then
    ix.cid.registryPath = "helix/interval/cid_registry.txt"

    -- Загрузка реестра из файла
    function ix.cid.LoadRegistry()
        local data = file.Read(ix.cid.registryPath, "DATA")
        if data and data ~= "" then
            local ok, tbl = pcall(util.JSONToTable, data)
            if ok and tbl then
                ix.cid.registry = tbl
            end
        end
    end

    -- Сохранение реестра в файл
    function ix.cid.SaveRegistry()
        file.CreateDir("helix/interval")
        file.Write(ix.cid.registryPath, util.TableToJSON(ix.cid.registry))
    end
end

-- Добавление или обновление записи в реестре
function ix.cid.UpdateRegistry(item)
    if item.uniqueID ~= "cid" then return end

    local cidData = {
        name = item:GetData("citizen_name", "Неизвестно"),
        cid = item:GetData("cid", "00000"),
        issue_date = item:GetData("issue_date", "Неизвестно"),
        arrival_time = item:GetData("arrival_time", "Неизвестно"),
        origin = item:GetData("origin", "Не указано"),
        purpose = item:GetData("purpose", "Не указана"),
        combat_experience = item:GetData("combat_experience", "Нет"),
        appearance = item:GetData("appearance", "Не указано"),
        officer = item:GetData("officer", "Неизвестно"),
        loyalty = item:GetData("loyalty", 0),
        violations = item:GetData("violations", 0),
        status = item:GetData("status", "Обычный"),
        wanted = item:GetData("wanted", false),
        records = item:GetData("records", {}),
        notes = item:GetData("notes", {}),
        deleted = item:GetData("deleted", false),
        character = item:GetData("character_name", "Карта в секторе"),
        steamid = item:GetData("steamid", "N/A")
    }

    ix.cid.registry[cidData.cid] = cidData

    if SERVER then
        ix.cid.SaveRegistry()
    end
end

function ix.cid.MarkDeleted(cid)
    if ix.cid.registry[cid] then
        ix.cid.registry[cid].deleted = true
        ix.cid.registry[cid].status = "ОШИБКА"
        if SERVER then
            ix.cid.SaveRegistry()
        end
    end
end

function ix.cid.RemoveFromRegistry(cid)
    ix.cid.registry[cid] = nil
    if SERVER then
        ix.cid.SaveRegistry()
    end
end

-- Получение всех граждан из реестра (с обновлением из онлайн-игроков и мира)
function ix.cid.GetAllCitizens()
    -- Обновляем реестр из инвентарей онлайн-игроков
    for _, ply in ipairs(player.GetAll()) do
        local char = ply:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" then
                        ix.cid.UpdateRegistry(item)
                    end
                end
            end
        end
    end

    -- Обновляем из энтитей мира (выброшенные карты)
    for _, ent in ipairs(ents.GetAll()) do
        if ent:GetClass() == "ix_item" then
            local item = ent:GetItemTable()
            if item and item.uniqueID == "cid" then
                ix.cid.UpdateRegistry(item)
            end
        end
    end

    -- Возвращаем все записи из реестра как массив
    local list = {}
    for _, data in pairs(ix.cid.registry) do
        table.insert(list, data)
    end

    -- Добавляем информацию об удалённых (если используется отдельный список)
    if SERVER and ix.cid.deletedCids then
        for _, data in ipairs(list) do
            local cidKey = tostring(data.cid)
            if ix.cid.deletedCids[cidKey] then
                data.deleted = true
                data.status = "ОШИБКА"
            end
        end
    end

    return list
end

-- Хуки для автоматического обновления реестра при изменении предметов
hook.Add("ixItemAdded", "CIDRegistryAdd", function(item, inv)
    if item.uniqueID == "cid" then
        ix.cid.UpdateRegistry(item)
    end
end)

hook.Add("ixItemRemoved", "CIDRegistryRemove", function(item, inv)
    if item.uniqueID == "cid" then
        local cid = item:GetData("cid")
        if cid then
            -- Не удаляем из реестра, а просто отмечаем как карта не у игрока? 
            -- Лучше оставить в реестре, но можно обновить поле character
            -- Для простоты оставляем, но можно добавить логику
        end
    end
end)

hook.Add("CharacterLoaded", "CIDRegistryUpdateChar", function(char)
    local ply = char:GetPlayer()
    if ply then
        local inv = char:GetInventory()
        if inv then
            for _, item in pairs(inv:GetItems()) do
                if item.uniqueID == "cid" then
                    ix.cid.UpdateRegistry(item)
                end
            end
        end
    end
end)

-- Загрузка реестра при старте сервера
if SERVER then
    hook.Add("Initialize", "CIDLoadRegistryOnStart", function()
        ix.cid.LoadRegistry()
    end)
end