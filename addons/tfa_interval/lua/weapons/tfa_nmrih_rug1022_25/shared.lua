list.Set( "ContentCategoryIcons", "TFA Interval | Винтовки", "models/12.png" ) 
SWEP.Base = "tfa_nmrih_base_fa"
SWEP.Category = "TFA Interval | Винтовки"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.PrintName = "Ruger 10/22 25 Round"
SWEP.Purpose				= "The same old Ruger, but with a bigger magazine. Harder to find them like this."
SWEP.Primary.HullSize = 1
SWEP.ViewModel			= "models/weapons/tfa_nmrih/v_fa_ruger1022_25mag.mdl" --Viewmodel path
SWEP.ViewModelFOV = 50
SWEP.VMPos = Vector(1,0,-0.5)
SWEP.VMAng = Vector(0,0,-2)
SWEP.VMPos_Additive = false --why isn't this standard for ALL guns? dumb...
SWEP.ViewModelBoneMods = {
	["NMRiH_FPS_Arms_Control_LeftWrist"] = { scale = Vector(1, 1, 1), pos = Vector(0,0,0), angle = Angle(0, 0, 0) },
	["Thumb1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(5, -5, 0) },
	["Thumb2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -8, 0) },
	["Thumb3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 10, 0) },
}
SWEP.VElements = { --somehow, this makes it work with vmanip? we'll take it
--	["cover"] = { type = "Model", model = "models/props_borealis/bluebarrel001.mdl", bone = "v_fa_m16a4", rel = "", pos = Vector(0.1, 0.1, 9.5), angle = Angle(180, 0, 0), size = Vector(0.089, 0.089, 0.009), color = Color(0,0,0), surpresslightning = false, material = "", skin = 0, bodygroup = {} }
}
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
[ACT_VM_RELOAD] = 1.25,
[ACT_VM_RELOAD_EMPTY] = 1.25,
["Sprint_"] = 1.5,
["holster"] = 1.25,
}

SWEP.IronSightsPos = Vector(-2.995, -5.711, 1.75)
SWEP.IronSightsAng = Vector(0.3, 0.025, 0)

SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_HYBRID 
SWEP.RunSightsPos = Vector(2, 0, -1)
SWEP.RunSightsAng = Vector(0, 0, 0)

SWEP.SafetyPos = Vector(6, -4, -2)
SWEP.SafetyAng = Vector(-15, 40, -25)


SWEP.InspectionPos = Vector(12.8, -10.653, -4.19)
SWEP.InspectionAng = Vector(36.389, 48.549, 22.513)

SWEP.WorldModel			= "models/weapons/tfa_nmrih/w_fa_ruger1022.mdl" --Viewmodel path
SWEP.HoldType = "ar2"
SWEP.Offset = { --Procedural world model animation, defaulted for CS:S purposes.
        Pos = {
        Up = -2.2,
        Right = 1,
        Forward = 3,
        },
        Ang = {
        Up = -1,
        Right = -9,
        Forward = 178
        },
		Scale = 1.0
}

SWEP.WorldModel			= "models/weapons/tfa_nmrih/w_fa_ruger1022_25mag.mdl" --Viewmodel path
SWEP.HoldType = "ar2"
SWEP.Offset = { --Procedural world model animation, defaulted for CS:S purposes.
        Pos = {
        Up = -2,
        Right = 1,
        Forward = 3,
        },
        Ang = {
        Up = -1,
        Right = -7.5,
        Forward = 178
        },
		Scale = 1.0
}

SWEP.Scoped = false

SWEP.Shotgun = false
SWEP.ShellTime = 0.75

SWEP.DisableChambering = false
SWEP.Primary.ClipSize = 25
SWEP.Primary.DefaultClip = 100

SWEP.MoveSpeed = 0.90
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.90

SWEP.Primary.Sound = "Weapon_22Pistol.Single"
SWEP.Primary.Ammo = "pistol"
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 600
SWEP.Primary.Damage = 20
SWEP.Primary.NumShots = 1
SWEP.Primary.Spread		= 0.015					--This is hip-fire acuracy.  Less is more (1 is horribly awful, .0001 is close to perfect)
SWEP.Primary.IronAccuracy = 0.005	-- Ironsight accuracy, should be the same for shotguns
SWEP.SelectiveFire = true

SWEP.Primary.KickUp			= 0.5					-- This is the maximum upwards recoil (rise)
SWEP.Primary.KickDown			= 0.0					-- This is the maximum downwards recoil (skeet)
SWEP.Primary.KickHorizontal			= 0.2					-- This is the maximum sideways recoil (no real term)
SWEP.Primary.StaticRecoilFactor = 1 	--Amount of recoil to directly apply to EyeAngles.  Enter what fraction or percentage (in decimal form) you want.  This is also affected by a convar that defaults to 0.5.

SWEP.Primary.SpreadMultiplierMax = 6 --How far the spread can expand when you shoot.
SWEP.Primary.SpreadIncrement = 1 --What percentage of the modifier is added on, per shot.
SWEP.Primary.SpreadRecovery = 4.5 --How much the spread recovers, per second.

SWEP.Secondary.IronFOV = 70 --Ironsights FOV (90 = same)
SWEP.BoltAction = false --Un-sight after shooting?
SWEP.BoltTimerOffset = 0.0 --How long do we remain in ironsights after shooting?

SWEP.Primary.Range = 16*164.042*40 -- The distance the bullet can travel in source units.  Set to -1 to autodetect based on damage/rpm.
SWEP.Primary.RangeFalloff = 0.8 -- The percentage of the range the bullet damage starts to fall off at.  Set to 0.8, for example, to start falling off after 80% of the range.

SWEP.BlowbackEnabled = false
SWEP.BlowbackVector = Vector(0,-2.5,0)
SWEP.Blowback_Shell_Effect = "RifleShellEject"