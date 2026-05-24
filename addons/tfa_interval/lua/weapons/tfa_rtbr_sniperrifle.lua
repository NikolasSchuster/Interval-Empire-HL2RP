SWEP.Base = "tfa_rtbr_base"
SWEP.Category = "TFA Interval | Винтовки"
SWEP.Spawnable = true
SWEP.DrawCrosshair = true
SWEP.PrintName = "LAR Big Bore"
SWEP.Slot = 3
SWEP.SlotPos = 3
SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true
SWEP.Weight = 7
SWEP.Type = "Sniper Rifle"

SWEP.AmmoTypeStrings = {
	["sniperpenetratedround"] = ".50 BMG"
}

SWEP.Primary.Sound = "Weapon_SniperRifle.Fire"
SWEP.Primary.Sound_World = "Weapon_SniperRifle.NPC_Fire"
SWEP.Primary.Damage = 130
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 66

SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1
SWEP.Primary.Ammo = "SniperPenetratedRound"

SWEP.IronInSound = "Weapon_SniperRifle.Zoom_In"
SWEP.IronOutSound = "Weapon_SniperRifle.Zoom_Out"

SWEP.DisableChambering = true

SWEP.MoveSpeed = 0.3
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.3

SWEP.Primary.Spread = 0.0001 * TFA.DegreesToAccuracy
SWEP.Primary.IronAccuracy = 0.0001 * TFA.DegreesToAccuracy

SWEP.Primary.StaticRecoilFactor = 1
SWEP.IronRecoilMultiplier = 1

SWEP.Primary.KickUp = 40.0
SWEP.Primary.KickDown = 0.0
SWEP.Primary.KickHorizontal = 0.1

SWEP.ViewModel = "models/weapons/Sniper/c_sniper.mdl"
SWEP.ViewModelFOV = 54
SWEP.UseHands = true

SWEP.WorldModel = "models/weapons/Sniper/w_sniper.mdl"
SWEP.HoldType = "ar2"

SWEP.IronSightsPos = Vector(-5.8, 0, 2.5)
SWEP.IronSightsAng = Vector(1, -2.2, 0)
SWEP.Secondary.IronFOV = 25

SWEP.Scoped = true
SWEP.ScopeOverlayThreshold = 0.75
SWEP.ScopeScale = 0.75
SWEP.ReticleScale = 0.7
SWEP.Secondary.UseParabolic = true

SWEP.RunSightsPos = Vector(6, 0, 2.25)
SWEP.RunSightsAng = Vector(-12, 45, -10)

SWEP.MuzzleAttachment = "0"
SWEP.ShellAttachment = "0"

SWEP.EventTable = {
	["sniper_reload"] = {
		{["time"] = 0.833333, ["type"] = "lua", ["value"] = function(wep)
			wep:EventShell()
		end}
	}
}

SWEP.UseRecoilAnims = false
SWEP.FireSoundAffectedByClipSize = false

DEFINE_BASECLASS(SWEP.Base)

sound.Add({
	name = "Weapon_SniperRifle.Fire",
	channel = CHAN_STATIC,
	volume = 0.8,
	level = 79,
	pitch = {97, 103},
	sound = {
		"weapon/sniperrifle/sniperrifle_fire_player_01.wav",
		"weapon/sniperrifle/sniperrifle_fire_player_02.wav",
		"weapon/sniperrifle/sniperrifle_fire_player_03.wav"
	}
})

sound.Add({
	name = "Weapon_SniperRifle.NPC_Fire",
	channel = CHAN_WEAPON,
	volume = 0.75,
	level = 140,
	pitch = {97, 103},
	sound = {
		")weapon/sniperrifle/sniperrifle_fire_player_01.wav",
		")weapon/sniperrifle/sniperrifle_fire_player_02.wav",
		")weapon/sniperrifle/sniperrifle_fire_player_03.wav"
	}
})

sound.Add({
	name = "Weapon_SniperRifle.Zoom_In",
	channel = CHAN_STATIC,
	level = 60,
	sound = "weapon/sniperrifle/handling/sniperrifle_zoom_in_01.wav"
})
sound.Add({
	name = "Weapon_SniperRifle.Zoom_Out",
	channel = CHAN_STATIC,
	level = 60,
	sound = "weapon/sniperrifle/handling/sniperrifle_zoom_out_01.wav"
})

sound.Add({
	name = "Weapon_SniperRifle.Bolt_Up",
	channel = CHAN_STATIC,
	volume = 0.25,
	level = 60,
	sound = {
		"weapon/sniperrifle/handling/sniperrifle_bolt_up_01.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_up_02.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_up_03.wav"
	}
})
sound.Add({
	name = "Weapon_SniperRifle.Bolt_Back",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = {
		"weapon/sniperrifle/handling/sniperrifle_bolt_back_01.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_back_02.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_back_03.wav"
	}
})
sound.Add({
	name = "Weapon_SniperRifle.Bolt_Forward",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = {
		"weapon/sniperrifle/handling/sniperrifle_bolt_forward_01.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_forward_02.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_forward_03.wav"
	}
})
sound.Add({
	name = "Weapon_SniperRifle.Bolt_Down",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = {
		"weapon/sniperrifle/handling/sniperrifle_bolt_down_01.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_down_02.wav",
		"weapon/sniperrifle/handling/sniperrifle_bolt_down_03.wav"
	}
})
sound.Add({
	name = "Weapon_SniperRifle.Bullet_Futz",
	channel = CHAN_STATIC,
	volume = 0.25,
	level = 60,
	sound = {
		"weapon/sniperrifle/handling/sniperrifle_bullet_futz_01.wav",
		"weapon/sniperrifle/handling/sniperrifle_bullet_futz_02.wav",
		"weapon/sniperrifle/handling/sniperrifle_bullet_futz_03.wav"
	}
})
sound.Add({
	name = "Weapon_SniperRifle.Bullet_Load",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 60,
	sound = {
		"weapon/sniperrifle/handling/sniperrifle_bullet_load_01.wav",
		"weapon/sniperrifle/handling/sniperrifle_bullet_load_02.wav",
		"weapon/sniperrifle/handling/sniperrifle_bullet_load_03.wav"
	}
})
