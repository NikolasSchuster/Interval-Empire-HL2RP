SWEP.Base = "tfa_rtbr_base"
SWEP.Category = "TFA Interval | Автоматы"
SWEP.Spawnable = true
SWEP.DrawCrosshair = true
SWEP.PrintName = "MP7A1"
SWEP.Slot = 2
SWEP.SlotPos = 0
SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true
SWEP.Weight = 3
SWEP.Type = "Sub-Machine Gun"

SWEP.AmmoTypeStrings = {
	["smg1"] = "4.6x30mm"
}

SWEP.Primary.Sound = "Weapon_SMG1.Fire"
SWEP.Primary.Sound_World = "Weapon_SMG1.NPC_Fire"
SWEP.Primary.Damage = 21
SWEP.Primary.DamageTypeHandled = false
SWEP.Primary.DamageType = DMG_BULLET
SWEP.Primary.Automatic = true
SWEP.Primary.RPM = 700

SWEP.Primary.ClipSize = 25
SWEP.Primary.DefaultClip = 25
SWEP.Primary.Ammo = "SMG1"

SWEP.DisableChambering = true

SWEP.Primary.Spread = 0.005 * TFA.DegreesToAccuracy
SWEP.Primary.IronAccuracy = 0.005 * TFA.DegreesToAccuracy

SWEP.MoveSpeed = 0.80
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.80

SWEP.Primary.KickUp = 1.0
SWEP.Primary.KickDown = 0.0
SWEP.Primary.KickHorizontal = 0.4
SWEP.IronRecoilMultiplier = 0.7

SWEP.ViewModel = "models/weapons/smg1/c_smg1.mdl"
SWEP.ViewModelFOV = 54
SWEP.UseHands = true

SWEP.WorldModel = "models/weapons/smg1/w_smg1.mdl"
SWEP.HoldType = "smg"

SWEP.data = {}
SWEP.data.ironsights = 1
SWEP.IronSightsPos = Vector(-6.5, -4, 0.65)
SWEP.IronSightsAng = Vector(0.472, 0.017, 0)
SWEP.Secondary.IronFOV = 80

SWEP.RunSightsPos = Vector(2, 0, 0)
SWEP.RunSightsAng = Vector(-11, 25, -5)

SWEP.MuzzleAttachment = "muzzle"
SWEP.ShellAttachment = "1"
SWEP.LuaShellEject = true

SWEP.BlowbackEnabled = true
SWEP.BlowbackVector = Vector(0, -4, 0)

DEFINE_BASECLASS(SWEP.Base)

sound.Add({
	name = "Weapon_SMG1.Fire",
	channel = CHAN_STATIC,
	volume = 0.8,
	level = 60,
	pitch = {97, 103},
	sound = {
		"weapon/smg1/smg1_fire_player_01.wav",
		"weapon/smg1/smg1_fire_player_02.wav",
		"weapon/smg1/smg1_fire_player_03.wav",
		"weapon/smg1/smg1_fire_player_04.wav",
		"weapon/smg1/smg1_fire_player_05.wav",
		"weapon/smg1/smg1_fire_player_06.wav",
		"weapon/smg1/smg1_fire_player_07.wav",
		"weapon/smg1/smg1_fire_player_08.wav",
		"weapon/smg1/smg1_fire_player_09.wav",
		"weapon/smg1/smg1_fire_player_10.wav",
		"weapon/smg1/smg1_fire_player_11.wav",
		"weapon/smg1/smg1_fire_player_12.wav"
	}
})

sound.Add({
	name = "Weapon_SMG1.NPC_Fire",
	channel = CHAN_WEAPON,
	volume = 0.75,
	level = 140,
	pitch = {97, 103},
	sound = {
		")weapon/smg1/smg1_fire_player_01.wav",
		")weapon/smg1/smg1_fire_player_02.wav",
		")weapon/smg1/smg1_fire_player_03.wav",
		")weapon/smg1/smg1_fire_player_04.wav",
		")weapon/smg1/smg1_fire_player_05.wav",
		")weapon/smg1/smg1_fire_player_06.wav",
		")weapon/smg1/smg1_fire_player_07.wav",
		")weapon/smg1/smg1_fire_player_08.wav",
		")weapon/smg1/smg1_fire_player_09.wav",
		")weapon/smg1/smg1_fire_player_10.wav",
		")weapon/smg1/smg1_fire_player_11.wav",
		")weapon/smg1/smg1_fire_player_12.wav"
	}
})

sound.Add({
	name = "Weapon_SMG1.Mag_Out",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	pitch = {97, 103},
	sound = "weapon/smg1/handling/smg1_mag_out_01.wav"
})
sound.Add({
	name = "Weapon_SMG1.Mag_Futz",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	pitch = {97, 103},
	sound = "weapon/smg1/handling/smg1_mag_futz_01.wav"
})
sound.Add({
	name = "Weapon_SMG1.Mag_In",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	pitch = {97, 103},
	sound = "weapon/smg1/handling/smg1_mag_in_01.wav"
})
sound.Add({
	name = "Weapon_SMG1.Grip_Grab",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	pitch = {97, 103},
	sound = "weapon/smg1/handling/smg1_grip_grab_01.wav"
})

sound.Add({
	name = "Weapon_HEV.SMG_Draw",
	channel = CHAN_STATIC,
	volume = 0.75,
	level = 60,
	sound = {
		"fx/hev_suit/hev_draw_smg_01.wav",
		"fx/hev_suit/hev_draw_smg_02.wav",
		"fx/hev_suit/hev_draw_smg_03.wav"
	}
})
