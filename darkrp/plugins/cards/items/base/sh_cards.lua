ITEM.name = "Cards Base"
ITEM.description = "Cards"
ITEM.category = "Полезное"

local PLUGIN = PLUGIN

function ITEM:OnInstanced()
    self:SetData("cards", self.cards)
end

function ITEM:GetName()
    local cards = self:GetData("cards")
    if not cards then return self.name end
    local number = 0
    for k1, v1 in pairs(cards) do
        for k2, v2 in pairs(v1) do
            number = number + 1
        end
    end

    return "Колода" .. " (" .. number .. " шт.)"
end

function ITEM:PopulateTooltip(tooltip)
    local rotated = self:GetData("stackRotated", false)
    if not rotated then return end

    local data = self:GetData("cards", self.cards)

    for k1, v1 in pairs(data) do
        local compData = {}
        for k2, v2 in pairs(data[k1]) do
            table.insert(compData, PLUGIN.cardNames[k2][1])
        end

        local prevText = k1 == "peaks" and "[ПИКИ] ♠\n" or k1 == "cross" and "[КРЕСТИ] ♣\n" or k1 == "hearts" and "[ЧЕРВЫ] ♥\n" or k1 == "diamonds" and "[БУБНЫ] ♦\n"
        local color = k1 == "peaks" and Color(79, 127, 155) or k1 == "cross" and Color(66, 104, 126) or k1 == "hearts" and Color(79, 127, 155) or k1 == "diamonds" and Color(66, 104, 126)
        local row = tooltip:AddRow("row" .. k1)
        row:SetText(prevText .. table.concat(compData, ", "))
        row:SetBackgroundColor(color)
        row:SizeToContents()
    end
end

ITEM.functions.GetCard = {
	name = "Вытащить карту",
	icon = "icon16/accept.png",
	OnRun = function(item)
        PLUGIN:Item_GetCard(item)
        return false
	end,
	OnCanRun = function(item)
		if table.IsEmpty(item:GetData("cards", {})) then return false end
        return true
	end,
}

ITEM.functions.RotateCard = {
	name = "Перевернуть колоду",
	icon = "icon16/layers.png",
	OnRun = function(item)
        PLUGIN:Item_RotateCard(item)
        return false
	end,
	OnCanRun = function(item)
        return true
	end,
}

ITEM.functions.Fill = {
	name = "Заполнить колоду",
	icon = "icon16/cross.png",
	OnRun = function(item)
        PLUGIN:Item_Fill(item)
        return false
	end,
	OnCanRun = function(item)
		if item:GetData("stackRotated", false) and item.player:GetCharacter():GetInventory():HasItem("card") then return true end
        return false
	end,
}