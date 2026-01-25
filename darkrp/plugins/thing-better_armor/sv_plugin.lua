local PLUGIN = PLUGIN

local blockedDamageTypes = {
	[1] = true,
	[32] = true
}

function PLUGIN:EntityTakeDamage(client, dmginfo)
	if not client:IsPlayer() then return end
	local attacker = dmginfo:GetAttacker()
	if dmginfo:GetDamageType() == DMG_NERVEGAS then return end
	if IsValid(attacker) and attacker == client then return end

	if (client:GetNetVar("resistance") == true) then
		if (dmginfo:IsDamageType(DMG_RADIATION)) then
			dmginfo:ScaleDamage(client.dmg_radiation)
		elseif (dmginfo:IsDamageType(DMG_BURN)) then
			dmginfo:ScaleDamage(client.dmg_burn)
		elseif (dmginfo:IsDamageType(DMG_SLASH) or dmginfo:GetDamageType() == 128) then
			dmginfo:ScaleDamage(client.dmg_slash)
		elseif (dmginfo:IsBulletDamage() or dmginfo:IsDamageType(DMG_BULLET) or dmginfo:GetDamageType() == 4098) then
			dmginfo:ScaleDamage(client.dmg_bullet)
		elseif (dmginfo:IsExplosionDamage()) then
			dmginfo:ScaleDamage(client.dmg_explosive)
		end
	end

	if blockedDamageTypes[dmginfo:GetDamageType()] then return end

	local character = client:GetCharacter()
	local inventory = character:GetEquipInventory()

	for slotID, item in inventory:Iter() do
		if (item.gasmask == true and item:GetData("equip")) then
			if v.uniqueID ~= "helmet_heavy" then -- fuck me xD
				local durability = v:GetData("Durability", 100)
				if (durability ~= 0) then
					v:SetData("Durability", math.max(0, durability - ((dmginfo:GetDamage() or 1) / 4.2)))
				else
					client:EmitSound("gasmask/gasmask_crack4.wav", 80)
					client:SetNetVar("gasmask", false)
					v:Remove()
				end
			end
		elseif (item.resistance == true and item:GetData("equip")) then
			local durability = item:GetData("Durability", 100)
			if (durability ~= 0) then
				item:SetData("Durability", math.max(0, durability - (item.protect or 1)))
			else
				client.dmg_bullet = 1
				client.dmg_radiation = 1
				client.dmg_burn = 1
				client.dmg_slash = 1
				client.dmg_explosive = 1
				client.armorRadProtect = 1
			end
		end
	end
end

function PLUGIN:PlayerLoadedCharacter(client, character, oldCharacter)
	client:SetNetVar("hazmat", false)
	timer.Simple(0.25, function()
		local inventory = character:GetInventory()
		local items = inventory:GetItems()
		local bool = false

		for k, v in pairs(items) do
			if not v.resistance then continue end
			if not v:GetData('equip') then continue end

			v.player = client
			v.functions.Equip.OnRun(v)

			if v.hooks.Equip then
				v.hooks.Equip(v)
			end
		end
    end)
end