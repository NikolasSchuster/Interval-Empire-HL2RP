ix.util.Include("meta/sh_player.lua")

if (SERVER) then
    local function RemoveCigarette(client)
        client:SetNetVar("smoking", nil)
        if timer.Exists("ixCigarette." .. client:SteamID64()) then
            timer.Remove("ixCigarette." .. client:SteamID64())
        end
        if timer.Exists("ixCigarDurability." .. client:SteamID64()) then
            timer.Remove("ixCigarDurability." .. client:SteamID64())
        end

        local cigarette = client:HasCigarette()
        if cigarette then
            client:SH_UnequipAccessory(cigarette)
        end
    end

    function FindCigarItem(client, accessoryID)
        if not client:GetCharacter() then return nil end
        local inventory = client:GetCharacter():GetInventory()
        if not inventory then return nil end

        for _, v in pairs(inventory:GetItems()) do
            if v.accessory == accessoryID and v.maxDurability then
                return v
            end
        end

        return nil
    end

    function StartCigarDurability(client, accessoryID)
        local cigarItem = FindCigarItem(client, accessoryID)
        if not cigarItem then return end

        cigarItem:SetData("isLit", true)

        local timerName = "ixCigarDurability." .. client:SteamID64()
        timer.Create(timerName, 2, 0, function()
            if not IsValid(client) then
                timer.Remove(timerName)
                return
            end

            local cigarette = client:HasCigarette()
            if not cigarette or cigarette ~= accessoryID then
                timer.Remove(timerName)
                if cigarItem then
                    cigarItem:SetData("isLit", false)
                end
                return
            end

            cigarItem = FindCigarItem(client, accessoryID)
            if not cigarItem or not cigarItem:GetData("isLit", false) then
                timer.Remove(timerName)
                return
            end

            local currentDurability = cigarItem:GetData("durability", cigarItem.maxDurability)
            currentDurability = math.max(0, currentDurability - 1)
            cigarItem:SetData("durability", currentDurability)

            if currentDurability <= 0 then
                cigarItem:SetData("isLit", false)
                client:SetNetVar("smoking", false)
                client:SH_UnequipAccessory(accessoryID)
                client:Notify("Сигара полностью выгорела!")
                timer.Remove(timerName)
                if timer.Exists("ixCigarette." .. client:SteamID64()) then
                    timer.Remove("ixCigarette." .. client:SteamID64())
                end
                cigarItem:Remove()
            end
        end)
    end

    hook.Add("PlayerSpawn", "cobalt.cigarettes.PlayerSpawn", function(client)
        RemoveCigarette(client)
    end)

    hook.Add("PlayerDisconnected", "cobalt.cigarettes.PlayerDisconnected", function(client)
        RemoveCigarette(client)
    end)

    hook.Add("DoPlayerDeath", "cobalt.cigarettes.DoPlayerDeath", function(client)
        RemoveCigarette(client)
    end)
end