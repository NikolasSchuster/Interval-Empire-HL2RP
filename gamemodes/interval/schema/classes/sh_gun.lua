CLASS.name = "GUN"
CLASS.faction = FACTION_GUN
CLASS.isDefault = true
CLASS.weapons = {"weapon_striderminigun",}

if (SERVER) then
    function CLASS:OnLeave(client)
    end

    function CLASS:OnSet(client)
    end

    function CLASS:OnSpawn(client)
    end
end

CLASS_GUN = CLASS.index