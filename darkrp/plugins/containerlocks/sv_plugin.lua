local PLUGIN = PLUGIN

function PLUGIN:SetContainerPassword(client, target, bool)
	client.lockingContainer = target

	if bool then
		netstream.Start(client, "LockSetContainerPassword", target, bool)
	else
		entity:SetLocked(false)
		entity:SetPassword(nil)
		entity.password = nil

		if IsValid(entity:GetChildren()[1]) then
			entity:GetChildren()[1]:Remove()
		end
	end
end

netstream.Hook("LockSetContainerPassword", function(client, entity, password)
	if !IsValid(client.lockingContainer) or client.lockingContainer != entity then
		return
	end

	if entity.GetLocked then
		if entity:GetLocked() then
			return false
		end
	end

	entity.Sessions = {}

	if (password:utf8len() != 0) then
		entity:SetLocked(true)
		entity:SetPassword(password)
		entity.password = password

		local definition = ix.container.stored[entity:GetModel():lower()]

		if (definition) then
			entity:SetDisplayName(definition.name)
		end

		client:NotifyLocalized("containerPassword", password)
	end

	client.lockingContainer = nil
end)

netstream.Hook("LockOnCancel", function(client, entity)
	if !IsValid(client.lockingContainer) or client.lockingContainer != entity then
		return
	end

	PLUGIN:SetContainerPassword(client, entity, false)

	client:GetCharacter():GetInventory():Add("cont_lock_t1", 1)	
	client.lockingContainer = nil
end)