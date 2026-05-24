ITEM.name = "Игральная карта"
ITEM.model = "models/synapse/props/playing_card_1.mdl"
ITEM.category = "Развлечение"
ITEM.description = "Довоенная игральная карта"
ITEM.isCard = true
ITEM.noCollision = true
ITEM.NoRemove = true

local PLUGIN = PLUGIN

function ITEM:GetName()
    return PLUGIN.cardNames[self:GetData("cardIndex", "peaks_ace")][1]
end

function ITEM:PopulateTooltip(tooltip)
    local data = self:GetData("cardIndex")
    if not data then return end
    local name = tooltip:GetRow("name")
    local color = Color(61, 50, 211)

    if data:find("hearts") or data:find("diamonds") then
        color = Color(187, 53, 53)
    end

    name:SetBackgroundColor(color)
end