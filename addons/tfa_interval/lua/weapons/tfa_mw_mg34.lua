SWEP.Base				= "tfa_gun_base"
SWEP.Category			= "TFA Interval | Пулемёты" --The category.  Please, just choose something generic or something I've already done if you plan on only doing like one swep..
SWEP.Manufacturer		= "Urzikstan Liberation Force,Al-Qatala,Waffenwerke Brünn" --Gun Manufactrer (e.g. Hoeckler and Koch )
SWEP.Author				= "AidenTheZapperGuy,Dorian15" --Author Tooltip
SWEP.Contact			= "" --Contact Info Tooltip
SWEP.Purpose			= "Fully automatic weapon with a high rate of fire and punishing 7.92 Mauser ammunition. Salvaged WW2 machine guns are still reliable and deadly on the battlefield." --Purpose Tooltip
SWEP.Instructions		= "" --Instructions Tooltip
SWEP.Spawnable			= true --Can you, as a normal user, spawn this?
SWEP.AdminSpawnable		= false --Can an adminstrator spawn this?  Does not tie into your admin mod necessarily, unless its coded to allow for GMod's default ranks somewhere in its code.  Evolve and ULX should work, but try to use weapon restriction rather than these.
SWEP.DrawCrosshair		= true		-- Draw the crosshair?
SWEP.DrawCrosshairIS	= false --Draw the crosshair in ironsights?
SWEP.PrintName			= "MG34"		-- Weapon name (Shown on HUD)
SWEP.Slot				= 3			-- Slot in the weapon selection menu.  Subtract 1, as this starts at 0.
SWEP.SlotPos			= 70			-- Position in the slot
SWEP.AutoSwitchTo		= true		-- Auto switch to if we pick it up
SWEP.AutoSwitchFrom		= true		-- Auto switch from if you pick up a better weapon
SWEP.Weight				= 80			-- This controls how "good" the weapon is for autopickup.

SWEP.MuzzleAttachment			= "muzzle_flash" 		-- Should be "1" for CSS models or "muzzle" for hl2 models
SWEP.ShellAttachment			= "shell" 		-- Should be "2" for CSS models or "shell" for hl2 models
SWEP.MuzzleFlashEffect = ( TFA and TFA.YanKys_Realistic_Muzzleflashes ) and "tfa_muzzleflash_lmg" or "tfa_muzzleflash_rifle"
SWEP.EjectionSmokeEnabled = true --Disable automatic ejection smoke

--[[WEAPON HANDLING]]--
SWEP.Primary.Sound = Sound("mg34_shot") -- This is the sound of the weapon, when you shoot.
SWEP.Primary.SilencedSound = Sound("mg34_supp") -- This is the sound of the weapon, when silenced.
SWEP.Primary.PenetrationMultiplier = 1 --Change the amount of something this gun can penetrate through
SWEP.Primary.Damage = 41 -- Damage, in standard damage points.
SWEP.Primary.DamageTypeHandled = true --true will handle damagetype in base
SWEP.Primary.DamageType = nil --See DMG enum.  This might be DMG_SHOCK, DMG_BURN, DMG_BULLET, etc.  Leave nil to autodetect.  DMG_AIRBOAT opens doors.
SWEP.Primary.Force = nil --Force value, leave nil to autocalc
SWEP.Primary.Knockback = 0 --Autodetected if nil; this is the velocity kickback
SWEP.Primary.NumShots = 1 --The number of shots the weapon fires.  SWEP.Shotgun is NOT required for this to be >1.
SWEP.Primary.Automatic = true -- Automatic/Semi Auto
SWEP.Primary.RPM_Displayed = 750 -- This is in Rounds Per Minute / RPM
SWEP.Primary.RPM = 750 -- This is in Rounds Per Minute / RPM
SWEP.Primary.DryFireDelay = nil --How long you have to wait after firing your last shot before a dryfire animation can play.  Leave nil for full empty attack length.  Can also use SWEP.StatusLength[ ACT_VM_BLABLA ]
SWEP.Primary.BurstDelay = nil -- Delay between bursts, leave nil to autocalculate
SWEP.FiresUnderwater = false
SWEP.Shotgun = false
SWEP.ShotgunStartAnimShell = false

--Miscelaneous Sounds
SWEP.IronInSound = Sound("weap_lm_mgolf34.AdsUp") --Sound to play when ironsighting in?  nil for default
SWEP.IronOutSound = Sound("weap_lm_mgolf34.AdsDown") --Sound to play when ironsighting out?  nil for default
--Silencing
SWEP.CanBeSilenced = false --Can we silence?  Requires animations.
SWEP.Silenced = false --Silenced by default?
-- Selective Fire Stuff
SWEP.SelectiveFire = true --Allow selecting your firemode?
SWEP.DisableBurstFire = false --Only auto/single?
SWEP.OnlyBurstFire = false --No auto, only burst/single?
--Ammo Related
SWEP.Primary.ClipSize = 50 -- This is the size of a clip
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 3	-- Bullets you start with
SWEP.Primary.Ammo = "ar2" -- What kind of ammo.  Options, besides custom, include pistol, 357, smg1, ar2, buckshot, slam, SniperPenetratedRound, and AirboatGun.
SWEP.Primary.AmmoConsumption = 1 --Ammo consumed per shot
--Pistol, buckshot, and slam like to ricochet. Use AirboatGun for a light metal peircing shotgun pellets
SWEP.DisableChambering = true --Disable round-in-the-chamber
--Recoil Related
SWEP.Primary.KickUp = 1.0 -- This is the maximum upwards recoil (rise)
SWEP.Primary.KickDown = 0.0 -- This is the maximum downwards recoil (skeet)
SWEP.Primary.KickHorizontal = 0.2 -- This is the maximum sideways recoil (no real term)
SWEP.Primary.StaticRecoilFactor = 1 --Amount of recoil to directly apply to EyeAngles.  Enter what fraction or percentage (in decimal form) you want.  This is also affected by a convar that defaults to 0.5.
--Firing Cone Related
SWEP.Primary.Spread = 0.005 --This is hip-fire acuracy.  Less is more (1 is horribly awful, .0001 is close to perfect)
SWEP.Primary.IronAccuracy = 0.0010 -- Ironsight accuracy, should be the same for shotguns
--Unless you can do this manually, autodetect it.  If you decide to manually do these, uncomment this block and remove this line.
SWEP.Primary.SpreadMultiplierMax = 1.9 --How far the spread can expand when you shoot. Example val: 2.5
SWEP.Primary.SpreadIncrement = 1.10 --What percentage of the modifier is added on, per shot.  Example val: 1/3.5
SWEP.Primary.SpreadRecovery = 4 --How much the spread recovers, per second. Example val: 3
--Range Related
SWEP.Primary.Range = (1250 * 16) -- The distance the bullet can travel in source units.  Set to -1 to autodetect based on damage/rpm.
SWEP.Primary.RangeFalloff = 0.10 -- The percentage of the range the bullet damage starts to fall off at.  Set to 0.8, for example, to start falling off after 80% of the range.
--Penetration Related
SWEP.MaxPenetrationCounter = 6 --The maximum number of ricochets.  To prevent stack overflows.
--Misc
SWEP.IronRecoilMultiplier = 0.7 --Multiply recoil by this factor when we're in ironsights.  This is proportional, not inversely.
SWEP.CrouchAccuracyMultiplier = 0.9 --Less is more.  Accuracy * 0.5 = Twice as accurate, Accuracy * 0.1 = Ten times as accurate
SWEP.IronSightTime = 0.34

--[[VIEWMODEL]]--
SWEP.ViewModel			= "models/weapons/c_mw_mg34.mdl" --Viewmodel path
SWEP.ViewModelFOV			= 70		-- This controls how big the viewmodel looks.  Less is more.
SWEP.ViewModelFlip			= false		-- Set this to true for CSS models, or false for everything else (with a righthanded viewmodel.)
SWEP.UseHands = true --Use gmod c_arms system.
SWEP.VMPos = Vector(0, 0, 0) --The viewmodel positional offset, constantly.  Subtract this from any other modifications to viewmodel position.
SWEP.VMAng = Vector(0, 0, 0) --The viewmodel angular offset, constantly.   Subtract this from any other modifications to viewmodel angle.
SWEP.VMPos_Additive = false --Set to false for an easier time using VMPos. If true, VMPos will act as a constant delta ON TOP OF ironsights, run, whateverelse
SWEP.CenteredPos = nil --The viewmodel positional offset, used for centering.  Leave nil to autodetect using ironsights.
SWEP.CenteredAng = nil --The viewmodel angular offset, used for centering.  Leave nil to autodetect using ironsights.

--[[WORLDMODEL]]--
SWEP.WorldModel			= "models/weapons/w_mw_mg34.mdl" --Wmodel path
SWEP.Bodygroups_W = {

}
SWEP.HoldType = "ar2"

--[[SPRINTING]]--
SWEP.RunSightsPos = Vector(0, 0, 0)
SWEP.RunSightsAng = Vector(0, 0, 0)
SWEP.SafetyPos = Vector(5.579, 1.231, 0)
SWEP.SafetyAng = Vector(-8.478, 21.715, 0)

SWEP.CrouchPos = Vector(-0.008, 0, -0.53)
SWEP.CrouchAng = Vector(0, 2.818, -12.629)

--[[IRONSIGHTS]]--
SWEP.data = {}
SWEP.data.ironsights = 1 --Enable Ironsights
SWEP.Secondary.IronFOV = 75 -- How much you 'zoom' in. Less is more!  Don't have this be <= 0.  A good value for ironsights is like 70.
SWEP.IronSightsPos = Vector(-4.28, -0.732, 1.14)
SWEP.IronSightsAng = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_Kobra = Vector(-4.24, -2, 0.32)
SWEP.IronSightsAng_Kobra = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_EOTech = Vector(-4.24, -2, 0.05)
SWEP.IronSightsAng_EOTech = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_RDS = Vector(-4.24, -2, 0.05)
SWEP.IronSightsAng_RDS = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_MONOC = Vector(-4.25, -2, 0.47)
SWEP.IronSightsAng_MONOC = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_AIMOP = Vector(-4.26, -2, 0.6)
SWEP.IronSightsAng_AIMOP = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_MINI = Vector(-4.26, -2, 0.25)
SWEP.IronSightsAng_MINI = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_OPE = Vector(-4.26, -2, 0.53)
SWEP.IronSightsAng_OPE = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_LP = Vector(-4.25, -2, 0.25)
SWEP.IronSightsAng_LP = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_VIP = Vector(-4.24, -2, 0.04)
SWEP.IronSightsAng_VIP = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_SOLO = Vector(-4.24, -2, 0.3)
SWEP.IronSightsAng_SOLO = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_CORP = Vector(-4.23, -2, -0.045)
SWEP.IronSightsAng_CORP = Vector(0.3, 0, 3.789)

SWEP.IronSightsPos_PBX = Vector(-4.23, -2, 0.1)
SWEP.IronSightsAng_PBX = Vector(0.3, 0, 3.789)

--[[INSPECTION]]--
SWEP.InspectPos = Vector(7.42, -1.971, -0.57)
SWEP.InspectAng = Vector(13.553, 36.013, 3.073)

--[[VIEWMODEL BLOWBACK]]--
SWEP.BlowbackEnabled = false --Enable Blowback?
SWEP.BlowbackVector = Vector(0,-1,0) --Vector to move bone <or root> relative to bone <or view> orientation.
SWEP.BlowbackCurrentRoot = 0 --Amount of blowback currently, for root
SWEP.BlowbackCurrent = 0 --Amount of blowback currently, for bones
SWEP.Blowback_Only_Iron = true --Only do blowback on ironsights
SWEP.Blowback_PistolMode = false --Do we recover from blowback when empty?
SWEP.Blowback_Shell_Enabled = true --Shoot shells through blowback animations
SWEP.Blowback_Shell_Effect = "ShellEject"--Which shell effect to use
--[[VIEWMODEL ANIMATION HANDLING]]--
SWEP.AllowViewAttachment = true --Allow the view to sway based on weapon attachment while reloading or drawing, IF THE CLIENT HAS IT ENABLED IN THEIR CONVARS.

--Shell eject override
SWEP.LuaShellEject = true --Enable shell ejection through lua?
SWEP.LuaShellEjectDelay = 0.01 --The delay to actually eject things
SWEP.LuaShellEffect = "RifleShellEject"

--[[EVENT TABLE]]--
SWEP.EventTable = {
	[ACT_VM_DRAW_DEPLOYED] = {
	    {time = 1 / 35, type = "sound", value = Sound("weap_lm_mgolf34.FirstRaiseMovement")},
		{time = 1.99 / 35, type = "sound", value = Sound("weap_lm_mgolf34.FirstRaiseStart")},
		{time = 30 / 30, type = "sound", value = Sound("weap_lm_mgolf34.FirstRaiseBoltBack")},
		{time = 44 / 30, type = "sound", value = Sound("weap_lm_mgolf34.FirstRaiseBoltForward")},
		{time = 59 / 30, type = "sound", value = Sound("weap_lm_mgolf34.FirstRaiseEnd")},		
	},
	[ACT_VM_DRAW] = {
	    {time = 1 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Start")},
	    {time = 19.3 / 30, type = "sound", value = Sound("weap_lm_mgolf34.RaiseSettle")},	
	},
	[ACT_VM_HOLSTER] = {
	    {time = 1 / 30, type = "sound", value = Sound("weap_lm_mgolf34.RaiseUp")},
	},
	[ACT_VM_FIDGET] = {
	    {time = 3 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Inspect1")},
	    {time = 58 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Inspect2")},
	    {time = 124 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Inspect3")},
	},	
	["menu_in"] = {
	    {time = 3 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Inspect1")},
	},
	["menu_out"] = {
	    {time = 9 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Inspect2")},
	    {time = 78 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Inspect3")},
	},
	[ACT_VM_RELOAD] = {
		{time = 1 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Start")},
		{time = 31 / 30, type = "sound", value = Sound("weap_lm_mgolf34.BoltBack")},
		{time = 44 / 30, type = "sound", value = Sound("weap_lm_mgolf34.BoltForward")},
		{time = 65 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Open")},
		{time = 75 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Movement4")},
		{time = 101.8 / 30, type = "sound", value = Sound("weap_lm_mgolf34.MagOff")},
		{time = 143 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Movement5")},
		{time = 147.3 / 30, type = "sound", value = Sound("weap_lm_mgolf34.MagOn")},
		{time = 180 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Movement3")},
		{time = 190 / 30, type = "sound", value = Sound("weap_lm_mgolf34.PlaceBelt")},
		{time = 237 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Close")},
		{time = 240 / 30, type = "sound", value = Sound("weap_lm_mgolf34.Movement7")},
		{time = 259 / 30, type = "sound", value = Sound("weap_lm_mgolf34.End")},	
    },
	[ACT_VM_RELOAD_EMPTY] = {
	    {time = 1 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyStart")},
        {time = 33 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyBoltBack")},
        {time = 42.5 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyBoltForward")},
		{time = 60 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyOpen")},
		{time = 83.5 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyMovement4")},
		{time = 103 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyMagOff")},
		{time = 140 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyMovement2")},
		{time = 152 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyMagOn")},
		{time = 179.5 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyMovement5")},
        {time = 194.5 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyPlaceBelt")},
        {time = 228.9 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyClose")},
        {time = 238 / 30, type = "sound", value = Sound("weap_lm_mgolf34.EmptyEnd")},			
		
    },	
	
}

SWEP.StatusLengthOverride = {
	[ACT_VM_RELOAD] = 240 / 30,
	[ACT_VM_RELOAD_EMPTY] = 230 / 30,
}

SWEP.SequenceLengthOverride = {
	[ACT_VM_RELOAD]  = 271 / 30,
	[ACT_VM_RELOAD_EMPTY] = 271 / 30,
}


SWEP.Sights_Mode = TFA.Enum.LOCOMOTION_LUA -- ANI = mdl, HYBRID = lua but continue idle, Lua = stop mdl animation
SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_ANI -- ANI = mdl, HYBRID = ani + lua, Lua = lua only
SWEP.Customize_Mode = TFA.Enum.LOCOMOTION_ANI
SWEP.SprintBobMult = 0
SWEP.Idle_Mode = TFA.Enum.IDLE_BOTH --TFA.Enum.IDLE_DISABLED = no idle, TFA.Enum.IDLE_LUA = lua idle, TFA.Enum.IDLE_ANI = mdl idle, TFA.Enum.IDLE_BOTH = TFA.Enum.IDLE_ANI + TFA.Enum.IDLE_LUA
SWEP.Idle_Blend = 0.25 --Start an idle this far early into the end of a transition
SWEP.Idle_Smooth = 0.05 --Start an idle this far early into the end of another animation

--MDL Animations Below
SWEP.IronAnimation = {
	["shoot"] = {
		["type"] = TFA.Enum.ANIMATION_ACT, --Sequence or act
		["value"] = ACT_VM_PRIMARYATTACK_1, --Number for act, String/Number for sequence
	},
}

SWEP.SprintAnimation = {
	["loop"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, -- Sequence or act
		["value"] = "sprint_loop", -- Number for act, String/Number for sequence
		["value_empty"] = "sprint_loop",
		["is_idle"] = true
	}
}

SWEP.CustomizeAnimation = {
	["in"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, -- Sequence or act
		["value"] = "menu_in", -- Number for act, String/Number for sequence
		["transition"] = true
	},
	["loop"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, -- Sequence or act
		["value"] = "menu_loop", -- Number for act, String/Number for sequence
		["is_idle"] = true,
		["transition"] = true
	},
	["out"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, -- Sequence or act
		["value"] = "menu_out", -- Number for act, String/Number for sequence
		["transition"] = true
	}
}

SWEP.ViewModelBoneMods = {
	["j_mag1"] = { scale = Vector(0.9, 0.9, 0.9), pos = Vector(0, -0.3, 0), angle = Angle(0, 0, 0) },
	["j_mag_handle"] = { scale = Vector(0.9, 0.9, 0.9), pos = Vector(0.3, 0.1, -0.35), angle = Angle(0, 0, 0) },
	["j_mag_lever"] = { scale = Vector(1.05, 1.05, 1.05), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
}

SWEP.WorldModelBoneMods = {
	["tag_weapon"] = { scale = Vector(1.2, 1.2, 1.2), pos = Vector(1, -0.7, 0), angle = Angle(0, 0, 0) },
}

SWEP.VElements = {
    ["sight_monocle"] = { type = "Model", model = "models/weapons/mw/common/si_monocle.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_aimop"] = { type = "Model", model = "models/weapons/mw/common/si_aimop.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["mw_rail"] = { type = "Model", model = "models/weapons/mw/common/si_mini_rail.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_mini"] = { type = "Model", model = "models/weapons/mw/common/si_mini.mdl", bone = "tag_reflex", rel = "mw_rail", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "",bonemerge = true, skin = 0, bodygroup = {} },
	["sight_operator"] = { type = "Model", model = "models/weapons/mw/common/si_operator.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_lp945"] = { type = "Model", model = "models/weapons/mw/common/si_lp945.mdl", bone = "tag_reflex", rel = "mw_rail", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "",bonemerge = true, skin = 0, bodygroup = {} },
	["sight_solozero"] = { type = "Model", model = "models/weapons/mw/common/si_solozero.mdl", bone = "tag_reflex", rel = "mw_rail", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "",bonemerge = true, skin = 0, bodygroup = {} },
	["sight_viper"] = { type = "Model", model = "models/weapons/mw/common/si_viper.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_corp_combat"] = { type = "Model", model = "models/weapons/mw/common/si_corp_combat.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_pbx7"] = { type = "Model", model = "models/weapons/mw/common/si_pbx7.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -1.101, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["flashlight"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_flashlight_norail.mdl", bone = "tag_weapon", rel = "", pos = Vector(19.075, 1.86, 2.2), angle = Angle(0, 0, 0), size = Vector(1.067, 1.067, 1.067), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["laser"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_laser_norail.mdl", bone = "tag_weapon", rel = "", pos = Vector(19.075, 1.86, 2.2), angle = Angle(0, 0, 0), size = Vector(1.067, 1.067, 1.067), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["laser_beam"] = { type = "Model", model = "models/tfa/lbeam.mdl", bone = "A_Beam", rel = "laser", pos = Vector(0,0,0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = false, active = false },

   ["sights_folded"] = {
        type = "Model",
        model = "models/weapons/c_mw_mg34_iron.mdl",
        bone = "tag_weapon",
        rel = "",
        pos = Vector(0.3, 0.36, -0.1),
        angle = Angle(0, 0, 0),
        size = Vector(1, 1, 1),
        color = Color(255, 255, 255, 255),
        surpresslightning = false,
        material = "",
        skin = 0,
        bodygroup = {
            [0] = 0
        },
        bonemerge = true,
        active = true
    },
    ["barrel"] = {
        type = "Model",
        model = "models/weapons/c_mw_mg34_barrel.mdl",
        bone = "tag_weapon",
        rel = "",
        pos = Vector(0.3, 0.36, -0.1),
        angle = Angle(0, 0, 0),
        size = Vector(1, 1, 1),
        color = Color(255, 255, 255, 255),
        surpresslightning = false,
        material = "",
        skin = 0,
        bodygroup = {
            [0] = 0
        },
        bonemerge = true,
        active = true
    },
    ["sight_kobra"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_optic_kobra_m.mdl", bone = "j_lid_release", rel = "", pos = Vector(-9, -1.101, -0.022), angle = Angle(180, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },

    ["sight_kobra_lens"] = (TFA.INS2 and TFA.INS2.GetHoloSightReticle) and TFA.INS2.GetHoloSightReticle("sight_kobra") or nil,
    ["sight_eotech"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_optic_eotech_m.mdl", bone = "j_lid_release", rel = "", pos = Vector(-9, -1.101, -0.022), angle = Angle(180, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },

    ["sight_eotech_lens"] = (TFA.INS2 and TFA.INS2.GetHoloSightReticle) and TFA.INS2.GetHoloSightReticle("sight_eotech") or nil,
    ["sight_rds"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_optic_aimpoint_m.mdl", bone = "j_lid_release", rel = "", pos = Vector(-9, -1.101, -0.022), angle = Angle(180, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },

    ["sight_rds_lens"] = (TFA.INS2 and TFA.INS2.GetHoloSightReticle) and TFA.INS2.GetHoloSightReticle("sight_rds") or nil,
}

SWEP.WElements = {
	    ["sight_monocle"] = { type = "Model", model = "models/weapons/mw/common/si_monocle.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_aimop"] = { type = "Model", model = "models/weapons/mw/common/si_aimop.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_mini"] = { type = "Model", model = "models/weapons/mw/common/si_mini.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "",bonemerge = false, skin = 0, bodygroup = {} },
	["sight_operator"] = { type = "Model", model = "models/weapons/mw/common/si_operator.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_lp945"] = { type = "Model", model = "models/weapons/mw/common/si_lp945.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "",bonemerge = false, skin = 0, bodygroup = {} },
	["sight_solozero"] = { type = "Model", model = "models/weapons/mw/common/si_solozero.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "",bonemerge = false, skin = 0, bodygroup = {} },
	["sight_viper"] = { type = "Model", model = "models/weapons/mw/common/si_viper.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_corp_combat"] = { type = "Model", model = "models/weapons/mw/common/si_corp_combat.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["sight_pbx7"] = { type = "Model", model = "models/weapons/mw/common/si_pbx7.mdl", bone = "j_lid_release", rel = "", pos = Vector(-7.7, -0.8, -0.022), angle = Angle(-90, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["flashlight"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_flashlight_norail.mdl", bone = "tag_weapon", rel = "", pos = Vector(20, 1.5, 3.9), angle = Angle(0, 0, 0), size = Vector(0.8, 0.8, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["laser"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_laser_norail.mdl", bone = "tag_weapon", rel = "", pos = Vector(20, 1.5, 3.9), angle = Angle(0, 0, 0), size = Vector(0.8, 0.8, 0.8), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },
	["laser_beam"] = { type = "Model", model = "models/tfa/lbeam.mdl", bone = "A_Beam", rel = "laser", pos = Vector(0,0,0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = false, active = false },

    ["sights_folded"] = { type = "Model", model = "models/weapons/c_mw_mg34_iron.mdl", bone = "tag_weapon", rel = "", pos = Vector(-6.752, -3.691, 6.5), angle = Angle(0, 0, 0), size = Vector(1, 1, 1), color = Color(255, 255, 255, 255), surpresslightning = false,active = true, material = "", skin = 0, bodygroup = {} },

    ["sight_kobra"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_optic_kobra_m.mdl", bone = "j_lid_release", rel = "", pos = Vector(-9, -0.8, -0.022), angle = Angle(180, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },

    ["sight_kobra_lens"] = (TFA.INS2 and TFA.INS2.GetHoloSightReticle) and TFA.INS2.GetHoloSightReticle("sight_kobra") or nil,
    ["sight_eotech"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_optic_eotech_m.mdl", bone = "j_lid_release", rel = "", pos = Vector(-9, -0.8, -0.022), angle = Angle(180, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },

    ["sight_eotech_lens"] = (TFA.INS2 and TFA.INS2.GetHoloSightReticle) and TFA.INS2.GetHoloSightReticle("sight_eotech") or nil,
    ["sight_rds"] = { type = "Model", model = "models/weapons/tfa_ins2/upgrades/a_optic_aimpoint_m.mdl", bone = "j_lid_release", rel = "", pos = Vector(-9, -0.8, -0.022), angle = Angle(180, 0, -90), size = Vector(1.4, 1.4, 1.4), color = Color(255, 255, 255, 255), surpresslightning = false,active = false, material = "", skin = 0, bodygroup = {} },

    ["sight_rds_lens"] = (TFA.INS2 and TFA.INS2.GetHoloSightReticle) and TFA.INS2.GetHoloSightReticle("sight_rds") or nil,
}

SWEP.CameraAttachmentScale = 1.5

SWEP.MoveSpeed = 0.55
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.55

SWEP.Bodygroups_V       = {
	[1] = 0,
}

SWEP.Attachments = {
    [2] = { atts = { "mw2019_si_monocle","mw2019_si_aimop","mw2019_si_mini","mw2019_si_operator","mw2019_si_lp945","mw2019_si_viper","mw2019_si_solozero","mw2019_si_corp_combat","mw2019_si_pbx7","ins2_si_kobra", "ins2_si_eotech", "ins2_si_rds" } },
	[3] = { offset = { 0, 0 }, atts = { "mg34_barrel"}, order = 1 },
	[4] = { offset = { 0, 0 }, atts = { "mg34_light_stock","mg34_no_stock"}, order = 5 },
	[5] = { offset = { 0, 0 }, atts = { "ins2_ub_laser","ins2_ub_flashlight"}, order = 4 },
	[6] = { offset = { 0, 0 }, atts = { "am_match","am_magnum"}, order = 6 },
}

SWEP.MuzzleAttachmentSilenced = "muzzle_flash2"

SWEP.LaserSightModAttachment = 1
SWEP.LaserSightModAttachmentWorld = 1
SWEP.LaserDotISMovement = true