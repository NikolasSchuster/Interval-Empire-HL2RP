AddCSLuaFile()

ENT.Base	= "base_entity"
ENT.Type	= "anim"

game.AddParticles("particles/weapon_rtbr_flaregun.pcf")
PrecacheParticleSystem("weapon_flare_fire")

function ENT:SetupDataTables()
	self:NetworkVar("Float", "DieTime")
end

function ENT:Initialize()
	self:SetSolid( SOLID_NONE )
	self:DrawShadow( false )

	self:SetDieTime(CurTime() + math.random(25, 30))

	ParticleEffectAttach( "weapon_flare_fire", PATTACH_ABSORIGIN_FOLLOW, self, 0 )
end

function ENT:Think()
	if CLIENT then return end

	if CurTime() >= self:GetDieTime() then
		self:StopParticles()
		self:Remove()
		return
	end

	local mins, maxs
	mins = self:GetPos() - Vector(20, 20, 20)
	maxs = self:GetPos() + Vector(20, 20, 20)

	local blah = ents.FindInBox(mins, maxs)
	local dmg = DamageInfo()
	dmg:SetDamage(3)
	dmg:SetDamageType(DMG_BURN)
	dmg:SetAttacker(self:GetOwner())
	dmg:SetInflictor(self)

	for i=1, #blah do
		local e = blah[i]
		if e:GetClass() ~= "rtbr_flarefire" then
			local tr = util.TraceLine({start = self:GetPos(), endpos = e:GetPos(), mask = MASK_FIRE_SOLID, filter = e, collisiongroup = COLLISION_GROUP_NONE})
			if not tr.Hit then
				e:TakeDamageInfo(dmg)
			end
		end
	end

	self:NextThink(CurTime() + 1.0)
	return true
end
