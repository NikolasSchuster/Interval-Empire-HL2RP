ITEM.name = "Нейротренер"
ITEM.model = Model("models/mass_effect_3/weapons/misc/mods/shotguns/barrelf.mdl")
ITEM.description = "Запускает наниты прямо в мозг, благодаря чему производится улучшение запрограммированного навыка."
ITEM.category = "Neurotraines"
ITEM.price = 0
ITEM.chance = 100
ITEM.attrib = "medical"

ITEM.functions.Apply = {
	name = "Тренинг",
	icon = "icon16/pill.png",
	OnRun = function(item)
		local client = item.player
		local character = client:GetCharacter()
		client:SetHealth(100)
		client:EmitSound("item_medkit_grizzly_02_medtake.wav")
		character:UpdateAttrib(item.attrib, 5)
	end
}
ITEM.functions.Give = {
	name = "Тренировать кого то",
	icon = "icon16/pill.png",
	OnRun = function(item)
		local client = item.player
		local character = client:GetCharacter()
		local data = {}
			data.start = client:GetShootPos()
			data.endpos = data.start + client:GetAimVector() * 96
			data.filter = client
		local trace = util.TraceLine(data)
		local entity = trace.Entity
		-- Check if the entity is a valid player.
        if (IsValid(entity) and entity:IsPlayer()) then
            client:SetHealth(100)
            client:EmitSound("item_medkit_grizzly_02_medtake.wav")
            character:UpdateAttrib(item.attrib, 5)
		else
		    client:Notify("Вы должны смотреть на того, кому нужно ввести нейротренер")
			return false
		end
	end
}
