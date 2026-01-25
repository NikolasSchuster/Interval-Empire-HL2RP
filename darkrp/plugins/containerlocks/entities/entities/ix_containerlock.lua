
AddCSLuaFile()

ENT.Type = "anim"
ENT.PrintName = "Container Lock"
ENT.Category = "HL2 RP"
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.PhysgunDisable = true
ENT.bNoPersist = true
ENT.LockHealth = 200

if (SERVER) then
	function ENT:Initialize()
		self:SetModel("models/willardnetworks/misc/prison_padlock001a.mdl")
		self:SetSolid(SOLID_VPHYSICS)
		self:SetMoveType(MOVETYPE_VPHYSICS)
		self:PhysicsInit( SOLID_VPHYSICS )
		self:DrawShadow(false)

		local physics = self:GetPhysicsObject()
		physics:EnableMotion(false)
		physics:Sleep()
		
		self:PrecacheGibs()
	end
		
	function ENT:OnTakeDamage( dmginfo )
	
		-- Make sure we're not already applying damage a second time
		-- This prevents infinite loops
		if ( !self.m_bApplyingDamage ) then
			self.m_bApplyingDamage = true
			self:TakeDamageInfo( dmginfo )
			
			dmginfo:SetDamage(10)
			
			if (self.LockHealth <= 0) then return end -- If the lock health is already zero or below it - do nothing - prevent errors
		 
			self.LockHealth = self.LockHealth - dmginfo:GetDamage() -- Reduce the amount of damage took from lock health
			if (self.LockHealth <= 0) then -- If lock health variable is zero or below it
				self:EmitSound("physics/metal/metal_box_break1.wav")
				self:SetParentUnlocked()
				
				self:GibBreakClient(self:GetForward() * 200)
				self:Remove()
			end
			
			self.m_bApplyingDamage = false
		end
	end
	
	function ENT:SetParentUnlocked()
		if self:GetParent() then
			self:GetParent():SetLocked(false)
			self:GetParent().password = nil
		end
	end
end
