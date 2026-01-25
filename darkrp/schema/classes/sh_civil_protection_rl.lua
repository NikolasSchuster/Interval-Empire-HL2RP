CLASS.name = "Офицер Гражданской Обороны"
CLASS.faction = FACTION_CP

function CLASS:CanSwitchTo(client)
    return Schema:IsCombineRank(client:Name(), "RL")
end

--luacheck: globals CLASS_OWS
CLASS_CP_RL = CLASS.index