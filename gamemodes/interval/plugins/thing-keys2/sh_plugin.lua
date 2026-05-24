local PLUGIN = PLUGIN

PLUGIN.name = "Система ключей"
PLUGIN.author = "BullyHunter"
PLUGIN.description = "Ключи требуются для определенных объектов"

ix.util.Include("core/sv_core.lua", "server")
ix.util.Include("core/cl_core.lua", "client")
ix.util.Include("cl_menu.lua", "client")

CAMI.RegisterPrivilege({
	Name = "Helix - Конфигуратор дверей",
	MinAccess = "eventer"
})

ix.command.Add("DoorCreateKey", {
    description = "Создать ключ для двери.",
	arguments = {
		ix.type.string,
	},
	OnRun = function(self, client, item)
		local uniqueID = item

		local character = client:GetCharacter()

        local tr = client:GetEyeTrace()
        if not IsValid(tr.Entity) or not tr.Entity:IsDoor() or not tr.Entity.KeyRequired then
            return "Эта дверь не требует ключа!"
        end

		local bAllow, reason = false, ""  

		local doorFactionIndex = tr.Entity:GetNetVar("faction")
		if client:GetMoveType() ~= MOVETYPE_NOCLIP then
			if character:IsHighRank() then
				bAllow = true
			else
                bAllow = false
                reason = "Ваш ранг недостаточно высок для этого!"
			end

			if not bAllow then return reason end

			if doorFactionIndex then
				bAllow = true
			else
                bAllow = false
                reason = "У этой двери неизвестная фракция!"
			end

			if not bAllow then return reason end

			local faction = ix.faction.Get(client:Team())
			local doorFaction = ix.faction.Get(doorFactionIndex)

			if faction and faction.dispense and doorFactionIndex ~= client:Team() then
				if faction.dispense[doorFaction.uniqueID] then
					bAllow = true
				else
                    bAllow = false
                    reason = "Вы не контролируете ни одну из фракций, которые используют эту дверь!"
				end
			else
				if doorFactionIndex == client:Team() then
					bAllow = true
				else
                    bAllow = false
                    reason = "Вы не можете создать ключ для этой двери, потому что вы из другой фракции!"
				end
			end
		else
			bAllow = true
		end

		if not bAllow then return reason end
	
		local inventory = character:GetInventory()
		local bSuccess, error = inventory:Add("housekey", 1, {
            ["PropertyID"] = tr.Entity.KeyRequired,
            ["HouseName"] = item
        })

		if (bSuccess) then
			client:NotifyLocalized("itemCreated")
		else
			return "@" .. tostring(error)
		end
	end
})

hook.Add("CanPlayerAccessDoor", "ixDoors.KeyAccess", function(client, door, access)
    if client:GetMoveType() == MOVETYPE_NOCLIP then return true end

	local character = client:GetCharacter()
	if character and door.KeyRequired then
		local inventory = character:GetInventory()
		local tKeys = inventory:GetItemsByUniqueID("housekey", false)
        for k, v in ipairs(tKeys) do
            if (tostring(v.data.PropertyID) == tostring(door.KeyRequired)) or (tostring(v.data.PropertyID) == tostring(door:MapCreationID())) then
				return true
			end
		end
	end
end)