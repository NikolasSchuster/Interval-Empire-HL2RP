ITEM.base = "base_equippable"
ITEM.name = "Weapon"
ITEM.description = "A Weapon."
ITEM.category = "Weapons"
ITEM.model = "models/weapons/w_pistol.mdl"
ITEM.class = "weapon_pistol"
ITEM.width = 1
ITEM.height = 1
ITEM.isWeapon = true
ITEM.isGrenade = false
ITEM.useSound = "items/ammo_pickup.wav"
ITEM.bDropOnDeath = true

ITEM.equip_slot = "weapon_primary"

if (CLIENT) then
	function ITEM:PaintOver(item, w, h)
		if item.equip_slot_id ~= nil then
			surface.SetDrawColor(110, 255, 110, 100)
			surface.DrawRect(w - 14, h - 14, 8, 8)
		end
	end

	function ITEM:PopulateTooltip(tooltip)
		if self.equip_slot_id ~= nil then
			local name = tooltip:GetRow("name")
			name:SetBackgroundColor(derma.GetColor("Success", tooltip))
		end
	end
end

function ITEM:WearPAC(client)
	if (ix.pac and self.pacData) then
		client:AddPart(self.uniqueID, self)
	end
end

function ITEM:RemovePAC(client)
	if (ix.pac and self.pacData) then
		client:RemovePart(self.uniqueID)
	end
end

if SERVER then
	function ITEM:Equip(client, bNoSelect, bNoSound)
		if (client:HasWeapon(self.class)) then
			client:StripWeapon(self.class)
		end

		local weapon = client:Give(self.class, !self.isGrenade)

		if (IsValid(weapon)) then
			local ammoType = weapon:GetPrimaryAmmoType()

			if (!bNoSelect) then
				client:SelectWeapon(weapon:GetClass())
			end

			if (!bNoSound) then
				client:EmitSound(self.useSound, 80)
			end

			-- Remove default given ammo.
			if (client:GetAmmoCount(ammoType) == weapon:Clip1() and self:GetData("ammo", 0) == 0) then
				client:RemoveAmmo(weapon:Clip1(), ammoType)
			end

			-- assume that a weapon with -1 clip1 and clip2 would be a throwable (i.e hl2 grenade)
			-- TODO: figure out if this interferes with any other weapons
			if (weapon:GetMaxClip1() == -1 and weapon:GetMaxClip2() == -1 and client:GetAmmoCount(ammoType) == 0) then
				client:SetAmmo(1, ammoType)
			end

			if (self.isGrenade) then
				weapon:SetClip1(1)
				client:SetAmmo(0, ammoType)
			else
				weapon:SetClip1(self:GetData("ammo", 0))
			end

			weapon.ixItem = self

			if (self.OnEquipWeapon) then
				self:OnEquipWeapon(client, weapon)
			end
		else
			print(Format("[Helix] Cannot equip weapon - %s does not exist!", self.class))
		end
	end

	function ITEM:Unequip(client, bPlaySound, bRemoveItem)
		local weapon = client:GetWeapon(self.class)

		if weapon:IsValid() then
			weapon.ixItem = nil

			self:SetData("ammo", weapon:Clip1())
			client:StripWeapon(self.class)
		end

		if (bPlaySound) then
			client:EmitSound(self.useSound, 80)
		end

		self:RemovePAC(client)

		if (self.OnUnequipWeapon) then
			self:OnUnequipWeapon(client, weapon)
		end

		if (bRemoveItem) then
			ix.equipment.RemoveItem( self, client )
		end
	end
end

function ITEM:OnLoadout()
	if self.equip_slot_id ~= nil then
		local client = self.player
		if client and client:IsValid() then
			local weapon = client:Give(self.class, true)

			if (IsValid(weapon)) then
				client:RemoveAmmo(weapon:Clip1(), weapon:GetPrimaryAmmoType())

				weapon.ixItem = self
				weapon:SetClip1(self:GetData("ammo", 0))

				if (self.OnEquipWeapon) then
					self:OnEquipWeapon(client, weapon)
				end
			else
				print(Format("[Helix] Cannot give weapon - %s does not exist!", self.class))
			end
		end
	end
end

function ITEM:OnSave()
	if not self.equip_slot_id then return end
	if not self.player then return end
	
	local weapon = self.player:GetWeapon(self.class)

	if (IsValid(weapon) and weapon.ixItem == self) then
		self:SetData("ammo", weapon:Clip1())
	end
end

function ITEM:OnRegistered()
	self.functions.drop = {
		icon = CLIENT and "icon16/world.png",

		OnRun = SERVER and function(item)
			local client = item.player
			local bSuccess = false
			local error_string

			if item.equip_slot_id ~= nil then
				bSuccess = ix.equipment.DropItem( item, client )
			else
				bSuccess, error_string = item:Transfer(nil, nil, nil, client)

				if (!bSuccess and isstring(error_string)) then
					client:NotifyLocalized(error_string)
					return false
				end
			end

			if bSuccess then
				client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
			end

			return false
		end,

		OnCanRun = function(item)
			return !IsValid(item.entity) and !item.noDrop
		end
	}
end

-- hook.Add("PlayerDeath", "ixStripClip", function(client)
	-- local inv = client:GetEquipInventory()
	-- if not inv then return end

	-- for slotID, item in inv:Iter() do
		-- if item.isWeapon then
			-- item:SetData("ammo", nil)

			-- if item.pacData then
				-- item:RemovePAC(client)
			-- end
		-- end
	-- end
-- end)

hook.Add("EntityRemoved", "ixRemoveGrenade", function(entity)
	if (entity:GetClass() == "weapon_frag") then
		local client = entity:GetOwner()

		if (IsValid(client) and client:IsPlayer() and client:GetCharacter()) then
			local ammoName = game.GetAmmoName(entity:GetPrimaryAmmoType())

			if (isstring(ammoName) and ammoName:lower() == "grenade" and client:GetAmmoCount(ammoName) < 1
			and entity.ixItem and entity.ixItem.Unequip) then
				entity.ixItem:Unequip(client, false, true)
			end
		end
	end
end)
