SWEP.Base = "tfa_nmrih_base_fa"
SWEP.Category = "TFA Interval | Дробовики"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.Slot = 3

SWEP.PrintName = "Beretta Perennia SV10"
SWEP.Purpose				= "A family heirloom to some, a lucky find for others. This over-under shotgun puts out ludicrous damage at close range, but has low effective range, less shots, and a longer reload."

SWEP.Primary.HullSize = 1
SWEP.ViewModel			= "models/weapons/tfa_nmrih/v_fa_sv10.mdl"
SWEP.ViewModelFOV = 50

SWEP.VMPos = Vector(1,0,0)
SWEP.VMAng = Vector(0,0,0)
SWEP.VMPos_Additive = false --why isn't this standard for ALL guns? dumb...

SWEP.ViewModelBoneMods = {
	["NMRiH_FPS_Arms_Control_LeftWrist"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["Thumb1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["Thumb2"] = { scale = Vector(1, 1, 1), pos = Vector(0, -0.3, 0), angle = Angle(0, -2, 0) },
	["Thumb3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, 20) },
	["Middle2"] = { scale = Vector(1, 1, 1), pos = Vector(-0.3, 0, 0), angle = Angle(0, 0, 0) },
}
SWEP.VElements = { --somehow, this makes it work with vmanip? we'll take it
--	["cover"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "v_fa_m16a4", rel = "", pos = Vector(0.1, 0.1, 9.5), angle = Angle(180, 0, 0), size = Vector(0.089, 0.089, 0.009), color = Color(0,0,0), surpresslightning = false, material = "", skin = 0, bodygroup = {} }
}
SWEP.IronSightsPos = Vector(-3.57, -2.638, 2.4)
SWEP.IronSightsAng = Vector(-0.07, 0.05, 0)

SWEP.SafetyPos = Vector(4, -2, 	0)
SWEP.SafetyAng = Vector(-15, 30, -20)

SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_HYBRID 
SWEP.RunSightsPos = Vector(0, 0, -0.5)
SWEP.RunSightsAng = Vector(0, 0, 0)

SWEP.InspectPos = Vector(2, -4, 0)
SWEP.InspectAng = Vector(15, 20, 10)

SWEP.Walk_Mode = TFA.Enum.LOCOMOTION_ANI --why isn't THIS standard for all sweps?? if you have an animation, use it! dumb...
SWEP.WalkAnimation = {
    ["loop"] = {
        ["type"] = TFA.Enum.ANIMATION_SEQ,
        ["value"] = "Walk",
        ["value_empty"] = "walk_empty",
        ["is_idle"] = true
    }
}

SWEP.SprintBobMult = 0
SWEP.SequenceRateOverride = {
[ACT_VM_RELOAD] = 1.5,
[ACT_VM_RELOAD_EMPTY] = 1.5,
["Sprint_"] = 1.5,
["Holster"] = 1.5,
}

SWEP.WorldModel			= "models/weapons/tfa_nmrih/w_fa_sv10.mdl" 
SWEP.HoldType = "shotgun"
SWEP.Offset = { 
        Pos = {
        Up = -2,
        Right = 1,
        Forward = 10,
        },
        Ang = {
        Up = -1,
        Right = -10,
        Forward = 178
        },
		Scale = 1.3
}

SWEP.MoveSpeed = 0.8
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.8
--[[VIEWMODEL BLOWBACK]]--
SWEP.BlowbackEnabled = true --Enable Blowback?
SWEP.BlowbackVector = Vector(0,-6,-1) --Vector to move bone <or root> relative to bone <or view> orientation.
SWEP.BlowbackAngle = Angle(4, 0, -2)
SWEP.BlowbackCurrentRoot = 0 --Amount of blowback currently, for root
SWEP.BlowbackCurrent = 0 --Amount of blowback currently, for bones
SWEP.BlowbackBoneMods = nil --Viewmodel bone mods via SWEP Creation Kit
SWEP.Blowback_Only_Iron = true --Only do blowback on ironsights
SWEP.Blowback_PistolMode = false --Do we recover from blowback when empty?
SWEP.Blowback_Shell_Enabled = false --Shoot shells through blowback animations
SWEP.Blowback_Shell_Effect = "RifleShellEject"--Which shell effect to use
SWEP.BlowbackAllowAnimation = false

SWEP.Scoped = false

SWEP.DisableChambering = true
SWEP.Shotgun = false
SWEP.ShellTime = 8/12

SWEP.Primary.ClipSize = 2
SWEP.Primary.DefaultClip = 12

SWEP.Primary.Sound = "Weapon_ShotgunPump.Single"
SWEP.Primary.Ammo = "buckshot"
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 400
SWEP.Primary.Damage = 16
SWEP.Primary.NumShots = 12
SWEP.Primary.Spread		= 0.06					--This is hip-fire acuracy.  Less is more (1 is horribly awful, .0001 is close to perfect)
SWEP.Primary.IronAccuracy = 0.06	-- Ironsight accuracy, should be the same for shotguns
SWEP.FireModeName = "Break Action"

SWEP.Primary.KickUp			= 3.0					-- This is the maximum upwards recoil (rise)
SWEP.Primary.KickDown			= 0.0					-- This is the maximum downwards recoil (skeet)
SWEP.Primary.KickHorizontal			= 2.6					-- This is the maximum sideways recoil (no real term)
SWEP.Primary.StaticRecoilFactor = 1 	--Amount of recoil to directly apply to EyeAngles.  Enter what fraction or percentage (in decimal form) you want.  This is also affected by a convar that defaults to 0.5.

SWEP.Primary.SpreadMultiplierMax = 2.5 --How far the spread can expand when you shoot.
SWEP.Primary.SpreadIncrement = 1 --What percentage of the modifier is added on, per shot.
SWEP.Primary.SpreadRecovery = 1.5 --How much the spread recovers, per second.

SWEP.Primary.Range = 16*164.042 -- The distance the bullet can travel in source units.  Set to -1 to autodetect based on damage/rpm.
SWEP.Primary.RangeFalloff = 0.3 -- The percentage of the range the bullet damage starts to fall off at.  Set to 0.8, for example, to start falling off after 80% of the range.

SWEP.Secondary.IronFOV = 80 --Ironsights FOV (90 = same)
SWEP.BoltAction = false --Un-sight after shooting?
SWEP.BoltTimerOffset = 0.0 --How long do we remain in ironsights after shooting?

SWEP.LuaShellEject = false