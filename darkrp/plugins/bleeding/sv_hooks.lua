


function PLUGIN:CharacterLoaded(character)
	local player = character:GetPlayer()

	
	character:SetData("itemblock", false)
	character:SetData("cigblock", false)
	character:SetData("fireblock", false)
	character:SetData("playblock", false)
end

function PLUGIN:CanPlayerInteractItem(client, action, item, data)
	
	if (client:GetCharacter():GetData("itemblock", true)) then
		client:NotifyLocalized("Сейчас нельзя взаимодействовать с этим предметом!")
		return false
	end
end
