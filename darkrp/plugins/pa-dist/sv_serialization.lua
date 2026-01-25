local PLUGIN = PLUGIN


function PLUGIN:SaveTerminals()
    local data = {}

    for k, v in ipairs(ents.FindByClass("ix_paconsole")) do

        data[#data + 1] = {
            position = v:GetPos(),
            angles = v:GetAngles(),
            displayTitle = v.displayTitle,
            chatClass = v.chatClass
        }
    end

    ix.data.Set("terminals", data)
    
end

function PLUGIN:SaveDTerminals()
    data = {}

    for k, v in ipairs(ents.FindByClass("ix_dpaconsole")) do
        
        data[#data + 1] = {
            position = v:GetPos(),
            angles = v:GetAngles(),
            displayTitle = v.displayTitle,
            chatClass = v.chatClass
        }
    end

    ix.data.Set("dTerminals", data)
end


function PLUGIN:LoadTerminals()
    local data = ix.data.Get("terminals", {})
    for k, v in ipairs(data) do
        local entity = ents.Create("ix_paconsole")
        
        entity:SetPos(v.position)
        entity:SetAngles(v.angles)
        entity.displayTitle = v.displayTitle
        entity:Spawn()
        entity.chatClass = v.chatClass
        
    end

    
end

function PLUGIN:LoadDTerminals()
    local data = ix.data.Get("dTerminals", {})

    for k, v in ipairs(data) do
        local entity = ents.Create("ix_dpaconsole")
        
        entity:SetPos(v.position)
        entity:SetAngles(v.angles)
        entity.displayTitle = v.displayTitle
        entity:Spawn()
        entity.chatClass = v.chatClass
        
    end
end

timer.Create("consoleAutoSave", 180, 0, function()
    print("Saving terminals")
    PLUGIN:SaveTerminals()
    PLUGIN:SaveDTerminals()
end)
