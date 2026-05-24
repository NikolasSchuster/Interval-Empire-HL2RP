-- Projectile classes that ignore forcefields
local proj = {
	["prop_combine_ball"] = true,
	["npc_grenade_frag"] = true,
	["rpg_missile"] = true,
	["grenade_ar2"] = true,
	["crossbow_bolt"] = true,
	["npc_combine_camera"] = true,
	["npc_turret_ceiling"] = true,
	["npc_cscanner"] = true,
	["npc_combinedropship"] = true,
	["npc_combine_s"] = true,
	["npc_combinegunship"] = true,
	["npc_hunter"] = true,
	["npc_helicopter"] = true,
	["npc_manhack"] = true,
	["npc_metropolice"] = true,
	["npc_rollermine"] = true,
	["npc_clawscanner"] = true,
	["npc_stalker"] = true,
	["npc_strider"] = true,
	["npc_turret_floor"] = true,
	["prop_vehicle_zapc"] = true,
	["prop_physics"] = true,
	["hunter_flechette"] = true,
	["npc_tripmine"] = true,
}

function PLUGIN:ShouldCollide(a, b)
	local client, entity
	
	if a:IsPlayer() then
		client = a
		entity = b
	elseif b:IsPlayer() then
		client = b
		entity = a
	end
	
	-- Projectiles ignore forcefields
	if proj[a:GetClass()] and b:GetClass() == "ix_forcefield" then
		return false
	elseif proj[b:GetClass()] and a:GetClass() == "ix_forcefield" then
		return false
	end
	
	if IsValid(entity) and entity:GetClass() == "ix_forcefield" then
		local mode = entity:GetDTInt(0) or 1
		local modeData = self.modes[mode]
		
		if modeData then
			if IsValid(client) and client:GetCharacter() then
				return modeData[1](client, entity)
			else
				return mode ~= 3  -- Default allow unless inactive
			end
		end
		
		return true
	end

	if IsValid(entity) and entity:GetClass() == "ix_forcefield" then
		local mode = entity:GetMode()
		local modeData = self.modes[mode]
		
		//if modeData then
		//	if IsValid(client) and client:GetCharacter() then
		//		return modeData[1](client, entity)
		//	else
		//		return mode ~= 3  -- Default allow unless inactive
		//	end
		//end
		if IsValid(client) and !client:GetCharacter():IsCombine() and mode != 3 then
			return false
		elseif IsValid(client) and client:GetCharacter():IsCombine() and mode == 3 then
			return true
		end
		
		return true
	end
end


local meta = FindMetaTable("Entity")

function meta:IsAlerting()
	local class = self:GetClass()
	
	if class == "ix_forcefield_terminal" then
		return self:GetNetVar("isAlerting", true  )
	end
end