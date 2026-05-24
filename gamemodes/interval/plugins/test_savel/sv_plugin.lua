--[[-------------------------------------------------------------------------
    СЕРВЕРНАЯ ЧАСТЬ ПЛАГИНА
---------------------------------------------------------------------------]]

local CID_DELETED_PATH = "helix/interval/cid_deleted.txt"

local function LoadDeletedCids()
    ix.cid.deletedCids = ix.cid.deletedCids or {}
    local raw = file.Read(CID_DELETED_PATH, "DATA")
    if raw and raw ~= "" then
        local ok, tbl = pcall(util.JSONToTable, raw)
        if ok and tbl and type(tbl) == "table" then
            ix.cid.deletedCids = tbl
        end
    end
end

local function SaveDeletedCids()
    if not ix.cid.deletedCids then return end
    file.CreateDir("helix/interval")
    file.Write(CID_DELETED_PATH, util.TableToJSON(ix.cid.deletedCids))
end

local function MarkCidDeletedPersistent(cid)
    if not cid then return end
    ix.cid.deletedCids = ix.cid.deletedCids or {}
    ix.cid.deletedCids[tostring(cid)] = true
    SaveDeletedCids()
end

hook.Add("Initialize", "CIDLoadDeletedCids", function()
    if not SERVER then return end
    LoadDeletedCids()
end)

-- Получение списка зарегистрированных граждан (для терминала ГО)
netstream.Hook("GetRegisteredCitizens", function(ply)
    if not ply:IsCombine() then return end

    local allCIDs = ix.cid.GetAllCitizens()
    netstream.Start(ply, "ReceiveCitizens", allCIDs)
end)

-- Создание новой CID карты (офицером)
netstream.Hook("SubmitNewCID", function(ply, data)
    if not ply:IsCombine() then return end

    local char = ply:GetCharacter()
    if not char then return end

    local inv = char:GetInventory()
    local Timestamp = os.time()
    local TimeString = os.date("%H:%M:%S - %d/%m/%Y", Timestamp)

    local cidNumber = math.random(
        tonumber(string.rep("1", ix.config.Get("cidNumberLength", 8))),
        tonumber(string.rep("9", ix.config.Get("cidNumberLength", 8)))
    )

    local statusList = {
        "Отброс Общества",
        "Переведенный Гражданин",
        "Гражданин Сектора",
        "Добропорядочный гражданин",
        "Уважаемый Гражданин",
        "Почитаемый Гражданин",
        "Высокопоставленный Гражданин",
        "Истинный Гражданин"
    }
    local chosenStatus = data[6]
    if not chosenStatus or chosenStatus == "" then
        chosenStatus = "Переведенный Гражданин"
    end
    local validStatus = false
    for _, s in ipairs(statusList) do
        if s == chosenStatus then
            validStatus = true
            break
        end
    end
    if not validStatus then
        chosenStatus = "Переведенный Гражданин"
    end

    local itemData = {
        ["citizen_name"] = data[1] or "Неизвестно",
        ["cid"] = cidNumber,
        ["issue_date"] = TimeString,
        ["arrival_time"] = TimeString,
        ["origin"] = data[2] or "Не указано",
        ["purpose"] = data[3] or "Не указана",
        ["combat_experience"] = data[4] or "Нет",
        ["appearance"] = data[5] or "Не указано",
        ["officer"] = ply:Name(),
        ["records"] = {},
        ["notes"] = {},
        ["loyalty"] = 0,
        ["violations"] = 0,
        ["status"] = chosenStatus,
        ["wanted"] = false,
        ["character_name"] = char:GetName(),
        ["steamid"] = ply:SteamID()
    }

    inv:Add("cid", 1, itemData)
    ply:EmitSound("buttons/button14.wav", 100, 25)
    ply:ForceSequence("harassfront1")

    ix.log.Add(ply, "cidCreated", cidNumber, data[1])
    ply:Notify("CID карта успешно создана для " .. data[1])
end)

-- Добавление записи в дело гражданина
netstream.Hook("AddCitizenRecord", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local record = data.record

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        local records = item:GetData("records", {})
                        local loyalty = item:GetData("loyalty", 0)
                        local violations = item:GetData("violations", 0)

                        table.insert(records, record)
                        item:SetData("records", records)

                        if record.type == "ЛОЯЛЬНОСТЬ" or record.type == "НАГРАДА" then
                            item:SetData("loyalty", loyalty + (record.loyalty or 0))
                        elseif record.type == "НАРУШЕНИЕ" then
                            item:SetData("violations", violations + (record.violation or 0))
                        end

                        ix.cid.UpdateRegistry(item)

                        ply:Notify("Запись добавлена")
                        ix.log.Add(ply, "recordAdded", citizen.name, record.type)

                        if v ~= ply and v:IsPlayer() then
                            v:Notify("Офицер " .. ply:Name() .. " добавил запись в ваше дело: " .. record.type)
                        end
                        return
                    end
                end
            end
        end
    end
end)

-- Удаление записи из дела
netstream.Hook("DeleteCitizenRecord", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local recordIndex = data.recordIndex

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        local records = item:GetData("records", {})
                        local record = records[recordIndex]

                        if record then
                            if record.type == "ЛОЯЛЬНОСТЬ" or record.type == "НАГРАДА" then
                                local loyalty = item:GetData("loyalty", 0)
                                item:SetData("loyalty", math.max(0, loyalty - (record.loyalty or 0)))
                            elseif record.type == "НАРУШЕНИЕ" then
                                local violations = item:GetData("violations", 0)
                                item:SetData("violations", math.max(0, violations - (record.violation or 0)))
                            end

                            table.remove(records, recordIndex)
                            item:SetData("records", records)

                            ix.cid.UpdateRegistry(item)
                        end

                        ply:Notify("Запись удалена")
                        ix.log.Add(ply, "recordDeleted", citizen.name)

                        if v ~= ply and v:IsPlayer() then
                            v:Notify("Офицер " .. ply:Name() .. " удалил запись из вашего дела")
                        end
                        return
                    end
                end
            end
        end
    end
end)

-- Добавление заметки
netstream.Hook("AddCitizenNote", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local note = data.note

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        local notes = item:GetData("notes", {})
                        table.insert(notes, note)
                        item:SetData("notes", notes)
                        ix.cid.UpdateRegistry(item)

                        ply:Notify("Заметка добавлена")
                        ix.log.Add(ply, "noteAdded", citizen.name)

                        if v ~= ply and v:IsPlayer() then
                            v:Notify("Офицер " .. ply:Name() .. " добавил заметку в ваше дело")
                        end
                        return
                    end
                end
            end
        end
    end
end)

-- Удаление заметки
netstream.Hook("DeleteCitizenNote", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local noteIndex = data.noteIndex

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        local notes = item:GetData("notes", {})
                        table.remove(notes, noteIndex)
                        item:SetData("notes", notes)
                        ix.cid.UpdateRegistry(item)

                        ply:Notify("Заметка удалена")
                        ix.log.Add(ply, "noteDeleted", citizen.name)

                        if v ~= ply and v:IsPlayer() then
                            v:Notify("Офицер " .. ply:Name() .. " удалил заметку из вашего дела")
                        end
                        return
                    end
                end
            end
        end
    end
end)

-- Пометка гражданина как ошибочного (удаление)
netstream.Hook("DeleteCitizen", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local found = false

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        item:SetData("deleted", true)
                        item:SetData("status", "ОШИБКА")
                        ix.cid.UpdateRegistry(item)
                        MarkCidDeletedPersistent(citizen.cid)
                        found = true
                        ply:Notify("Гражданин " .. citizen.name .. " помечен как ошибочный")
                        ix.log.Add(ply, "citizenDeleted", citizen.name, citizen.cid)
                        break
                    end
                end
            end
        end
    end

    if not found then
        for _, ent in pairs(ents.GetAll()) do
            if ent:GetClass() == "ix_item" then
                local item = ent:GetItemTable()
                if item and item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                    item:SetData("deleted", true)
                    item:SetData("status", "ОШИБКА")
                    ix.cid.UpdateRegistry(item)
                    MarkCidDeletedPersistent(citizen.cid)
                    found = true
                    ply:Notify("Гражданин " .. citizen.name .. " помечен как ошибочный (карта в мире)")
                    ix.log.Add(ply, "citizenDeleted", citizen.name, citizen.cid)
                    break
                end
            end
        end
    end

    if not found then
        ix.cid.MarkDeleted(citizen.cid)
        MarkCidDeletedPersistent(citizen.cid)
        ply:Notify("Гражданин " .. citizen.name .. " помечен как ошибочный (карта отсутствует)")
        ix.log.Add(ply, "citizenDeleted", citizen.name, citizen.cid)
    end
end)

-- Редактирование данных гражданина
local EDIT_STATUS_LIST = {
    "Отброс Общества",
    "Переведенный Гражданин",
    "Гражданин Сектора",
    "Добропорядочный гражданин",
    "Уважаемый Гражданин",
    "Почитаемый Гражданин",
    "Высокопоставленный Гражданин",
    "Истинный Гражданин"
}

netstream.Hook("EditCitizenData", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local newName = data.name
    local newOrigin = data.origin
    local newPurpose = data.purpose
    local newStatus = data.status
    local newCombat = data.combat
    local newAppearance = data.appearance

    if newStatus then
        local valid = false
        for _, s in ipairs(EDIT_STATUS_LIST) do
            if s == newStatus then
                valid = true
                break
            end
        end
        if not valid then
            newStatus = nil
        end
    end

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        item:SetData("citizen_name", newName)
                        item:SetData("origin", newOrigin)
                        item:SetData("purpose", newPurpose)
                        if newStatus then
                            item:SetData("status", newStatus)
                        end
                        item:SetData("combat_experience", newCombat)
                        item:SetData("appearance", newAppearance)
                        ix.cid.UpdateRegistry(item)
                        ply:Notify("Данные гражданина обновлены")
                        ix.log.Add(ply, "recordAdded", citizen.name, "EDIT")
                        return
                    end
                end
            end
        end
    end

    ply:Notify("Карта не найдена")
end)

-- Изменение статуса розыска
netstream.Hook("SetCitizenWanted", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local wanted = data.wanted

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        item:SetData("wanted", wanted)
                        ix.cid.UpdateRegistry(item)

                        local statusText = wanted and "В РОЗЫСКЕ" or "Не в розыске"
                        ply:Notify("Статус розыска изменён на: " .. statusText)
                        ix.log.Add(ply, "citizenStatusChanged", citizen.name, statusText)

                        if v ~= ply and v:IsPlayer() then
                            v:Notify("Офицер " .. ply:Name() .. " изменил ваш статус розыска на: " .. statusText)
                        end
                        return
                    end
                end
            end
        end
    end
end)

-- Ручное изменение статуса гражданина
netstream.Hook("SetCitizenStatus", function(ply, data)
    if not ply:IsCombine() then return end

    local citizen = data.citizen
    local newStatus = data.status

    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" and item:GetData("cid") == citizen.cid then
                        item:SetData("status", newStatus)
                        ix.cid.UpdateRegistry(item)
                        ply:Notify("Статус гражданина изменён на: " .. newStatus)
                        ix.log.Add(ply, "citizenStatusChanged", citizen.name, newStatus)

                        if v ~= ply and v:IsPlayer() then
                            v:Notify("Офицер " .. ply:Name() .. " изменил ваш статус на: " .. newStatus)
                        end
                        return
                    end
                end
            end
        end
    end
end)

-- Киоск лояльности (выдача предметов)
netstream.Hook("ixLoyaltyMachine", function(ply, data)
    local results = data[1]
    local id = data[2]
    local cooldown = data[3]
    local ent = data[4]
    local item = ix.item.instances[data[5]]

    if not item then
        ply:Notify("Вы не выбрали CID карту!")
        return
    end

    if item:GetData("cooldown_"..id, 0) > os.time() then
        ent:DisplayError(4, 2)
        return
    end

    for k, v in pairs(results) do
        if k == "tokens" then
            ply:GetCharacter():GiveMoney(v)
            ply:Notify("Вы получили " .. v .. " токенов из киоска.")
        else
            ent:StartDispense(k, 2)
        end
        ix.log.AddRaw(ply:Name() .. " получил " .. k .. " из киоска лояльности.")
    end

    if cooldown then
        item:SetData("cooldown_" .. id, os.time() + cooldown)
    end
end)

-- Обновление чекбоксов (не используется активно)
netstream.Hook("updatecheckboxes", function(ply, data)
    local item = ix.item.instances[data[1]]
    local cb1 = data[2]
    local cb2 = data[3]
    local cb3 = data[4]

    local tbl = item:GetData("checkboxes", {})
    tbl["wanted"] = cb1
    tbl["survey"] = cb2
    if cb3 then
        item:SetData("elevated", true)
    else
        item:SetData("elevated", false)
    end
    item:SetData("checkboxes", tbl)
end)

-- Закрытие меню терминала ГО
netstream.Hook("CloseTerminalMenu", function(ply)
    for _, ent in pairs(ents.FindByClass("ix_cidterminal")) do
        if ent.inUseBy == ply then
            ent:CloseMenu(ply)
            break
        end
    end
    for _, ent in pairs(ents.FindByClass("ix_citizenterminal")) do
        if ent.inUseBy == ply then
            ent:CloseMenu(ply)
            break
        end
    end
end)

-- Хук для инициализации полей CID при загрузке персонажа
hook.Add("CharacterLoaded", "CIDUpdateStatusOnLoad", function(char)
    local ply = char:GetPlayer()
    if not ply then return end

    local inv = char:GetInventory()
    if not inv then return end

    for _, item in pairs(inv:GetItems()) do
        if item.uniqueID == "cid" then
            if item:GetData("wanted", nil) == nil then
                item:SetData("wanted", false)
            end
            if item:GetData("status", nil) == nil then
                if not item:IsCombine() and not item:IsCWU() then
                    item:SetData("status", "Переведенный гражданин")
                end
            end
            ix.cid.UpdateRegistry(item)
        end
    end
end)

-- ГРАЖДАНСКИЙ ТЕРМИНАЛ: обработчик запроса данных по CID
netstream.Hook("RequestCitizenData", function(ply, itemID)
    if not IsValid(ply) then return end

    local item = ix.item.instances[itemID]
    if not item or item.uniqueID ~= "cid" then
        netstream.Start(ply, "CitizenDataResponse", {error = "CID карта не найдена."})
        return
    end

    -- Проверяем, что карта принадлежит игроку (находится в его инвентаре)
    local char = ply:GetCharacter()
    if not char then
        netstream.Start(ply, "CitizenDataResponse", {error = "Персонаж не загружен."})
        return
    end

    local inv = char:GetInventory()
    local found = false
    for _, v in pairs(inv:GetItems()) do
        if v.id == itemID then
            found = true
            break
        end
    end

    if not found then
        netstream.Start(ply, "CitizenDataResponse", {error = "У вас нет этой CID карты."})
        return
    end

    -- Проверка на удалённую карту
    if item:GetData("deleted", false) then
        netstream.Start(ply, "CitizenDataResponse", {error = "Эта CID карта помечена как недействительная."})
        return
    end

    -- Собираем данные для отображения
    local data = {
        citizen_name = item:GetData("citizen_name", "Неизвестно"),
        issue_date = item:GetData("issue_date", "Неизвестно"),
        officer = item:GetData("officer", "Неизвестно"),
        loyalty = item:GetData("loyalty", 0),
        violations = item:GetData("violations", 0),
        cid = item:GetData("cid", "00000"),
        status = item:GetData("status", "Переведенный гражданин"),
        wanted = item:GetData("wanted", false),
    }

    netstream.Start(ply, "CitizenDataResponse", {success = data})
end)