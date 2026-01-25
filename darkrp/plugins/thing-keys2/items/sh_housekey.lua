ITEM.name = "Ключ от двери"
ITEM.description = "Ключ, который позволяет вам открыть дверь."
ITEM.model = "models/jaggedsprings/key2.mdl"
ITEM.NoRemove = true
ITEM.width = 1
ITEM.height = 1

function ITEM:GetHelpInfo()
    local doorName = self:GetData("HouseName", "Неизвестная дверь")
    local formattedText = string.format("[KEYCHAIN] %s", doorName or self.name)
	return formattedText
end