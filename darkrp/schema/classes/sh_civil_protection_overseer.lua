CLASS.name = "Надзиратель Гражданской Обороны"
CLASS.faction = FACTION_CP

function CLASS:CanSwitchTo(client)
    return string.find(client:Name(), "^Overseer ")
end

--luacheck: globals CLASS_OWS
CLASS_CP_OVERSEER = CLASS.index