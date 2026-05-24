--[[-------------------------------------------------------------------------
    Identity System - SHARED
---------------------------------------------------------------------------]]
PLUGIN.name = "Identity System"
PLUGIN.author = "Savel"
PLUGIN.description = "A comprehensive identity system to allow for deeper espionage roleplay."

ix.config.Add("cidRegistrationEnabled", true, "Whether CID registration is enabled", nil, {
    category = "Identity System"
})

ix.config.Add("cidAutoNumber", true, "Automatically generate CID numbers", nil, {
    category = "Identity System"
})

ix.config.Add("cidNumberLength", 8, "Length of CID numbers", nil, {
    data = {min = 5, max = 12},
    category = "Identity System"
})

-- Функция для определения статуса по очкам лояльности и нарушений (используется только для цвета, не для текста)
function PLUGIN:GetCitizenStatus(loyalty, violations)
    violations = violations or 0
    loyalty = loyalty or 0

    if violations >= 100 then
        return "Анти-гражданин", Color(180, 0, 0)      -- тёмно-красный
    elseif violations >= 50 then
        return "Отброс общества", Color(0, 0, 0)       -- чёрный
    else
        if loyalty >= 1000 then
            return "Истинный гражданин", Color(255, 255, 255)  -- белый
        elseif loyalty >= 700 then
            return "Высокопоставленный гражданин", Color(255, 215, 0) -- золотой
        elseif loyalty >= 500 then
            return "Почитаемый гражданин", Color(255, 0, 0)    -- красный
        elseif loyalty >= 300 then
            return "Уважаемый гражданин", Color(0, 0, 255)    -- синий
        elseif loyalty >= 150 then
            return "Добропорядочный гражданин", Color(128, 0, 128) -- фиолетовый
        elseif loyalty >= 50 then
            return "Гражданин Сектора", Color(0, 255, 0)       -- зелёный
        else
            return "Переведенный гражданин", Color(165, 42, 42) -- коричневый
        end
    end
end

-- Подключение файлов плагина
ix.util.Include("cl_panels.lua")
ix.util.Include("cl_citizen_terminal.lua")   -- НОВЫЙ файл для гражданского терминала
ix.util.Include("sv_plugin.lua")
ix.util.Include("sh_cid_registry.lua")

if SERVER then
    ix.log.AddType("cidCreated", function(client, ...)
        local arg = {...}
        return string.format("%s created CID #%s for %s", client:Name(), arg[1] or "UNKNOWN", arg[2] or "UNKNOWN")
    end)

    ix.log.AddType("cidViewed", function(client, ...)
        local arg = {...}
        return string.format("%s viewed registered citizens", client:Name())
    end)
    
    ix.log.AddType("recordAdded", function(client, ...)
        local arg = {...}
        return string.format("%s added %s record for %s", client:Name(), arg[2] or "UNKNOWN", arg[1] or "UNKNOWN")
    end)
    
    ix.log.AddType("recordDeleted", function(client, ...)
        local arg = {...}
        return string.format("%s deleted record for %s", client:Name(), arg[1] or "UNKNOWN")
    end)
    
    ix.log.AddType("noteAdded", function(client, ...)
        local arg = {...}
        return string.format("%s added note for %s", client:Name(), arg[1] or "UNKNOWN")
    end)
    
    ix.log.AddType("noteDeleted", function(client, ...)
        local arg = {...}
        return string.format("%s deleted note for %s", client:Name(), arg[1] or "UNKNOWN")
    end)
    
    ix.log.AddType("citizenDeleted", function(client, ...)
        local arg = {...}
        return string.format("%s deleted citizen %s (#%s)", client:Name(), arg[1] or "UNKNOWN", arg[2] or "UNKNOWN")
    end)

    ix.log.AddType("citizenStatusChanged", function(client, ...)
        local arg = {...}
        return string.format("%s изменил статус гражданина %s на %s", client:Name(), arg[1] or "UNKNOWN", arg[2] or "UNKNOWN")
    end)
end

-- Команда для просмотра зарегистрированных граждан (только Combine)
ix.command.Add("ViewRegistered", {
    description = "Просмотр всех зарегистрированных граждан в городе",
    adminOnly = true,
    OnRun = function(self, client)
        if not client:IsCombine() then
            return "У вас нет доступа к этой команде."
        end
        
        netstream.Start(client, "OpenRegisteredMenu")
        ix.log.Add(client, "cidViewed")
    end
})

-- Команда для просмотра данных по CID
ix.command.Add("ViewData", {
    arguments = ix.type.number,
    description = "View the data of a CID.",
    OnRun = function(self, client, cid)
        for k, v in pairs(ix.item.instances) do
            if v.uniqueID == "cid" and v:GetData("cid", 000000) == cid then
                netstream.Start(client, "OpenRecordMenu", {v.id})
                return
            end
        end
        
        client:Notify("CID не найден.")
    end
})

-- Команда разморозки (если застрял в терминале)
ix.command.Add("Unfreeze", {
    description = "Разморозить себя (если застрял в терминале)",
    OnRun = function(self, client)
        if client:IsFrozen() then
            client:Freeze(false)
            client:SetMoveType(MOVETYPE_WALK)
            client:SetAllowWeaponsInVehicle(true)
            client:Notify("Вы разморожены")
            
            for _, ent in pairs(ents.FindByClass("ix_cidterminal")) do
                if ent.inUseBy == client then
                    ent:ResetUse()
                end
            end
        else
            client:Notify("Вы не заморожены")
        end
    end
})

-- Команда для вывода списка всех CID в реестре (админ)
ix.command.Add("CIDList", {
    description = "Показать всех граждан в реестре (включая offline)",
    adminOnly = true,
    OnRun = function(self, client)
        local list = ix.cid.GetAllCitizens()
        client:Notify("Всего записей в реестре: " .. #list)
        for _, data in ipairs(list) do
            client:Notify(data.name .. " #" .. data.cid .. " - " .. data.status)
        end
    end
})

-- Команда для спавна гражданского терминала (админ)
ix.command.Add("SpawnCitizenTerminal", {
    description = "Создать гражданский терминал CID",
    adminOnly = true,
    OnRun = function(self, client)
        local trace = client:GetEyeTrace()
        local pos = trace.HitPos + trace.HitNormal * 10
        local ent = ents.Create("ix_citizenterminal")
        ent:SetPos(pos)
        ent:Spawn()
        client:Notify("Гражданский терминал создан.")
    end
})

-- Глобальная функция для получения всех CID (используется реестром)
function PLUGIN:GetAllCIDs()
    local cids = {}
    
    for _, v in pairs(player.GetAll()) do
        local char = v:GetCharacter()
        if char then
            local inv = char:GetInventory()
            if inv then
                for _, item in pairs(inv:GetItems()) do
                    if item.uniqueID == "cid" then
                        table.insert(cids, {
                            name = item:GetData("citizen_name", "Неизвестно"),
                            cid = item:GetData("cid", "00000"),
                            issue_date = item:GetData("issue_date", "Неизвестно"),
                            arrival_time = item:GetData("arrival_time", "Неизвестно"),
                            origin = item:GetData("origin", "Не указано"),
                            purpose = item:GetData("purpose", "Не указана"),
                            combat_experience = item:GetData("combat_experience", "Нет"),
                            appearance = item:GetData("appearance", "Не указано"),
                            officer = item:GetData("officer", "Неизвестно"),
                            character = char:GetName(),
                            steamid = v:SteamID(),
                            loyalty = item:GetData("loyalty", 0),
                            violations = item:GetData("violations", 0),
                            status = item:GetData("status", "Обычный"),
                            wanted = item:GetData("wanted", false),
                            records = item:GetData("records", {}),
                            notes = item:GetData("notes", {})
                        })
                    end
                end
            end
        end
    end
    
    return cids
end

-- Система лояльности (киоск)
STORED_LOYALTY = {}

function PLUGIN:AddLoyaltyItem(name, model, desc, results, id, cooldown, data)
    if type(name) ~= "table" then
        local LOYALTY = {}
        LOYALTY["id"] = id
        LOYALTY["name"] = name
        LOYALTY["model"] = model
        LOYALTY["desc"] = desc
        LOYALTY["results"] = results
        LOYALTY["cooldown"] = cooldown
        LOYALTY["data"] = data or {}
        STORED_LOYALTY[id] = LOYALTY
    else
        local LOYALTY = {}
        LOYALTY["id"] = id
        LOYALTY["name"] = name
        LOYALTY["model"] = model
        LOYALTY["desc"] = desc
        LOYALTY["results"] = results
        LOYALTY["cooldown"] = cooldown
        LOYALTY["data"] = data or {}
        STORED_LOYALTY[id] = LOYALTY
    end
end

local BUILD_LOYALTY = {
    ["metropolice_wages"] = {
        ["name"] = "Metropolice Wages",
        ["model"] = "models/props_lab/box01b.mdl",
        ["desc"] = "Better-than standard wages, the metropolice wages.",
        ["results"] = {["tokens"] = 125},
        ["cooldown"] = 600,
        ["data"] = {
            ["disables"] = {"tokens"},
            ["factions"] = {FACTION_MPF}
        }
    },
    ["metropolice_ration"] = {
        ["name"] = "Metropolice Supplement Unit",
        ["model"] = "models/weapons/w_packatm.mdl",
        ["desc"] = "A standard pack of metropolice rations.",
        ["results"] = {["metropolice_ration"] = 1},
        ["cooldown"] = 1200,
        ["data"] = {
            ["disables"] = {"minimaltier"},
            ["factions"] = {FACTION_MPF}
        }
    }
}

for k,v in pairs(BUILD_LOYALTY) do
    PLUGIN:AddLoyaltyItem(v.name, v.model, v.desc, v.results, k, v.cooldown, v.data)
end

PLUGIN:AddLoyaltyItem("Okoa Clothing Suite", "models/weapons/w_packate.mdl", "Originally designed and distributed as a memorial wear for the passing of Marcus Okoa, the well-liked administrator of City 11, the Okoa Memorial Clothing is still loved today, as it is a comfortable linen product.", {
    ["Okoa_Clothing_Suite"] = 1
}, "okoaclothes", 12000)

PLUGIN:AddLoyaltyItem("Green Clothing Suite", "models/weapons/w_packate.mdl", "A summer variant of the legacy garb, in Summer 2017, these were distributed as the standard wear, they are still available as an optional choice.", {
    ["Green_Clothing_Suite"] = 1
}, "greenclothes", 12000)

PLUGIN:AddLoyaltyItem("Legacy Clothing Suite", "models/weapons/w_packate.mdl", "Designed by Marvin Specht, the legacy style is still popular among those who enjoy a darker blue.", {
    ["Legacy_Clothing_Suite"] = 1
}, "legacyclothes", 12000)

PLUGIN:AddLoyaltyItem("Minimal Tier Ration Unit", "models/pg_plops/pg_food/pg_tortellinan.mdl", "The Minimal Tier Ration Unit is a package designed to subsidize Citizens until the next standard cycle.", {
    ["minimal_tier_ration_unit"] = 1
}, "minimaltier", 1200)

PLUGIN:AddLoyaltyItem("Standard Clothing Suite", "models/weapons/w_packate.mdl", "Originally designed by Hatel Johnson, the new standardized clothing has been in use for around a year.", {
    ["Standard_Clothing_Suite"] = 1
}, "standardclothes", 12000)

PLUGIN:AddLoyaltyItem("Standard Wages", "models/props_lab/box01b.mdl", "A small box of standard wages, containing 150 tokens.", {
    ["tokens"] = 50
}, "tokens", 1200)

-- Хуки для очистки терминалов при дисконнекте и спавне
hook.Add("PlayerDisconnected", "CIDResetOnDisconnect", function(ply)
    for _, ent in pairs(ents.FindByClass("ix_cidterminal")) do
        if ent.inUseBy == ply then
            ent:ResetUse()
        end
    end
    for _, ent in pairs(ents.FindByClass("ix_citizenterminal")) do
        if ent.inUseBy == ply then
            ent:CloseMenu(ply)
        end
    end
end)

hook.Add("PlayerSpawn", "CIDResetOnSpawn", function(ply)
    timer.Simple(1, function()
        for _, ent in pairs(ents.FindByClass("ix_cidterminal")) do
            if ent.inUseBy == ply then
                ent:ResetUse()
            end
        end
        for _, ent in pairs(ents.FindByClass("ix_citizenterminal")) do
            if ent.inUseBy == ply then
                ent:CloseMenu(ply)
            end
        end
    end)
end)

-- Хук обновления имени на CID карте (единственный)
hook.Add("CharacterVarChanged", "ixCPIDUpdate", function(char, key, oldValue, value)
    if key == "name" then
        local inv = char:GetInventory():GetItems()
        for k, v in pairs(inv) do
            if v.uniqueID == "cid" then
                if v:GetAssociatedCharacter() and v:GetAssociatedCharacter() == char:GetID() then
                    v:SetData("citizen_name", value)
                    char:GetPlayer():Notify("Ваше имя было обновлено на CID карте.")
                end
            end
        end
    end
end)

-- Клиентские обработчики для существующих окон (из оригинального cl_panels.lua)
if CLIENT then
    netstream.Hook("OpenRecordMenu", function(data)
        vgui.Create("ixRecordPanel")
        if ix.gui.cidview then
            ix.gui.cidview:SetItem(ix.item.instances[data[1]])
        end
    end)

    netstream.Hook("OpenCIDMenu", function(data)
        vgui.Create("ixCIDCreator")
    end)

    netstream.Hook("OpenRegisteredMenu", function()
        vgui.Create("ixRegisteredCitizens")
    end)

    netstream.Hook("OpenVizorMenu", function()
        if ix.gui.cidcreator and IsValid(ix.gui.cidcreator) then
            ix.gui.cidcreator:Remove()
        end
        if ix.gui.registered and IsValid(ix.gui.registered) then
            ix.gui.registered:Remove()
        end
        
        if ix.vizorWindows then
            for k, v in pairs(ix.vizorWindows) do
                if IsValid(v) then
                    v:Remove()
                end
            end
        end
        
        vgui.Create("ixVizorLoading")
    end)

    netstream.Hook("OpenVizorCID", function()
        vgui.Create("ixVizorCIDCreator")
    end)

    netstream.Hook("OpenVizorDatabase", function()
        vgui.Create("ixVizorDatabase")
    end)
    
    netstream.Hook("OpenTerminalSelection", function()
        local menu = DermaMenu()
        
        menu:AddOption("Регистрация гражданского лица", function()
            netstream.Start("OpenVizorMenu")
        end):SetImage("icon16/user_add.png")
        
        menu:AddOption("Просмотр базы гражданских лиц", function()
            vgui.Create("ixVizorDatabase")
        end):SetImage("icon16/database.png")
        
        menu:AddOption("Отмена", function() end):SetImage("icon16/cancel.png")
        
        menu:Open()
    end)
    
    hook.Add("OnPlayerChat", "CIDUnfreeze", function(ply, text)
        if ply == LocalPlayer() then
            timer.Simple(0.1, function()
                for _, ent in pairs(ents.FindByClass("ix_cidterminal")) do
                    if ent.inUseBy == ply then
                        netstream.Start("CloseTerminalMenu")
                        break
                    end
                end
            end)
        end
    end)

    hook.Add("OnPlayerButton", "CIDCloseAll", function(ply, button)
        if button == KEY_ESCAPE and ply == LocalPlayer() then
            if ix.vizorWindows then
                for k, v in pairs(ix.vizorWindows) do
                    if IsValid(v) then
                        v:Remove()
                    end
                end
            end
            if ix.citizenWindows then
                for k, v in pairs(ix.citizenWindows) do
                    if IsValid(v) then
                        v:Remove()
                    end
                end
            end
            netstream.Start("CloseTerminalMenu")
        end
    end)
    
    hook.Add("CharacterLoaded", "CIDResetOnCharLoad", function(char)
        timer.Simple(1, function()
            netstream.Start("CloseTerminalMenu")
        end)
    end)
end