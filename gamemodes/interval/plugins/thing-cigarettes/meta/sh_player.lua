local playerMeta = FindMetaTable("Player")

function playerMeta:HasCigarette()
    if not self.SH_AccessoryInfo then return false end

    local accessories = SH_ACC.List

    for id, data in pairs(accessories) do
        if self.SH_AccessoryInfo.equipped and self.SH_AccessoryInfo.equipped[id] then
            if data.isCigarette then
                return id
            end
        end
    end

    return false
end