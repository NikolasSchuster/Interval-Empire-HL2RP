CLASS.name = "SAK"
CLASS.faction = FACTION_SAK
CLASS.isDefault = true
CLASS.weapons = {"swep_assaslek",}

if (SERVER) then
    function CLASS:OnLeave(client)
    end

    function CLASS:OnSet(client)
    end

    function CLASS:OnSpawn(client)
    end
end

CLASS_SAK = CLASS.index