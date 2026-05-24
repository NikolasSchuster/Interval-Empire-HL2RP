SWEP.Base = "tfa_rtbr_base"
SWEP.Category = "TFA Interval | Особое"
SWEP.Spawnable = true
SWEP.DrawCrosshair = true
SWEP.PrintName = "Steam-Propelled Rebar Launcher"
SWEP.Slot = 3
SWEP.SlotPos = 2
SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true
SWEP.Weight = 6
SWEP.Type = "Crossbow"
SWEP.Type_Displayed = "Steambow"

SWEP.AmmoTypeStrings = {
	["xbowbolt"] = "Rebar"
}

SWEP.Primary.Sound = "Weapon_Crossbow.Fire"
SWEP.Primary.Sound_World = "Weapon_Crossbow.NPC_Fire"
SWEP.Primary.Damage = 100
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 80

SWEP.MoveSpeed = 0.30
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.30

SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 5
SWEP.Primary.Ammo = "XBowBolt"

SWEP.FiresUnderwater = true
SWEP.DisableChambering = true

SWEP.Primary.Spread = 3.5 * TFA.DegreesToAccuracy
SWEP.Primary.IronAccuracy = .5 * TFA.DegreesToAccuracy

SWEP.Primary.Projectile = "tfa_rtbr_crossbow_bolt"
SWEP.Primary.ProjectileVelocity = 2500

SWEP.ViewModel = "models/weapons/crossbow/c_crossbow.mdl"
SWEP.ViewModelFOV = 54
SWEP.UseHands = true

SWEP.WorldModel = "models/weapons/crossbow/w_crossbow.mdl"
SWEP.HoldType = "crossbow"

SWEP.IronSightsPos = Vector(-5, 0, 7)
SWEP.IronSightsAng = Vector(-3, -3.5, 0)
SWEP.Secondary.IronFOV = 30

SWEP.Scoped = true
SWEP.ScopeOverlayThreshold = 0.75
SWEP.ScopeScale = 0.75
SWEP.ReticleScale = 0.7
SWEP.Secondary.UseParabolic = true

SWEP.RunSightsPos = Vector(-1.5, 0, 3.5)
SWEP.RunSightsAng = Vector(-15, 25, -5)

SWEP.MuzzleAttachment = "muzzle"
SWEP.ShellAttachment = "1"
SWEP.SmokeParticle = ""
SWEP.MuzzleFlashEffect = ""

SWEP.UseRecoilAnims = false
SWEP.FireSoundAffectedByClipSize = false

DEFINE_BASECLASS(SWEP.Base)

function SWEP:ChooseIdleAnim(...)
	if self:Clip1() <= 0 then
		self:StopSound("Weapon_Crossbow.Idle_Steam")
	end

	return BaseClass.ChooseIdleAnim(self, ...)
end

function SWEP:FinishHolster(...)
	self:StopSound("Weapon_Crossbow.Idle_Steam")

	return BaseClass.FinishHolster(self, ...)
end

function SWEP:ChooseIdleAnim(...)
	if self:Clip1() == 0 then return end

	return BaseClass.ChooseIdleAnim(self, ...)
end

sound.Add({
	name = "Weapon_Crossbow.Fire",
	channel = CHAN_WEAPON,
	volume = 0.8,
	level = 79,
	pitch = {97, 103},
	sound = "weapon/crossbow/crossbow_fire_player_01.wav"
})

sound.Add({
	name = "Weapon_Crossbow.NPC_Fire",
	channel = CHAN_WEAPON,
	volume = 0.75,
	level = 140,
	pitch = {97, 103},
	sound = ")weapon/crossbow/crossbow_fire_player_01.wav"
})

sound.Add({
	name = "Weapon_Crossbow.Idle_Steam",
	channel = CHAN_WEAPON,
	volume = 0.25,
	level = 60,
	sound = "weapon/crossbow/crossbow_idle.wav"
})
sound.Add({
	name = "Weapon_Crossbow.Chamber_Unlock",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/crossbow/handling/crossbow_chamber_unlock_01.wav"
})
sound.Add({
	name = "Weapon_Crossbow.Chamber_Open",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/crossbow/handling/crossbow_chamber_open_01.wav"
})
sound.Add({
	name = "Weapon_Crossbow.Bolt_Futz",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/crossbow/handling/crossbow_bolt_futz_01.wav"
})
sound.Add({
	name = "Weapon_Crossbow.Bolt_Load",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/crossbow/handling/crossbow_bolt_load_01.wav"
})
sound.Add({
	name = "Weapon_Crossbow.Chamber_Close",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/crossbow/handling/crossbow_chamber_close_01.wav"
})
sound.Add({
	name = "Weapon_Crossbow.Chamber_Lock",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/crossbow/handling/crossbow_chamber_lock_01.wav"
})
