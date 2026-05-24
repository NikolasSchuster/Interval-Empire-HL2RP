AddCSLuaFile()

local rtbr_steambow_selfdmg

if engine.ActiveGamemode() == "terrortown" then
	rtbr_steambow_selfdmg = CreateConVar("rtbr_steambow_selfdmg", "1", FCVAR_NOTIFY)
else
	rtbr_steambow_selfdmg = CreateConVar("rtbr_steambow_selfdmg", "0", FCVAR_NOTIFY)
end

game.AddParticles("particles/weapon_rtbr_steambow.pcf")
PrecacheParticleSystem( "weapon_steambow_bolt_steam" )
PrecacheParticleSystem( "weapon_steambow_bolt_trail" )
PrecacheParticleSystem( "weapon_steambow_bolt_impact1" )
PrecacheParticleSystem( "weapon_steambow_bolt_impact2" )
PrecacheParticleSystem( "weapon_steambow_bolt_impact3" )
PrecacheParticleSystem( "weapon_steambow_bolt_aoe1" )
PrecacheParticleSystem( "weapon_steambow_bolt_aoe2" )
PrecacheParticleSystem( "weapon_steambow_bolt_aoe3" )

ENT.Base	= "base_anim"
ENT.Type	= "anim"
ENT.PhysicsSolidMask = bit.band(MASK_SHOT_HULL, bit.bnot(CONTENTS_GRATE))

local impactfx = {
	"weapon_steambow_bolt_impact1",
	"weapon_steambow_bolt_impact2",
	"weapon_steambow_bolt_impact3",
}
local aoefx = {
	"weapon_steambow_bolt_aoe1",
	"weapon_steambow_bolt_aoe2",
	"weapon_steambow_bolt_aoe3",
}

local size = Vector(.3, .3, .3)

function ENT:SetupDataTables()
	self:NetworkVar("Int", "ChargeLevel")
	self:NetworkVar("Bool", "Discharging")
	self:NetworkVar("Float", "ElecStartTime")
	self:NetworkVar("Entity", "AttachedEntity")
	if SERVER then
		self:SetDischarging(false)
		self:SetAttachedEntity(NULL)
	end
end

function ENT:Initialize()
	self:SetModel("models/weapons/steambow/crossbow_bolt.mdl")
	self:SetMoveType( MOVETYPE_FLYGRAVITY )
	self:SetMoveCollide( MOVECOLLIDE_FLY_CUSTOM )
	self:SetSolid( SOLID_BBOX )
	self:SetSolidFlags(FSOLID_NOT_STANDABLE)
	self:SetCollisionBounds(-size, size)
	self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)

	local trailfx = "weapon_steambow_bolt_steam"
	if self:GetChargeLevel() > 0 then
		self:SetGravity(0.5)
		trailfx = "weapon_steambow_bolt_trail"
	else
		self:SetGravity(0.025)
	end
	if SERVER or (CLIENT and not game.SinglePlayer()) then
		ParticleEffectAttach(trailfx, PATTACH_ABSORIGIN_FOLLOW, self, -1)
	end

	self:Think()
end

function ENT:Touch(other)
	if not other:IsSolid() then return end

	local tr = self:GetTouchTrace()
	local vec = self:GetVelocity():GetNormalized()

	if tr.HitSky then
		self:Remove()
		return
	end

	if tr.HitWorld then
		self:EmitSound( "Weapon_Crossbow.BoltHitWorld" )

		local ef = EffectData()
		ef:SetOrigin(tr.HitPos)
		ef:SetNormal(tr.HitNormal)
		ef:SetMagnitude(1.5)
		ef:SetScale(1)
		ef:SetRadius(1)
		util.Effect("ElectricSpark", ef)

		local dot = tr.HitNormal:Dot(-vec)
		local speed = self:GetVelocity():Length()
		if dot < 0.5 and self:GetChargeLevel() == 0 and speed > 100 then
			local reflect = 2.0 * tr.HitNormal * dot + vec
			self:SetLocalVelocity(reflect * speed * 0.75)
			self:SetAngles(reflect:Angle())
			self:SetGravity(1)
		else
			self:StopParticles()
			self:UtilImpactTrace(tr)
			if self:GetChargeLevel() == 0 then
				self:Remove()
			end
		end
	else
		local dmg = DamageInfo()

		dmg:SetDamage(100)
		dmg:SetDamageType(DMG_NEVERGIB)
		dmg:SetDamageForce(vec * dmg:GetDamage() * 0.7 * 75 * 4)
		dmg:SetDamagePosition(tr.HitPos)
		dmg:SetAttacker(self:GetOwner() )
		dmg:SetInflictor(self)

		if self:GetChargeLevel() > 0 then
			dmg:ScaleDamage(0.1)
		end

		other:DispatchTraceAttack(dmg, tr)

		self:UtilImpactTrace(tr)

		if other:GetCollisionGroup() == COLLISION_GROUP_BREAKABLE_GLASS then
			return
		end
		if other:Health() <= 0 and tr.MatType == MAT_GLASS then
			return
		end

		self:SetVelocity(vector_origin)
		self:EmitSound( "Weapon_Crossbow.BoltHitBody" )

		if self:GetChargeLevel() == 0 then
			self:Remove()
		end
	end

	if self:GetChargeLevel() > 0 then
		ParticleEffect(impactfx[self:GetChargeLevel()], self:GetPos(), angle_zero)
		self:SetDischarging(true)
		self:SetElecStartTime(CurTime())
		self:SetMoveType(MOVETYPE_NONE)
		self:AddEffects(EF_NODRAW)
		self:SetAttachedEntity(other)
		if not other:IsWorld() then
			self:SetPos(other:WorldSpaceCenter())
		end
		self.Think = self.DischargeThink
		self.Touch = nil
		self:AoE()
	end
end

function ENT:Draw()
	self:DrawModel()
end

function ENT:Think()
	if CLIENT then return end
	--[[
	if self:WaterLevel() > 0 then
		local pos = self:GetPos()

		local tr = util.TraceLine({
			start = pos + vector_up * 256,
			endpos = pos,
			mask = MASK_WATER,
		})

		-- TODO: *why* isn't this working properly??
		--effects.BubbleTrail( pos - vel * 0.1, pos, 5, tr.HitPos.z)
	end]]--

	self:NextThink(CurTime() + 0.05)
	return true
end

function ENT:DischargeThink()
	if CLIENT then return end

	if CurTime() - self:GetElecStartTime() > 2.5 then
		self:Remove()
		return
	end

	if not self.Blast then
		self.Blast = true
		self:NextThink(CurTime() + 0.25)
		return true
	end

	local ent = self:GetAttachedEntity()

	if (not IsValid(ent) and not ent:IsWorld() ) or (ent:IsNPC() and ent:Health() <= 0) or (ent:IsPlayer() and not ent:Alive()) then
		local down = self:GetPos()
		down.z = down.z - 32768
		local tr = util.TraceLine({
			start = self:GetPos(),
			endpos = down,
			mask = MASK_SOLID_BRUSHONLY,
			collisiongroup = COLLISION_GROUP_NONE,
		})
		self:SetPos(tr.HitPos)
	elseif not ent:IsWorld() then
		self:SetPos(ent:WorldSpaceCenter())
	end


	self:AoE()

	self:NextThink(CurTime()+0.5)
	return true
end

function ENT:AoE()
	local chargelvl = self:GetChargeLevel()
	local damage = 5 * chargelvl
	local radius = 64 + 64 * chargelvl

	local dmg = DamageInfo()
	dmg:SetDamage(damage)
	dmg:SetDamageType(DMG_SHOCK)
	dmg:SetDamagePosition(self:GetPos())
	dmg:SetAttacker(self:GetOwner())
	dmg:SetInflictor(self)

	local bwah = ents.FindInSphere(self:GetPos(), radius)
	for i=1, #bwah do
		if bwah[i] ~= self:GetOwner() or rtbr_steambow_selfdmg:GetBool() then
			bwah[i]:TakeDamageInfo(dmg)
		end
	end

	self:EmitSound("Crossbow_Bolt.ElectricPulse")
	ParticleEffect(aoefx[self:GetChargeLevel()], self:GetPos(), angle_zero)
end

function ENT:UtilImpactTrace(tr)
	if not tr.Hit or tr.HitSky then return end
	local ef = EffectData()
	ef:SetStart(tr.StartPos)
	ef:SetOrigin(tr.HitPos)
	ef:SetEntity(tr.Entity)
	ef:SetNormal(tr.HitNormal)
	ef:SetSurfaceProp(tr.SurfaceProps)

	util.Effect("Impact", ef)
end
