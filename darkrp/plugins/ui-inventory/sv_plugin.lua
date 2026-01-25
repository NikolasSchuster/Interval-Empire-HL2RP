local PLUGIN = PLUGIN

netstream.Hook("ixAttributeReset", function(client, attributeID)
    if not IsValid(client) then return end
    local attributeTable = ix.attributes.list[attributeID]
    if not attributeTable then return end
    if client:GetCharacter():GetAttribute(attributeID, 0) < 100 then return end

    local amount = attributeTable.resetCost or 75
    client:AddIGSFunds(amount, "Сброс навыка " .. attributeTable.name)
    client:GetCharacter():SetAttrib(attributeID, 0)
    client:Notify("Ты получил " .. amount .. " жетонов за сброс навыка " .. attributeTable.name)
end)

netstream.Hook("ixInstantBodyGroupSet", function(client, bodygroupName, number)
    if not IsValid(client) then return end
    local bodygroup = client:FindBodygroupByName(bodygroupName)
    if not bodygroup then return end
    number = tonumber(number)
    bodygroup = tonumber(bodygroup)
    if not number or not bodygroup then return end

    local groups = client:GetCharacter():GetData("groups", {})
    
    client:SetBodygroup(bodygroup or 0, number or 0)

    groups[bodygroup] = number
    client:GetCharacter():SetData("groups", groups)
end)

netstream.Hook("ixInstantSkinSet", function(client, newSkin)
    if not IsValid(client) then return end
    local skinsTable = PLUGIN.instantSkins[client:GetModel()]
    if not skinsTable or table.IsEmpty(skinsTable) then return end
    newSkin = tonumber(newSkin)
    if not newSkin then return end

    client:SetSkin(newSkin)
    client:GetCharacter():SetData("skin", newSkin)
end)

-- Bad bodygroups fix

local function ResetBadGroups(client, index)
    timer.Simple(0.1, function()
        if IsValid(client) then
            client:SetBodygroup(index, 0)
        end
    end)
end

hook.Add("PlayerModelChanged", "cobalt.dirty.bodygroups", function(client, model)
    if not model then return end
    if not isstring(model) then return end

    if model:find("metrollfix/f") then -- females
        ResetBadGroups(client, 2)
    elseif model:find("metrollfix/a") or model:find("metrollfix/m") then
        ResetBadGroups(client, 3)
    elseif model == "models/cobalt/female.mdl" or model == "models/cobalt/signalvariance/female.mdl" then
        ResetBadGroups(client, 1)
        ResetBadGroups(client, 2)
    end

    if client:IsBot() then return end
    
    client:SetupHands()
end)

local PlySize = {
    [1] = "0.94",
    [2] = "0.95",
    [3] = "0.96",
    [4] = "0.98",
    [5] = "1",
    [6] = "1.05",
    [7] = "1.1",
}
 
function PLUGIN:AnyAct_LockedClub_RLGN(client, char, scale, loadout)
    timer.Simple(0.25, function()
        for k,v in pairs(PlySize) do
            if k == tonumber(scale) then
                char:SetData("cmbmtk.Height", v)
            end
        end

        local inventory = char:GetInventory()
        
        if loadout and loadout.selectedItems then
            for _, itemUID in pairs(loadout.selectedItems) do
                local item = ix.item.Get(itemUID)
                if item then
                    inventory:Add(itemUID, 1)
                    print(itemUID .. " added!")
                end
            end
        end

        char:SetData("selectedItems", nil)
    end)
end

function PLUGIN:CharacterLoaded(char)
    local client = char:GetPlayer()

    if char:GetData("cmbmtk.Height") then
        client:SetModelScale(char:GetData("cmbmtk.Height") or 1)
    else
        char:SetData("cmbmtk.Height", PlySize[math.random(1, #PlySize)])
        client:SetModelScale(char:GetData("cmbmtk.Height") or 1)
    end
end