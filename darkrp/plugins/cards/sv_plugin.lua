local PLUGIN = PLUGIN

function PLUGIN:PlayerDisconnected(client)
    local character = client:GetCharacter()
    if not character then return end
    local inventory = character:GetInventory()

    for k, v in pairs(inventory:GetItems()) do
        if v.isCard then
            v:Remove()
        end        
    end
end

function PLUGIN:OnItemSpawned(entity)
    local itemTable = entity:GetItemTable()
    if not itemTable or not itemTable.isCard then return end

    local item = ix.item.instances[entity.ixItemID]
    if item and item:GetData("model") then
        entity:SetModel(item:GetData("model"))
        entity:SetSkin(item:GetData("skin"))
    end

    entity.bTemporary = true
end

-- ITEM FUNCTIONS

function PLUGIN:Item_GetCard(item)
    local randomSuit = table.Random({"peaks", "cross", "hearts", "diamonds"})
    local client = item.player
    local character = client:GetCharacter()
    if not character then return end
    local inventory = character:GetInventory()
    if not inventory then return end

    local cards = item:GetData("cards", item.cards)
    local card
    for k, v in RandomPairs(cards[randomSuit]) do
        if (v and tobool(v) == true) then 
            card = k
            break
        end
    end

    cards[randomSuit][card] = nil

    item:SetData("cards", cards)
    client:ConCommand("say /me вытягивает карту из колоды")
    client:Notify(string.format("Карта %s добавлена тебе в инвентарь", PLUGIN.cardNames[card][1]))
    local newmodel = "models/synapse/props/playing_card_1.mdl"
    local newskin = PLUGIN.cardNames[card][2] or 1

    inventory:Add("card", 1, {
        cardIndex = card,
        stack = item:GetID(),
        model = newmodel,
        skin = newskin
    })
end

function PLUGIN:Item_RotateCard(item)
    local client = item.player

    if item:GetData("stackRotated") then
        item:SetData("stackRotated", false)
    else
        item:SetData("stackRotated", true)
    end

    client:EmitSound("sound/shuffle.mp3")
    client:ConCommand("say /me перевернул колоду карт")
end

function PLUGIN:Item_Fill(item)
    local client = item.player
    local character = client:GetCharacter()
    local inventory = character:GetInventory()

    local clientCards = {}
    for k, v in pairs(inventory:GetItems()) do
        if v:GetData("cardIndex", nil) and v:GetData("stack", nil) and v:GetData("stack", nil) == item:GetID() then
            local data = v:GetData("cardIndex")
            if data:find("peaks") then
                clientCards["peaks"] = clientCards["peaks"] or {}
                clientCards["peaks"][v:GetData("cardIndex")] = true
            elseif data:find("cross") then
                clientCards["cross"] = clientCards["cross"] or {}
                clientCards["cross"][v:GetData("cardIndex")] = true
            elseif data:find("hearts") then
                clientCards["hearts"] = clientCards["hearts"] or {}
                clientCards["hearts"][v:GetData("cardIndex")] = true
            elseif data:find("diamonds") then
                clientCards["diamonds"] = clientCards["diamonds"] or {}
                clientCards["diamonds"][v:GetData("cardIndex")] = true
            end

            v:Remove()
        end
    end

    local cards = item:GetData("cards", item.cards)
    local curSuit
    for k1, v1 in pairs(clientCards) do
        curSuit = k1
        for k2, v2 in pairs(v1) do
            cards[curSuit] = cards[curSuit] or {}
            cards[curSuit][k2] = true
        end
    end

    client:ConCommand("say /me сложил все свои карты в колоду")

    item:SetData("cards", cards)
    client:SetNetVar("cards", nil)
end