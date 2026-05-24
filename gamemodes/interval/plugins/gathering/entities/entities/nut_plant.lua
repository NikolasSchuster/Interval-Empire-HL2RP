ENT.Type = "anim"
ENT.PrintName = "Растение зена"
ENT.Author = "DrodA"
ENT.Category = "ixScript Mining System"
ENT.Spawnable = true
ENT.AdminOnly = true

if (CLIENT) then
	function ENT:Draw()
		local mypos = self:GetPos()
		local dist = LocalPlayer():GetPos():Distance(mypos)

		if(dist < 5000) then
			self.Entity:DrawModel()
		end
	end
end

function ENT:Initialize()
	if (SERVER) then
		self:SetModel("models/jq/hlvr/props/xenpack/xen_vort_plant.mdl") --В строгом порядке изменить модель!
		self:PhysicsInit(SOLID_VPHYSICS)
		self:SetSolid(SOLID_VPHYSICS)
		self:SetMoveType(MOVETYPE_VPHYSICS)
		self:SetUseType(SIMPLE_USE)
		self:SetPersistent(false)
		self:SetNetworkedInt("condition", math.random(2, 7))
		
		local physObj = self:GetPhysicsObject()

		if (IsValid(physObj)) then
			physObj:EnableMotion(true)
			physObj:Sleep()
		end
	end
end

function ENT:OnTakeDamage(dmg) -- предметы выпадают при ударе определенным классом оружия
	local player = dmg:GetAttacker()
	local skill = player:GetCharacter():GetAttribute("wdc")
	if (skill == nil) then
		skill = 0
	end
	local chance = math.random(1, 100)
	local comore = {
		"crude_resin",
	}
	local uncore = {	
		"crude_resin",
	}
	local rarore = {
		"crude_resin"	
	}
	if( player:IsPlayer() and IsValid(player:GetActiveWeapon()) and (player:GetActiveWeapon():GetClass() == "tfa_nmrih_machete")) then
		self:EmitSound("physics/flesh/flesh_squishy_impact_hard3" .. math.random(2, 3) .. ".wav")
		if (self:GetNetworkedInt("condition") == 0) then
			player:Notify("Ресурс иссяк.")
			timer.Simple(600, function()
				self:SetNetworkedInt("condition", math.random(2, 7))
			end)
		else
			if chance < 50 then
				local equip_inv = player:GetCharacter():GetEquipInventory()
				if not equip_inv then return end

				for slotID, v in equip_inv:Iter() do
					if v.class and v.class == "ix_pickaxe" then
						v:SetData("durability",	math.Clamp(v:GetData("durability", 100) - 1, 0, 100))
						if v:GetData("durability", 100) == 0 then
							player:Notify("Инструмент пришел в негодность!")
							ix.equipment.UnEquipItem( v, player )
						end

						break
					end
				end

				return
			end
			local com = table.Random(comore)
			local unc = table.Random(uncore)
			local rar = table.Random(rarore)
			local com1 = table.Random(comore)
			local unc1 = table.Random(uncore)
			local rar1 = table.Random(rarore)
			if chance >= 65 and chance < 80 then
				player:GetCharacter():GetInv():Add(com)
				player:Notify("Вы добыли смолу.")
			elseif chance >= 90 and chance <95 then
				player:GetCharacter():GetInv():Add(unc)
				player:Notify("Вы добыли смолу.")
			elseif chance >= 97 and chance <100 then
				player:GetCharacter():GetInv():Add(rar)
				player:Notify("Вы добыли смолу.")
			elseif chance >= 100 and chance < 110 then
				player:GetCharacter():GetInv():Add(com)
				player:GetCharacter():GetInv():Add(com1)
				player:Notify("Вы добыли смолу.")
			elseif chance >= 110 and chance < 120 then
				player:GetCharacter():GetInv():Add(com)
				player:GetCharacter():GetInv():Add(unc)
				player:Notify("Вы добыли смолу.")
			elseif chance >= 120 and chance < 130 then
				player:GetCharacter():GetInv():Add(unc)
				player:GetCharacter():GetInv():Add(unc1)
				player:Notify("Вы добыли смолу.")
			elseif chance >= 130 and chance < 140 then
				player:GetCharacter():GetInv():Add(unc)
				player:GetCharacter():GetInv():Add(rar)
				player:Notify("Вы добыли смолу.")
			elseif chance >=140 and chance <= 150 then
				player:GetCharacter():GetInv():Add(rar)
				player:GetCharacter():GetInv():Add(rar1)
				player:Notify("Вы добыли смолу.")
			end
			self:SetNetworkedInt("condition", self:GetNetworkedInt("condition") - 1)
		end
	end
end