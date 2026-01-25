CLASS.name = "Надзор"
CLASS.description = "ИИ Надзора, использующий технологию Альянса."
CLASS.faction = FACTION_OVERWATCH

function CLASS:CanSwitchTo(client)
	return !Schema:IsCombineRank(client:Name(), "SCN")
end

CLASS_OW = CLASS.index
