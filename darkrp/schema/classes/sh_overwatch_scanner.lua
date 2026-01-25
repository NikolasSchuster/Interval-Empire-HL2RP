CLASS.name = "Сканер Надзора"
CLASS.description = "Сканер Надзора, использующий технологию Альянса."
CLASS.faction = FACTION_OVERWATCH

function CLASS:CanSwitchTo(client)
    return Schema:IsCombineRank(client:Name(), "SCN")
end

function CLASS:OnSpawn(client)
    local scanners = ix.plugin.list["scannerplugin"]

    if (scanners) then
        timer.Simple(0.1, function()
            scanners:CreateScanner(client, nil)
        end)
    end
end

CLASS_OW_SCANNER = CLASS.index
