AddCSLuaFile()

ENT.Base	= "base_entity"
ENT.Type	= "anim"

game.AddParticles("particles/weapon_rtbr_flaregun.pcf")
PrecacheParticleSystem("weapon_flare")
PrecacheParticleSystem("weapon_flare_explosion")

function ENT:SetupDataTables()
	self:NetworkVar("Entity", "Thrower")
end

local GRENADE_MODEL = Model( "models/Weapons/ar2_grenade.mdl" )
local kablooie		= Sound( "RTBRExplosionEffect.Sound" )

function ENT:Initialize()
	self:SetModel( GRENADE_MODEL )

	self:SetCollisionBounds(-Vector(3, 3, 3), Vector(3, 3, 3) )
	self:SetMoveType( MOVETYPE_FLYGRAVITY )
	self:SetMoveCollide( MOVECOLLIDE_FLY_BOUNCE )
	self:SetSolid( SOLID_BBOX )
	self:SetCollisionGroup( COLLISION_GROUP_PROJECTILE )
	self:SetGravity(0.666)

	ParticleEffectAttach( "weapon_flare", PATTACH_ABSORIGIN_FOLLOW, self, 0 )
end

function ENT:Touch(entity)
	if not entity:IsSolid() then return end
	if IsValid(entity) then
		local dmg = DamageInfo()
		dmg:SetDamage(50)
		dmg:SetAttacker(self:GetOwner())
		dmg:SetInflictor(self)
		dmg:SetDamageType(DMG_BLAST)
		entity:TakeDamageInfo(dmg)
	end
	self:Detonate()
end

function ENT:Detonate()
	if CLIENT then return end

	local dmg = DamageInfo()
	dmg:SetDamage(65)
	dmg:SetInflictor(self)
	dmg:SetAttacker(self:GetOwner())
	dmg:SetDamageType( bit.bor(DMG_BLAST, DMG_BURN) )

	util.BlastDamageInfo(dmg, self:GetPos(), 250)

	self:CreateFire(self:GetPos())

	ParticleEffect("weapon_flare_explosion", self:GetPos(), Angle())

	for i=1, 15 do
		local firepos = self:GenerateRandomCircle(self:GetPos())

		local tr = util.TraceLine({
			start = self:GetPos(),
			endpos = firepos,
			mask = MASK_SHOT,
			collisiongroup = COLLISION_GROUP_NONE,
			filter = self,
		})

		if not tr.Hit then
			self:CreateFire(firepos)
		end
	end

	util.ScreenShake(self:GetPos(), 25, 150, 1, 750, true)
	self:SetSolid( SOLID_NONE )
	util.Decal( "Scorch", self:GetPos(), self:GetPos() + self:GetVelocity():GetNormalized() * 32 )

	self:EmitSound(kablooie)
	self:Remove()
end

function ENT:GenerateRandomCircle(pos)
	local a = math.random() * 2 * 3.1415
	local r = 50 * math.sqrt(math.random())
	local x = r * math.cos(a)
	local y = r * math.sin(a)
	return Vector(pos.x + x, pos.y + y, pos.z)
end

local v = Vector(0, 0, 24)
function ENT:CreateFire(pos)
	local tr = util.TraceLine({
		start = pos,
		endpos = pos - v,
		mask = MASK_SOLID,
		collisiongroup = COLLISION_GROUP_NONE,
		filter = self,
	})

	if tr.AllSolid or tr.StartSolid or not tr.Hit then return end

	local fire = ents.Create("rtbr_flarefire")
	fire:SetPos(tr.HitPos + vector_up)
	fire:SetOwner(self:GetOwner())
	fire:Spawn()
end
