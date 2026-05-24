AddCSLuaFile()

ENT.Base	= "base_anim"
ENT.Type	= "anim"

ENT.Model	= Model("models/items/boxmrounds.mdl")

function ENT:Initialize()
	self:SetModel( self.Model )

	self:SetMoveType( MOVETYPE_FLYGRAVITY )
	self:SetSolid( SOLID_BBOX )
	self:AddEFlags( EFL_NO_ROTORWASH_PUSH )
	self:SetCollisionGroup( COLLISION_GROUP_WEAPON )
	if SERVER then
		self:PhysicsInit( SOLID_VPHYSICS )
		self:SetTrigger( true )
		self:SetUseType( SIMPLE_USE )
	end
	self:UseTriggerBounds( true, 24 )
end

function ENT:Draw()
	self:DrawModel()
end

function ENT:Touch(other)
	-- vehicle drivers can just pick shit up lol
	if other:IsVehicle() then
		other = other:GetPassenger(0)
	end

	-- ignore non-players
	if not other:IsPlayer() then return end

	if not self:ItemCanBeTouchedByPlayer(other) then return end

	if self:MyTouch(other) then
		self:Remove()
	end
end

function ENT:MyTouch(ply)
	ErrorNoHalt( "rtbr item hasn't overridden MyTouch !!!! bad touch!! !!!! fix this !!!!!!!!!!!!!!!!!!!!!!" )
	return true
end

function ENT:Use(activator, caller, useType, value)
	if activator:IsPlayer() then
		activator:PickupObject(self)
	end
end

function ENT:ItemCanBeTouchedByPlayer(ply)
	if ply:InVehicle() then
		return true
	end

	local selfpos = self:WorldSpaceCenter()
	local phys = self:GetPhysicsObject()
	if phys then
		selfpos = phys:GetPos()
	end

	local tr = util.TraceLine( {
		start = selfpos,
		endpos = ply:EyePos(),
		mask = MASK_SOLID,
		collisiongroup = COLLISION_GROUP_PLAYER_MOVEMENT,
		filter = {self, ply},
	})

	if tr.Fraction < 1.0 then
		return false
	end

	return true
end
