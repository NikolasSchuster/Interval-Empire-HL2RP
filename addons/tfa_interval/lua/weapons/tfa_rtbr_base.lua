SWEP.Base = "tfa_gun_base"
DEFINE_BASECLASS(SWEP.Base)

SWEP.Primary.Range = 16384 * 2 * 1.732050807569
SWEP.Primary.RangeFalloff = 1

SWEP.Animations = {
	["recoil1"] = {
		["type"] = TFA.Enum.ANIMATION_ACT,
		["value"] = ACT_VM_RECOIL1
	},
	["recoil2"] = {
		["type"] = TFA.Enum.ANIMATION_ACT,
		["value"] = ACT_VM_RECOIL2
	},
	["recoil3"] = {
		["type"] = TFA.Enum.ANIMATION_ACT,
		["value"] = ACT_VM_RECOIL3
	}
}

function SWEP:GetFireDelay(...)
	if self:IsCurrentlyScoped() then
		return 60 / self:GetStat("Primary.RPM_Scoped", self:GetStat("Primary.RPM"))
	end

	return BaseClass.GetFireDelay(self, ...)
end

local typev, tanim

local sp = game.SinglePlayer()

SWEP.UseRecoilAnims = true
SWEP.LastShotDelay = 0.5

function SWEP:ChooseShootAnim(ifp, ...)
	if not self:GetStat("UseRecoilAnims") or (self.BlowbackEnabled and self:GetIronSights()) then return BaseClass.ChooseShootAnim(self, ifp, ...) end

	ifp = ifp or IsFirstTimePredicted()

	if not self:VMIV() then return end

	local fired = self:GetNW2Int("ShotsFired", 0)

	if fired >= 3 then
		typev, tanim = self:ChooseAnimation("recoil3")
	elseif fired == 2 then
		typev, tanim = self:ChooseAnimation("recoil2")
	elseif fired == 1 then
		typev, tanim = self:ChooseAnimation("recoil1")
	else
		typev, tanim = self:ChooseAnimation("shoot1")
	end

	if self.LuaShellEject and (ifp or sp) then
		self:EventShell()
	end

	if typev ~= TFA.Enum.ANIMATION_SEQ then
		return self:SendViewModelAnim(tanim)
	else
		return self:SendViewModelSeq(tanim)
	end
end

function SWEP:ResetShotsCount()
	self:SetNW2Int("ShotsFired", 0)
	self:SetNW2Float("LastShotTime", 0)
end

function SWEP:IncreaseShotsCount()
	self:SetNW2Int("ShotsFired", self:GetNW2Int("ShotsFired", 0) + 1)
	self:SetNW2Float("LastShotTime", CurTime())
end

function SWEP:PrePrimaryAttack(...)
	if not self.Primary.Automatic and CurTime() - self:GetNW2Float("LastShotTime", 0) > self:GetStat("LastShotDelay") then
		if SERVER and sp then
			self:CallOnClient("ResetShotsCount")
		end

		self:ResetShotsCount()
	end

	return BaseClass.PrePrimaryAttack(self, ...)
end

function SWEP:PostPrimaryAttack(...)
	if SERVER and sp then
		self:CallOnClient("IncreaseShotsCount")
	end

	self:IncreaseShotsCount()

	return BaseClass.PostPrimaryAttack(self, ...)
end

function SWEP:Think2(...)
	local owner = self:GetOwner()

	if not owner:IsValid() or not owner:IsPlayer() then
		return BaseClass.Think2(self, ...)
	end

	if (self.Primary.Automatic and owner:KeyReleased(IN_ATTACK)) and self:GetNW2Int("ShotsFired", 0) > 0 then
		self:SetNW2Int("ShotsFired", 0)
	end

	return BaseClass.Think2(self, ...)
end

function SWEP:Deploy(...)
	self:SetNW2Int("ShotsFired", 0)

	return BaseClass.Deploy(self, ...)
end