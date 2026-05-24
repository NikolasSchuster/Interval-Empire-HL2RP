CLASS.name = "Динозавр"
CLASS.faction = FACTION_ZEN
CLASS.isDefault = true
CLASS.weapons = {"ichthyswep",}

if (SERVER) then
    function CLASS:OnLeave(client)
    end

    function CLASS:OnSet(client)
    end

    function CLASS:OnSpawn(client)
    end
end

CLASS_ZEN = CLASS.index