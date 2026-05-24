list.Set( "ContentCategoryIcons", "TFA Interval | Пулемёты", "materials/models/12.png" )
SWEP.Base = "tfa_rtbr_base"
SWEP.Category = "TFA Interval | Пулемёты"
SWEP.Spawnable = true
SWEP.DrawCrosshair = true
SWEP.PrintName = "GR9"
SWEP.Slot = 2
SWEP.SlotPos = 4
SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true
SWEP.Weight = 5
SWEP.Type = "Light Machine Gun"
SWEP.Type_Displayed = "Machine Gun"

SWEP.AmmoTypeStrings = {
	["smg1"] = "7.62x39mm"
}

SWEP.Primary.Sound = "Weapon_HMG.Fire"
SWEP.Primary.Sound_World = "Weapon_HMG.NPC_Fire"
SWEP.Primary.Damage = 39
SWEP.Primary.Automatic = true
SWEP.Primary.RPM = 500
SWEP.Primary.RPM_Scoped = 300

SWEP.MoveSpeed = 0.60
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.60

SWEP.Primary.ClipSize = 70
SWEP.Primary.DefaultClip = 70
SWEP.Primary.Ammo = "smg1"

SWEP.DisableChambering = true

SWEP.Primary.Spread = 0.005 * TFA.DegreesToAccuracy
SWEP.Primary.IronAccuracy = 0.0001 * TFA.DegreesToAccuracy

SWEP.Primary.KickUp = 0.4
SWEP.Primary.KickDown = 0.0
SWEP.Primary.KickHorizontal = 0.2

SWEP.ViewModel = "models/weapons/hmg/c_gr9.mdl"
SWEP.ViewModelFOV = 54
SWEP.UseHands = true

SWEP.WorldModel = "models/weapons/hmg/w_gr9.mdl"
SWEP.HoldType = "ar2"

SWEP.IronSightsPos = Vector(-7.25, 0, 3)
SWEP.IronSightsAng = Vector(0, 0, 0)
SWEP.Secondary.IronFOV = 45

SWEP.Scoped = true
SWEP.ScopeOverlayThreshold = 0.75
SWEP.ScopeScale = 0.65
SWEP.ReticleScale = 0.85
SWEP.Secondary.UseACOG = true

SWEP.RunSightsPos = Vector(3.5, 0, -1)
SWEP.RunSightsAng = Vector(-7.5, 35, -15)

SWEP.MuzzleAttachment = "muzzle"
SWEP.ShellAttachment = "1"
SWEP.LuaShellEject = true

DEFINE_BASECLASS(SWEP.Base)

sound.Add({
	name = "Weapon_HMG.Fire",
	channel = CHAN_STATIC,
	volume = 0.85,
	level = 79,
	pitch = {97, 103},
	sound = {
		"weapon/hmg/hmg_fire_player_01.wav",
		"weapon/hmg/hmg_fire_player_02.wav",
		"weapon/hmg/hmg_fire_player_03.wav",
		"weapon/hmg/hmg_fire_player_04.wav",
		"weapon/hmg/hmg_fire_player_05.wav",
		"weapon/hmg/hmg_fire_player_06.wav",
		"weapon/hmg/hmg_fire_player_07.wav",
		"weapon/hmg/hmg_fire_player_08.wav",
		"weapon/hmg/hmg_fire_player_09.wav",
		"weapon/hmg/hmg_fire_player_10.wav",
		"weapon/hmg/hmg_fire_player_11.wav",
		"weapon/hmg/hmg_fire_player_12.wav"
	}
})

sound.Add({
	name = "Weapon_HMG.NPC_Fire",
	channel = CHAN_WEAPON,
	volume = 0.75,
	level = 140,
	pitch = {97, 103},
	sound = {
		")weapon/hmg/hmg_fire_player_01.wav",
		")weapon/hmg/hmg_fire_player_02.wav",
		")weapon/hmg/hmg_fire_player_03.wav",
		")weapon/hmg/hmg_fire_player_04.wav",
		")weapon/hmg/hmg_fire_player_05.wav",
		")weapon/hmg/hmg_fire_player_06.wav",
		")weapon/hmg/hmg_fire_player_07.wav",
		")weapon/hmg/hmg_fire_player_08.wav",
		")weapon/hmg/hmg_fire_player_09.wav",
		")weapon/hmg/hmg_fire_player_10.wav",
		")weapon/hmg/hmg_fire_player_11.wav",
		")weapon/hmg/hmg_fire_player_12.wav"
	}
})

sound.Add({
	name = "Weapon_HMG.Bolt_Grab",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_bolt_grab_01.wav"
})
sound.Add({
	name = "Weapon_HMG.Bolt_Pull",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_bolt_pull_01.wav"
})
sound.Add({
	name = "Weapon_HMG.Bolt_Lock",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_bolt_lock_01.wav"
})
sound.Add({
	name = "Weapon_HMG.Bolt_Slap",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_bolt_slap_01.wav"
})
sound.Add({
	name = "Weapon_HMG.Mag_Release",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_mag_release_01.wav"
})
sound.Add({
	name = "Weapon_HMG.Mag_Out",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_mag_out_01.wav"
})
sound.Add({
	name = "Weapon_HMG.Mag_Futz",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_mag_futz_01.wav"
})
sound.Add({
	name = "Weapon_HMG.Mag_In",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = "weapon/hmg/handling/hmg_mag_in_01.wav"
})
