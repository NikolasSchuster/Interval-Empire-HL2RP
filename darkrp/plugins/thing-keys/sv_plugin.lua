local PLUGIN = PLUGIN

function PLUGIN:Command_ixKeysCreateKey(client)
    local data = {}
        data.start = client:GetShootPos()
        data.endpos = data.start + client:GetAimVector() * 96
        data.filter = client
    local trace = util.TraceLine(data)
    local door = trace.Entity

    if (!IsValid(door) or !door:IsDoor()) then
        return client:NotifyLocalized("dNotValid")
    end

    local character = client:GetCharacter()
    local charFaction = ix.faction.Get(character:GetFaction())
    if not charFaction then return client:NotifyLocalized("@notAllowed") end

    local doorFactionIndex = door:GetNetVar("faction")
    if client:GetMoveType() ~= MOVETYPE_NOCLIP then
        if not character:IsHighRank() then return client:NotifyLocalized("notAllowed") end
        if not doorFactionIndex then return client:Notify("У двери неизвестная фракция!") end
    end

    local inventory = character:GetInventory()
    local doorFaction = ix.faction.Get(doorFactionIndex)
    if not doorFaction then
        client:Notify("Вы создали дублирующий ключ для двери #" .. door:MapCreationID() .. " (Неизвестная фракция)")

        inventory:Add("doorkey", 1, {
            door = door:MapCreationID(),
        })

        return 
    end

    inventory:Add("doorkey", 1, {
        door = door:MapCreationID(),
        faction = doorFactionIndex
    })

    client:Notify("Вы создали дублирующий ключ для двери #" .. door:MapCreationID() .. " (" .. doorFaction.name .. ")")
end

function PLUGIN:CanPlayerAccessDoor(client, door, access)
	if client:GetMoveType() == MOVETYPE_NOCLIP then return true end

	local character = client:GetCharacter()
	if not character then return end

	local inventory = character:GetInventory()
	local doorID = door:MapCreationID()
	local item
	
	for k, v in pairs(inventory:GetItems()) do
		if (v.uniqueID ~= "doorkey") then continue end
		local door = v:GetData("door", nil)
		if not door then continue end
		if door == doorID then
			item = v
			break
		end
	end

	if not item then return end

	return true
end