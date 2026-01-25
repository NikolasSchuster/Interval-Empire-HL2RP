local PLUGIN = PLUGIN or ix.plugin.Get("thing-ixcraft")

netstream.Hook("ixCraft.AddToQueue", function(client, workbench, index)
    if not IsValid(workbench) then return end -- valid checks add

    local canCraft, whyCant = PLUGIN.craft.IsWorkbenchValid(client, index)
    if not canCraft then
        netstream.Start(client, "ixCraft.OnCraftError", index, whyCant, false)
        return
    end

    workbench.maxQueue = workbench.maxQueue or 5
    workbench.queue = workbench.queue or {}

    if table.Count(workbench.queue) < workbench.maxQueue then
        local success, message = PLUGIN.craft.CraftRecipe(client, index)
        local recipeTable = PLUGIN.craft.recipes[index]

        if not success then -- TODO: made good checks for netstream hooks EVERY !!!
            netstream.Start(client, "ixCraft.OnCraftError", index, message, false)
            return
        else
            netstream.Start(client, "ixCraft.OnCraftError", nil, message, true)
        end

        if not workbench.queue[index] and table.Count(workbench.queue) >= 3 then
            netstream.Start(client, "ixCraft.OnCraftError", nil, "Ты не можешь крафтить более 3 предметов в очереди одновременно!", false)
            return
        end

        if not workbench.queue[index] then
            workbench.queue[index] = {}
        end

        local curCount = workbench.queue[index] and workbench.queue[index].count or 0

        if curCount >= 5 then
            netstream.Start(client, "ixCraft.OnCraftError", nil, "Ты не можешь крафтить более 5 предметов одновременно!", false)
            return
        end
        
        workbench.queue[index] = {
            count = curCount + 1,
            complete = false
        }

        local timerName = "ixCrafting" .. workbench:EntIndex() .. index
        if timer.Exists(timerName) then
            timer.Adjust(timerName, recipeTable:GetCraftTime(client) * (curCount + 1), 1, function()
                if workbench.queue and not table.IsEmpty(workbench.queue) and workbench.queue[index] and workbench.queue[index].count then
                    workbench.queue[index].completed = true
                end

                hook.Run("OnCraftEnd", recipeTable.uniqueID, workbench)
            end)
        else
            hook.Run("OnCraftStarted", recipeTable.uniqueID, workbench)

            timer.Create(timerName, recipeTable:GetCraftTime(client), 1, function()
                if workbench.queue and not table.IsEmpty(workbench.queue) and workbench.queue[index] and workbench.queue[index].count then
                    workbench.queue[index].completed = true
                end

                hook.Run("OnCraftEnd", recipeTable.uniqueID, workbench)
            end)
        end
    end
end)

netstream.Hook("ixCraft.RemoveFromQueue", function(client, workbench, index) -- TODO: remove avoid dupe
    if not IsValid(workbench) then return end -- valid checks add

    local canCraft, whyCant = PLUGIN.craft.IsWorkbenchValid(client, index)
    if not canCraft then
        netstream.Start(client, "ixCraft.OnCraftError", index, whyCant, false)
        return
    end

    workbench.queue = workbench.queue or {}

    local timerName = "ixCrafting" .. workbench:EntIndex() .. index
    local curCount = workbench.queue[index] and workbench.queue[index].count or 0
    local recipeTable = PLUGIN.craft.recipes[index]

    if timer.Exists(timerName) then
        local success, notify = recipeTable:OnReturnQueue(client) -- TODO: make checks for workbench distance

        netstream.Start(client, "ixCraft.OnCraftError", nil, notify, success)

        if curCount == 1 then
            if workbench.queue[index] then
                workbench.queue[index] = nil
            end
            
            timer.Remove(timerName)

            hook.Run("OnCraftStarted", recipeTable.uniqueID, workbench)
        else
            workbench.queue[index] = {
                count = curCount - 1,
                complete = false
            }

            timer.Adjust(timerName, recipeTable:GetCraftTime(client) * (curCount - 1), 1, function()
                if workbench.queue and not table.IsEmpty(workbench.queue) and workbench.queue[index] and workbench.queue[index].count then
                    workbench.queue[index].completed = true
                end

                hook.Run("OnCraftEnd", recipeTable.uniqueID, workbench)
            end)
        end
    end
end)

netstream.Hook("ixCraft.TakeFromQueue", function(client, workbench, index)
    if not IsValid(workbench) then return end -- valid checks add

    local canCraft, whyCant = PLUGIN.craft.IsWorkbenchValid(client, index)
    if not canCraft then
        netstream.Start(client, "ixCraft.OnCraftError", index, whyCant, false)
        return
    end

    workbench.queue = workbench.queue or {}

    if workbench.queue[index] and workbench.queue[index].completed == true then
        local recipeTable = PLUGIN.craft.recipes[index]
        
        local character = client:GetCharacter()
        local inventory = character:GetInventory()

        local success, notify = recipeTable:OnTakeQueue(client) -- TODO: make checks for workbench distance

        netstream.Start(client, "ixCraft.OnCraftError", nil, notify, success)

        if not success then return end

        local curCount = workbench.queue[index] and workbench.queue[index].count or 0
        if workbench.queue[index] then
            workbench.queue[index].count = math.max(0, curCount - 1)
        end

        if curCount == 1 then
            workbench.queue[index] = nil
        end
    end
end)

function ix.util.OpenCraftMenu(client, ent)
    if not IsValid(ent) then return end -- valid checks add
    if (ent.nextUse or 0) < CurTime() then
        if ent.activator then
            client:Notify("Этот верстак уже используется другим персонажем!")
            ent.nextUse = CurTime() + 1
            return
        end

        -- netstream.Heavy(v, "ixCustomRecipeSync", cobalt.CustomCraftRecipes)

        timer.Simple(0.025, function()
            ent.activator = client
            client.craftEntity = ent -- set craft entity to the player to prevent leave/change char
    
            local timers = {}
            for index, _ in pairs(ent.queue or {}) do
                local timerName = "ixCrafting" .. ent:EntIndex() .. index
                if timer.Exists(timerName) then
                    timer.UnPause(timerName)
                    timers[timerName] = timer.TimeLeft(timerName)
                end
            end
    
            local rustBenchData = {}
            if ent:GetClass() == "ix_rustbench" and ent.data and istable(ent.data) then
                rustBenchData = ent.data
            end
    
            netstream.Start(client, "ixCraft.OpenMenu", rustBenchData, ent, ent.queue or {}, timers)
            ent.nextUse = CurTime() + 1
        end)
    end
end

-- pausing entity timers when player not crafting

local function pauseCraftTimers(ent)
    for index, _ in pairs(ent.queue or {}) do
        local timerName = "ixCrafting" .. ent:EntIndex() .. index
        if timer.Exists(timerName) then
            timer.Pause(timerName)
        end
    end
end

netstream.Hook("ixCraft.StopCraftEntity", function(client, workbench)
    if not IsValid(workbench) then return end -- valid checks add
    pauseCraftTimers(workbench)
    workbench.activator = nil
    client.craftEntity = nil
end)

function PLUGIN:PlayerLoadedCharacter(client)
    local ent = client.craftEntity

    if ent and IsValid(ent) then
        pauseCraftTimers(ent)

        ent.activator = nil
        client.craftEntity = nil
    end
end

function PLUGIN:PlayerDisconnected(client)
    local ent = client.craftEntity

    if ent and IsValid(ent) then
        pauseCraftTimers(ent)

        ent.activator = nil
        client.craftEntity = nil
    end
end

-- handmade craft

netstream.Hook("ixCraft.HandMade", function(client, index)
    local craft = PLUGIN.craft.recipes[index]
    if not craft then return end
    local canCraft, why, items = craft:OnCanCraft(client)
    if not canCraft then
        if items then
            client:Notify(why .. ": " .. items)
        else
            client:Notify(why)
        end

        return
    end


    client:SetLocalVar("actionFreezing", true)
    client:Freeze(true)
    client.ixAction = true

    client:SetAction("Изготовление...", craft:GetCraftTime(client), function()
        client.ixAction = nil
        client:SetLocalVar("actionFreezing", nil)
        client:Freeze(false)

        local success, result = craft:OnCraftHandmade(client)
        client:Notify(result)
    end)
end)

-- Logging

ix.log.AddType("itemCrafted", "Крафт предмета", "Крафтинг", function(client, uniqueID, amount)
    local item = ix.item.Get(uniqueID)
    if not item then return end

    return string.format("`%s` crafted items: `%s` (count: `%s`)", client:SteamName(), item.name, amount)
end)

-- function PLUGIN:SaveData()
-- 	local data = {}

-- 	for _, ent in ipairs( ents.FindByClass('ix_station') ) do
--         print("WORKBENCH SAVE START")
--         print(ent:GetStationID())
--         print("WORKBENCH SAVE END")

--         if ent:GetStationID() then
--             print("Saved to data!")
--             data[#data + 1] = {
--                 ent:GetPos(),
--                 ent:GetAngles(),
--                 ent:GetStationID()
--             }
--         end
-- 	end

-- 	ix.data.Set("craft.stations", data)
-- end

-- function PLUGIN:LoadData()
--     print("Loading craft stations data...")
-- 	for _, data in ipairs(ix.data.Get("craft.stations") or {}) do
--         print(table.Count(data))
-- 		local entity = ents.Create("ix_station")
-- 		entity:SetPos(data[1])
-- 		entity:SetAngles(data[2])
-- 		entity:Spawn()
-- 		entity:SetStationID(data[3])

--         local item = ix.item.Get(data[3])

--         print("WORKBENCH CREATION START")
--         print(item)
--         print("WORKBENCH CREATION END")

--         -- if not item then return end

--         entity:SetModel(item.entmodel or item.model)
--         entity:SetSolid(SOLID_VPHYSICS)
--         entity:PhysicsInit(SOLID_VPHYSICS)
--         entity:SetCollisionGroup(COLLISION_GROUP_WEAPON)
--         entity:SetUseType(SIMPLE_USE)

--         local physObj = entity:GetPhysicsObject()

--         if (IsValid(physObj)) then
--             physObj:EnableMotion(false)
--             physObj:Sleep()
--         end
-- 	end
-- end