SWEP.Base = "tfa_nmrih_base_fa"
SWEP.Category = "TFA Interval | Дробовики"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.Slot = 3

SWEP.PrintName = "Remington 870"
SWEP.Purpose				= "Often used by police officers, this shotgun is more weighty and has more spread, making it better for crowd dispersal. Fuck cops though." 
SWEP.Primary.HullSize = 1
SWEP.ViewModel			= "models/weapons/tfa_nmrih/v_fa_870.mdl" --Viewmodel path
SWEP.ViewModelFOV = 50
SWEP.VMPos = Vector(0.8,0,0)
SWEP.VMAng = Vector(0,0,-2)
SWEP.VMPos_Additive = false --why isn't this standard for ALL guns? dumb...
SWEP.ViewModelBoneMods = {
	["Shotgun"] = { scale = Vector(1, 1, 1), pos = Vector(-0.1, 0, 0), angle = Angle(0, 0, 0) },
	["Thumb1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -0.5), angle = Angle(-5, -3, 20) },
	["Thumb2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10, -10, 0) },
	["Thumb3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-5, 8, 0) },
	["Index1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0.4), angle = Angle(-5, 0, 0) },
	["valvebiped.bip01_l_finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, -0, -0), angle = Angle(0, 0, -0) },
	["valvebiped.bip01_l_finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, -0, -0.1), angle = Angle(0, 0, -0) },
	["valvebiped.bip01_l_finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, -0, -0.1), angle = Angle(0, -0, 0) },
	["valvebiped.bip01_l_finger3"] = { scale = Vector(1, 1, 1), pos = Vector(0, -0, -0), angle = Angle(0, 0, -20) },
	["valvebiped.bip01_l_finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -0.1), angle = Angle(-10, 0, -0) },
	["valvebiped.bip01_l_finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -0.1), angle = Angle(-20, 10, -20) },
	["valvebiped.bip01_l_hand"] = { scale = Vector(1, 1, 1), pos = Vector(-0.3, -0, 0), angle = Angle(0, 0, -10) },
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

SWEP.IronSightsPos = Vector(-2.66, -0.609, 1.891)
SWEP.IronSightsAng = Vector(-0.21, 0.1, 2)

SWEP.SafetyPos = Vector(2, -3, 1)
SWEP.SafetyAng = Vector(-15, 30, -15)

SWEP.InspectPos = Vector(1, -4, 0)
SWEP.InspectAng = Vector(15, 22, 2)

SWEP.WorldModel			= "models/weapons/tfa_nmrih/w_fa_870.mdl" --Viewmodel path
SWEP.HoldType = "shotgun"
SWEP.Offset = { --Procedural world model animation, defaulted for CS:S purposes.
        Pos = {
        Up = -2.5,
        Right = 1,
        Forward = 2,
        },
        Ang = {
        Up = 0,
        Right = -8,
        Forward = 178
        },
		Scale = 1.2
}

SWEP.Scoped = false

SWEP.Shotgun = true
SWEP.ShellTime = 8/12

SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = 32

SWEP.Primary.Sound = "Weapon_ShotgunPump.Single"
SWEP.Primary.Ammo = "buckshot"
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 57
SWEP.Primary.Damage = 10
SWEP.Primary.NumShots = 12
SWEP.Primary.Spread		= 0.05					--This is hip-fire acuracy.  Less is more (1 is horribly awful, .0001 is close to perfect)
SWEP.Primary.IronAccuracy = 0.05	-- Ironsight accuracy, should be the same for shotguns
SWEP.FireModeName = "Pump Action"

SWEP.MoveSpeed = 0.85
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.85

SWEP.Primary.KickUp			= 3.0					-- This is the maximum upwards recoil (rise)
SWEP.Primary.KickDown			= 0.0					-- This is the maximum downwards recoil (skeet)
SWEP.Primary.KickHorizontal			= 2.5					-- This is the maximum sideways recoil (no real term)
SWEP.Primary.StaticRecoilFactor = 1 	--Amount of recoil to directly apply to EyeAngles.  Enter what fraction or percentage (in decimal form) you want.  This is also affected by a convar that defaults to 0.5.

SWEP.Secondary.IronFOV = 80 --Ironsights FOV (90 = same)
SWEP.BoltAction = false --Un-sight after shooting?
SWEP.BoltTimerOffset = 0.0 --How long do we remain in ironsights after shooting?

SWEP.BlowbackEnabled = true --Enable Blowback?
SWEP.BlowbackVector = Vector(2,10,-2) --Vector to move bone <or root> relative to bone <or view> orientation.
SWEP.BlowbackAngle = Angle(0, 0, 0)
SWEP.BlowbackCurrentRoot = 0 --Amount of blowback currently, for root
SWEP.BlowbackCurrent = 0 --Amount of blowback currently, for bones
SWEP.Blowback_Only_Iron = true --Only do blowback on ironsights
SWEP.Blowback_PistolMode = false --Do we recover from blowback when empty?
SWEP.Blowback_Shell_Enabled = true --Shoot shells through blowback animations
SWEP.Blowback_Shell_Effect = "RifleShellEject"--Which shell effect to use
SWEP.BlowbackAllowAnimation = true -- Allow playing shoot animation with blowback?
SWEP.BlowbackBoneMods = {
	["ShellEject"] = { scale = Vector(1, 1, 1), pos = Vector(-3.537, 0, 0), angle = Angle(0, 0, 0) }
}

SWEP.LuaShellEject = true
SWEP.LuaShellEffect = "ShotgunShellEject"
SWEP.LuaShellEjectDelay = 0.575

SWEP.VElements = {
	["flaslight"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_flashlight_band.mdl", bone = "Shotgun", rel = "", pos = Vector(-0, 27.5, 5.7), angle = Angle(0, -90, -70), size = Vector(1, 1.15, 1.15), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bonemerge = false, active = false, bodygroup = {} }
}
SWEP.Attachments = {
	[1] = {atts = {"nmlih"}},
}