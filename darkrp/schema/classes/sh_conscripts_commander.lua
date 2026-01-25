CLASS.name = "Командир Конскриптов"
CLASS.faction = FACTION_CONSCRIPTS

function CLASS:CanSwitchTo(client)
    return string.find(client:Name(), "^Commander ")
end

--luacheck: globals CLASS_OWS
CLASS_CONSCRIPTS_CMD = CLASS.index