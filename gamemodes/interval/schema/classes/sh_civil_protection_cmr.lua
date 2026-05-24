CLASS.name = "Военно-Полицейский Комиссар"
CLASS.faction = FACTION_CMD

function CLASS:CanSwitchTo(client)
    return string.find(client:Name(), "^CMR ")
end

--luacheck: globals CLASS_OWS
CLASS_CMD_CMR = CLASS.index