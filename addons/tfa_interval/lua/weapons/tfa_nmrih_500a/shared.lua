SWEP.Base = "tfa_nmrih_base_fa"
SWEP.Category = "TFA Interval | Дробовики"
SWEP.Purpose				= "A hunting shotgun with reliable range and steady spread, good for putting down deer or giant quadruped aliens." 
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.Slot = 3

SWEP.PrintName = "Mosserg 500A"
SWEP.Primary.HullSize = 1
SWEP.ViewModel			= "models/weapons/tfa_nmrih/v_fa_500a.mdl" --Viewmodel path
SWEP.ViewModelFOV = 50
SWEP.VMPos = Vector(1,0,-1)
SWEP.VMAng = Vector(0,0,0)
SWEP.VMPos_Additive = false --why isn't this standard for ALL guns? dumb...
SWEP.ViewModelBoneMods = {
	["NMRiH_FPS_Arms_Control_LeftWrist"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["Thumb1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -2, 0) },
	["Thumb2"] = { scale = Vector(1, 1, 1), pos = Vector(0, -0.3, 0), angle = Angle(0, 0, 0) },
	["Thumb3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -5, 0) },
	["Middle2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["Index1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0.7), angle = Angle(-10, 0, -10) },
	["valvebiped.bip01_l_finger4"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0.2), angle = Angle(0, 0, -30) },
	["valvebiped.bip01_l_finger41"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 20, -40) },
	["valvebiped.bip01_l_finger42"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -0.1), angle = Angle(10, -5, -20) },
	["valvebiped.bip01_l_finger32"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -0.1), angle = Angle(0, 0, -20) },
	["valvebiped.bip01_l_finger22"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -0.1), angle = Angle(-20, 10, -20) },
	["valvebiped.bip01_l_hand"] = { scale = Vector(1, 1, 1), pos = Vector(-1, -0.3, 0), angle = Angle(0, 0, -10) },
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

SWEP.IronSightsPos = Vector(-2.72, 0.096, 1.679)
SWEP.IronSightsAng = Vector(-0.145, 0.045, 0)

SWEP.SafetyPos = Vector(3, -3, 0)
SWEP.SafetyAng = Vector(-15, 30, -20)

SWEP.InspectPos = Vector(3, -4, 0)
SWEP.InspectAng = Vector(15, 12, 29)


SWEP.WorldModel			= "models/weapons/tfa_nmrih/w_fa_500a.mdl" --Viewmodel path
SWEP.HoldType = "shotgun"
SWEP.Offset = { --Procedural world model animation, defaulted for CS:S purposes.
        Pos = {
        Up = -1,
        Right = 1,
        Forward = 0,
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
SWEP.ShellTime = 6/9

SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 24

SWEP.Primary.Sound = "Weapon_500Pump.Single"
SWEP.Primary.Ammo = "buckshot"
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 60
SWEP.Primary.Damage = 10
SWEP.Primary.NumShots = 12
SWEP.Primary.Spread		= 0.07					--This is hip-fire acuracy.  Less is more (1 is horribly awful, .0001 is close to perfect)
SWEP.Primary.IronAccuracy = 0.07	-- Ironsight accuracy, should be the same for shotguns
SWEP.FireModeName = "Pump Action"

SWEP.MoveSpeed = 0.8
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.8

SWEP.Primary.KickUp			= 4.5					-- This is the maximum upwards recoil (rise)
SWEP.Primary.KickDown			= 0.0					-- This is the maximum downwards recoil (skeet)
SWEP.Primary.KickHorizontal			= 3.5					-- This is the maximum sideways recoil (no real term)
SWEP.Primary.StaticRecoilFactor = 1 	--Amount of recoil to directly apply to EyeAngles.  Enter what fraction or percentage (in decimal form) you want.  This is also affected by a convar that defaults to 0.5.

SWEP.Secondary.IronFOV = 80 --Ironsights FOV (90 = same)
SWEP.BoltAction = false --Un-sight after shooting?
SWEP.BoltTimerOffset = 0.0 --How long do we remain in ironsights after shooting?

SWEP.LuaShellEject = false
SWEP.LuaShellEffect = "ShotgunShellEject"
SWEP.LuaShellEjectDelay = 0.575

SWEP.VElements = { 
--	["flaslight"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_flashlight_band.mdl", bone = "Shotgun", rel = "", pos = Vector(-0.13, 34.5, 5.9), angle = Angle(0, -90, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bonemerge = false, active = false, bodygroup = {} }
}
