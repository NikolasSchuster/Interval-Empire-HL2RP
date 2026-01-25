CLASS.name = "Солдат Патруля"
CLASS.faction = FACTION_OTA
CLASS.isDefault = true

function CLASS:OnSet(client)
	local character = client:GetCharacter()

	if (character) then
		character:SetModel("models/combine_soldier.mdl")
	end
end

--luacheck: globals CLASS_OWS
CLASS_OWS = CLASS.index
