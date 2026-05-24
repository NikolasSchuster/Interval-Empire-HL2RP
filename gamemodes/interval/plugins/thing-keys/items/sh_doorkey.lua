ITEM.name = "Ключ"
ITEM.description = "Небольшой ключ с брелоком."
ITEM.model = "models/jaggedsprings/key2.mdl"
ITEM.category = "Инструменты"
ITEM.price = 1000
ITEM.NoRemove = true
ITEM.width = 1
ITEM.height = 1

function ITEM:GetName()
    local doorIndex = self:GetData("door", 1)
    local doorName = self:GetData("name", nil)
    local formattedText = string.format("%s", doorName or self.name)
	return formattedText
end

function ITEM:GetDescription()
    local doorIndex = self:GetData("door", 1)
    local doorFaction = ix.faction.Get(self:GetData("faction", 1))
    local formattedText = string.format("%s Он принадлежит двери с индексом %s", self.description, doorIndex)
	return formattedText
end

function ITEM:GetHelpInfo()
    local doorIndex = self:GetData("door", 1)
    local doorFaction = ix.faction.Get(self:GetData("faction", 1))
    local doorName = self:GetData("name", nil)
    local formattedText = string.format("[КЛЮЧИ] %s (Станция %s)", doorName or self.name, doorFaction.station)
	return formattedText
end

ITEM.functions.Write = {
    name = "Подписать ключ",
	icon = "icon16/key.png",
	OnRun = function(item)
        item.player:RequestString("Изменить название ключа", "Введите название ключа", function(text)
            if string.len(text) >= 30 then return end
			item:SetData('name', text)
		end, item:GetData('name', ''))

		return false
	end,
	OnCanRun = function(item)
		if item:GetData('name', nil) then return false end
        return true
	end,
}