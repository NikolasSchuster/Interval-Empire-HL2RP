ENT.Type = "point"

ENT.damage = 0

ENT.VelocityAir = 2500
ENT.VelocityWater = 1500

function ENT:Initialize()
	local bolt = ents.Create("crossbow_bolt")

	bolt:SetPos(self:GetPos())
	bolt:SetAngles(self:GetAngles())
	bolt:SetOwner(self:GetOwner())

	-- https://github.com/Facepunch/garrysmod-requests/issues/1307#issuecomment-514264312
	bolt:Fire("SetDamage", self.damage)

	bolt:Spawn()
	bolt:Activate()

	bolt:SetVelocity(self:GetAngles():Forward() * (self:GetOwner():WaterLevel() == 3 and self.VelocityWater or self.VelocityAir))

	SafeRemoveEntity(self)
end
