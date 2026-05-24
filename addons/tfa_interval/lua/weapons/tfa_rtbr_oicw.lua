list.Set( "ContentCategoryIcons", "TFA Interval | Автоматы", "models/12.png" )
SWEP.Base = "tfa_rtbr_base"
SWEP.Category = "TFA Interval | Автоматы"
SWEP.Spawnable = true
SWEP.DrawCrosshair = true
SWEP.PrintName = "XM29 OICW"
SWEP.Slot = 2
SWEP.SlotPos = 5
SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true
SWEP.Weight = 5
SWEP.Type = "Assault Rifle"

SWEP.AmmoTypeStrings = {
	["ar2"] = "5.56x45mm"
}

SWEP.Primary.Sound = "Weapon_OICW.Fire"
SWEP.Primary.Sound_World = "Weapon_OICW.NPC_Fire"
SWEP.Primary.Damage = 20
SWEP.Primary.Automatic = true
SWEP.Primary.RPM = 600
SWEP.Primary.RPM_Scoped = 400

SWEP.MoveSpeed = 0.60
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.60

SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = 30
SWEP.Primary.Ammo = "smg1"

SWEP.IronInSound = "Weapon_AR2.Special1"
SWEP.IronOutSound = "Weapon_AR2.Special2"

SWEP.Secondary.Sound = "Weapon_OICW.Fire_Alt"

SWEP.Secondary.Ammo = "SMG1_Grenade"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = 0
SWEP.Secondary.Damage = 100
SWEP.Secondary.AmmoConsumption = 1

SWEP.Secondary.Velocity = 1000
SWEP.Secondary.Projectile = "grenade_ar2"

SWEP.DisableChambering = true

SWEP.Primary.Spread = 0.003 * TFA.DegreesToAccuracy
SWEP.Primary.IronAccuracy = 0.003 * TFA.DegreesToAccuracy

SWEP.Primary.KickUp = 0.8
SWEP.Primary.KickDown = 0.0
SWEP.Primary.KickHorizontal = 0.3

SWEP.ViewModel = "models/Weapons/OICW/c_oicw.mdl"
SWEP.ViewModelFOV = 54
SWEP.UseHands = true

SWEP.WorldModel = "models/Weapons/OICW/w_oicw.mdl"
SWEP.HoldType = "ar2"

SWEP.IronSightsPos = Vector(-5.9, 0, 2.5)
SWEP.IronSightsAng = Vector(1, 0, 0)
SWEP.Secondary.IronFOV = 45

SWEP.Scoped = true
SWEP.ScopeOverlayThreshold = 0.75
SWEP.ScopeScale = 0.65
SWEP.ReticleScale = 1.05
SWEP.Secondary.UseGreenDuplex = true
SWEP.IronRecoilMultiplier	= 0.7


SWEP.RunSightsPos = Vector(6, 0, -2)
SWEP.RunSightsAng = Vector(0.5, 45, -5)

SWEP.MuzzleAttachment = "muzzle"
SWEP.ShellAttachment = "1"
SWEP.LuaShellEject = true

SWEP.ViewModelBoneMods = {
	["OICWMagazine"] = { pos = Vector(0, 0, 0), angle = Angle(0, 0, -60), scale = Vector(1, 1, 1) }
}

DEFINE_BASECLASS(SWEP.Base)

local VALVE_RAND_MAX = 0x7fff

local function rand()
	return math.random(0, VALVE_RAND_MAX)
end

local function RandomAngle(minVal, maxVal)
	local x = minVal + (rand() / VALVE_RAND_MAX) * (maxVal - minVal)
	local y = minVal + (rand() / VALVE_RAND_MAX) * (maxVal - minVal)
	local z = minVal + (rand() / VALVE_RAND_MAX) * (maxVal - minVal)

	return Angle(x, y, z)
end

function SWEP:CanSecondaryAttack()
	if self:GetSprinting() and not self:GetStat("AllowSprintAttack", false) then return false end

	local stat = self:GetStatus()

	return (TFA.Enum.ReadyStatus[stat] or stat == TFA.Enum.STATUS_RELOADING) and CurTime() >= self:GetNextSecondaryFire()
end

function SWEP:AltAttack()
	if not self:CanSecondaryAttack() then return end

	local owner = self:GetOwner()
	if not IsValid(owner) or not owner:IsPlayer() then return end

	if self:Ammo2() <= 0 or owner:WaterLevel() == 3 then
		self:EmitSoundNet("Weapon_SMG1.Empty")
		self:SetNextSecondaryFire(CurTime() + 0.5)

		return
	end

	self:EmitSoundNet(self:GetStat("Secondary.Sound"))

	if SERVER then
		local vecSrc = owner:GetShootPos()
		local vecThrow = owner:GetAimVector()

		local pGrenade = ents.Create(self:GetStat("Secondary.Projectile"))

		pGrenade:SetNoDraw(true)

		timer.Simple(0.05, function()
			if IsValid(pGrenade) then
				pGrenade:SetNoDraw(false)
			end
		end)

		pGrenade:SetOwner(owner)
		pGrenade:SetPos(vecSrc)
		pGrenade:SetAngles(vecThrow:Angle())
		pGrenade:Spawn()

		pGrenade:SetVelocity(vecThrow * self:GetStat("Secondary.Velocity"))

		pGrenade:SetLocalAngularVelocity(RandomAngle(-400, 400))

		pGrenade:SetMoveType(MOVETYPE_FLYGRAVITY)
		pGrenade:SetMoveCollide(MOVECOLLIDE_FLY_BOUNCE)

		pGrenade:SetSaveValue("m_hThrower", owner)
		pGrenade:SetSaveValue("m_hOriginalThrower", owner)
		pGrenade:SetSaveValue("m_flDamage", self:GetStat("Secondary.Damage"))
	end

	local typev, tanim = self:ChooseAnimation("shoot2")

	if typev ~= TFA.Enum.ANIMATION_SEQ then
		self:SendViewModelAnim(tanim)
	else
		self:SendViewModelSeq(tanim)
	end

	owner:SetAnimation(PLAYER_ATTACK1)

	owner:RemoveAmmo(self:GetStat("Secondary.AmmoConsumption"), self:GetStat("Secondary.Ammo"))

	self:SetNextPrimaryFire(CurTime() + 0.5)
	self:SetNextSecondaryFire(CurTime() + 1)

	self:SetStatus(TFA.GetStatus("shooting"))
	self:SetStatusEnd(self:GetNextPrimaryFire())

	self:Recoil(0x1f, true)
end

sound.Add({
	name = "Weapon_OICW.Fire",
	channel = CHAN_STATIC,
	volume = 0.8,
	level = 80,
	pitch = {97, 103},
	sound = {
		"weapon/oicw/oicw_fire_player_01.wav",
		"weapon/oicw/oicw_fire_player_02.wav",
		"weapon/oicw/oicw_fire_player_03.wav",
		"weapon/oicw/oicw_fire_player_04.wav",
		"weapon/oicw/oicw_fire_player_05.wav",
		"weapon/oicw/oicw_fire_player_06.wav",
		"weapon/oicw/oicw_fire_player_07.wav",
		"weapon/oicw/oicw_fire_player_08.wav",
		"weapon/oicw/oicw_fire_player_09.wav",
		"weapon/oicw/oicw_fire_player_10.wav",
		"weapon/oicw/oicw_fire_player_11.wav",
		"weapon/oicw/oicw_fire_player_12.wav"
	}
})
sound.Add({
	name = "Weapon_OICW.Fire_Alt",
	channel = CHAN_STATIC,
	volume = 0.8,
	level = 80,
	pitch = {97, 103},
	sound = {
		"weapon/oicw/oicw_20mm_fire1.wav",
		"weapon/oicw/oicw_20mm_fire2.wav",
		"weapon/oicw/oicw_20mm_fire3.wav"
	}
})

sound.Add({
	name = "Weapon_OICW.NPC_Fire",
	channel = CHAN_WEAPON,
	volume = 0.75,
	level = 140,
	pitch = {97, 103},
	sound = {
		")weapon/oicw/oicw_fire_player_01.wav",
		")weapon/oicw/oicw_fire_player_02.wav",
		")weapon/oicw/oicw_fire_player_03.wav",
		")weapon/oicw/oicw_fire_player_04.wav",
		")weapon/oicw/oicw_fire_player_05.wav",
		")weapon/oicw/oicw_fire_player_06.wav",
		")weapon/oicw/oicw_fire_player_07.wav",
		")weapon/oicw/oicw_fire_player_08.wav",
		")weapon/oicw/oicw_fire_player_09.wav",
		")weapon/oicw/oicw_fire_player_10.wav",
		")weapon/oicw/oicw_fire_player_11.wav",
		")weapon/oicw/oicw_fire_player_12.wav"
	}
})

sound.Add({
	name = "Weapon_OICW.Mag_Release",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/oicw/handling/oicw_mag_release_01.wav"
})
sound.Add({
	name = "Weapon_OICW.Mag_Out",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/oicw/handling/oicw_mag_out_01.wav"
})
sound.Add({
	name = "Weapon_OICW.Mag_Futz",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/oicw/handling/oicw_mag_futz_01.wav"
})
sound.Add({
	name = "Weapon_OICW.Mag_In",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/oicw/handling/oicw_mag_in_01.wav"
})
sound.Add({
	name = "Weapon_OICW.Mag_Slap",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/oicw/handling/oicw_mag_slap_01.wav"
})
sound.Add({
	name = "Weapon_OICW.Bolt_Release",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/oicw/handling/oicw_bolt_release_01.wav"
})
