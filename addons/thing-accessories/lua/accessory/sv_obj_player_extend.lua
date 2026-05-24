local meta = FindMetaTable("Player")

function meta:SH_AddAccessory(id)
	if (!self.SH_AccessoryInfo or self:SH_HasAccessory(id)) then
		return false
	end

	local acc = SH_ACC:GetAccessory(id)
	if (!acc) then
		return false
	end

	self.SH_AccessoryInfo.inventory[id] = true
	self:SH_SaveAccessoryInfo(true)

	return true
end

function meta:SH_RemoveAccessory(id)
	if (!self.SH_AccessoryInfo or !self:SH_HasAccessory(id)) then
		return false
	end

	if (self:SH_HasAccessoryEquipped(id)) then
		self:SH_UnequipAccessory(id)
	end

	self.SH_AccessoryInfo.inventory[id] = nil
	self:SH_SaveAccessoryInfo(true)

	return true
end

function meta:SH_EquipAccessory(id, noCheck, noSave)
	local canEquip = not (self:SH_HasAccessory(id) or self:SH_HasAccessoryItem(id)) or not self:SH_HasAccessoryEquipped(id)

	local acc = SH_ACC:GetAccessory(id)
	if (!acc) then
		return false
	end

	local character = self:GetCharacter() 
	if character then
		local inventory = character:GetInventory()
		
		for k, v in pairs(inventory:GetItems()) do
			if not v.outfitCategory then continue end

			if v:GetData("equip", false) == true and SH_ACC.OutfitCategories[v.outfitCategory] == acc.slots and v.accessory ~= id then
				canEquip = false
				
				break
			end
		end

		if canEquip == true then
			for k, v in pairs(inventory:GetItems()) do
				if v.closeable and v:GetData("equip", false) == true and acc.slots == SH_SLOT_EYES and v:GetData("closed", nil) then
					canEquip = false
					
					break
				end
			end
		end
	end

	if noCheck then canEquip = true end
	if not canEquip then return false end

	self.SH_AccessoryInfo.equipped[id] = true

	if not noSave then
		self:SH_SaveAccessoryInfo(nil, true)
	end

	self.SH_WornModels[acc.mdl] = true

	net.Start("SH_ACC_EQUIP")
		net.WriteEntity(self)
		net.WriteString(id)
		net.WriteBool(true)
	net.Broadcast()

	return true
end

local function SpitCigarette(ply)
    if not IsValid(ply) or not ply:Alive() then return end
    
	local cigarette = ply:HasCigarette()
	local acc = SH_ACC:GetAccessory(cigarette)

	if not ply:GetNetVar("smoking", nil) and cigarette then
		
		-- if acc.item then
		-- 	ply:GetCharacter():GetInventory():Add(acc.item, 1)
		-- end

		return
	end
    
    local startPos = ply:EyePos()
    local startAng = ply:EyeAngles()
	startAng:RotateAroundAxis(startAng:Right(), -90)
    
    local prop = ents.Create("prop_physics")
    prop:SetModel(acc.mdl or "models/cigarette.mdl")
    
    prop:SetPos(startPos - Vector(0, 0, 1))
    prop:SetAngles(startAng)
    prop:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
    prop:Spawn()
    
    local velocity = startAng:Up() * 100
	if prop and prop:GetPhysicsObject() and IsValid(prop:GetPhysicsObject()) then
   		prop:GetPhysicsObject():SetVelocity(velocity)
	end
    
    timer.Simple(20, function()
        if IsValid(prop) then
            prop:Remove()
        end
    end)

	ply:SetNetVar("smoking", nil)

	if timer.Exists("ixCigarette." .. ply:SteamID64()) then
		timer.Remove("ixCigarette." .. ply:SteamID64())
	end
end

function meta:SH_UnequipAccessory(id, noSave)
	if (!self.SH_AccessoryInfo or !self:SH_HasAccessoryEquipped(id)) then
		return false
	end

	-- local character = self:GetCharacter()
	-- if character then
	-- 	local inventory = character:GetInventory()
	-- 	local items = inventory:GetItems()

	-- 	for k, v in pairs(items) do
	-- 		if v.accessory and v.accessory == id then
	-- 			return false
	-- 		end
	-- 	end
	-- end

	local acc = SH_ACC:GetAccessory(id)
	if (acc) then
		self.SH_WornModels[acc.mdl] = nil

		if acc.isCigarette then
			SpitCigarette(self)
		end	
	end

	self.SH_AccessoryInfo.equipped[id] = nil

	if not noSave then
		self:SH_SaveAccessoryInfo(nil, true)
	end

	net.Start("SH_ACC_EQUIP")
		net.WriteEntity(self)
		net.WriteString(id)
		net.WriteBool(false)
	net.Broadcast()

	return true
end

function meta:SH_SyncInventory()
	if (!self.SH_AccessoryInfo) then
		return false
	end

	net.Start("SH_ACC_INV")
		net.WriteUInt(table.Count(self.SH_AccessoryInfo.inventory), 32)

		for id in pairs (self.SH_AccessoryInfo.inventory) do
			net.WriteString(id)
		end
	net.Send(self)
end

function meta:SH_SyncEquippedAccessories(target)
	if (!self.SH_AccessoryInfo) then
		return false
	end

	net.Start("SH_ACC_EQUIPS")
		net.WriteEntity(self)

		net.WriteUInt(table.Count(self.SH_AccessoryInfo.equipped), 16)
		for id in pairs (self.SH_AccessoryInfo.equipped) do
			net.WriteString(id)
		end
	net.Send(target or player.GetAll())
end

function meta:SH_SyncAdjustment(mdl, pos, ang, siz, target)
	local emptypos = pos.x == 0 and pos.y == 0 and pos.z == 0
	local emptyang = ang.x == 0 and ang.y == 0 and ang.z == 0
	local emptysiz = siz.x == 1 and siz.y == 1 and siz.z == 1

	local tosend = 0
	if (!emptypos) then tosend = tosend + 1 end
	if (!emptyang) then tosend = tosend + 2 end
	if (!emptysiz) then tosend = tosend + 4 end

	net.Start("SH_ACC_ADJUST")
		net.WriteEntity(self)
		net.WriteString(mdl)

		net.WriteUInt(tosend, 8)
		if (!emptypos) then net.WriteVector(pos) end
		if (!emptyang) then net.WriteAngle(ang) end
		if (!emptysiz) then net.WriteVector(siz) end
	if (target) then
		net.Send(target)
	else
		net.SendOmit(self)
	end
end

local function concatkeys(t, s)
	local tb = {}
	for k in pairs (t) do
		table.insert(tb, k)
	end

	return table.concat(tb, s)
end

function meta:SH_SaveAccessoryInfo(inv, eqq)
	if (!inv and !eqq) then
		inv = true
		eqq = true
	end

	SH_ACC:BeginCommit()
		if (inv) then
			SH_ACC:Query("UPDATE :db SET inventory = :inventory WHERE id = :id", {inventory = concatkeys(self.SH_AccessoryInfo.inventory, "|"), id = self})
		end
		if (eqq) then
			SH_ACC:Query("UPDATE :db SET equipped = :equipped WHERE id = :id", {equipped = concatkeys(self.SH_AccessoryInfo.equipped, "|"), id = self})
		end
	SH_ACC:FinishCommit()
end

function meta:SH_AccNotify(acc, text, duration)
	if (istable(text)) then
		text = string.format(text[1], unpack(text, 2))
	end

	if (acc and istable(acc)) then
		acc = acc.id
	end

	duration = duration or 0

	self:Notify(text)
end

-- DarkRP 2.4.3 compatibility
function SH_ACC.AddMoney(ply, i)
	i = math.Round(i)
	
	ply:GiveDonateFunds(i, "P: Buy Accessories", function()
		ply:Notify("Завершена транкзация на " .. i .. " донатных жетонов")
	end)

	return false
end

-- Prevent bad positions
hook.Add("PlayerModelChanged", "teststststst", function(client, mdl)
    local accInfo = client.SH_AccessoryInfo
    if not accInfo or not istable(accInfo) then return end
    if not istable(accInfo.equipped) or table.IsEmpty(accInfo.equipped) then return end

    for id, _ in pairs(accInfo.equipped) do
        client:SH_UnequipAccessory(id)

        timer.Simple(0.25, function()
            if IsValid(client) then
                client:SH_EquipAccessory(id)
            end
        end)
    end
end)