
ITEM.name = "Идентификационная Карта"
ITEM.model = Model("models/sky/cwuid.mdl")
ITEM.description = "ID Карта гражданина с номером #%s, предназначеная %s."

function ITEM:GetDescription()
	return string.format(self.description, self:GetData("id", "00000"), self:GetData("name", "nobody"))
end
