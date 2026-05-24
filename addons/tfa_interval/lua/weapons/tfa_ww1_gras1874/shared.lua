-- Variables that are used on both client and server
SWEP.Gun = ("tfa_ww1_gras1874") -- must be the name of your swep but NO CAPITALS!
SWEP.Category				= "TFA Interval | Винтовки" --Category where you will find your weapons
SWEP.MuzzleAttachment			= "1" 	-- Should be "1" for CSS models or "muzzle" for hl2 models
SWEP.ShellAttachment			= "shell" 	-- Should be "2" for CSS models or "1" for hl2 models
SWEP.Manufacturer = "Manufacture d'armes de Saint-Étienne & Steyr" --Gun Manufactrer (e.g. Hoeckler and Koch )
SWEP.Author				= "The Master MLG"
SWEP.Contact				= ""
SWEP.Purpose				= "A rifle that wasn't that overflowingly employed in the WW1 but the weapon made it somehow. Yet, it was sparsely used at the outbreak of the war, and, it was disposed of promptly in 1915. Addedly, the conjecture that the weapon's development was built upon, was certainly because the french wanted to compete with the rest of rifles that were being issued to other empires at the time. For instance, The Martini Henri rifle by Britain's side, and, the much-loved Mauser Model 1871 rubbing off such highhandedness by Germany's side."
SWEP.Instructions				= ""
SWEP.PrintName				= "Gras 1874"		-- Weapon name (Shown on HUD)	
SWEP.Slot				= 3				-- Slot in the weapon selection menu
SWEP.SlotPos				= 3			-- Position in the slot
SWEP.DrawAmmo				= true		-- Should draw the default HL2 ammo counter
SWEP.DrawWeaponInfoBox		= false		-- Should draw the weapon info box
SWEP.BounceWeaponIcon   	= false		-- Should the weapon icon bounce?
SWEP.DrawCrosshair			= true		-- set false if you want no crosshair
SWEP.Weight					= 35		-- rank relative ot other weapons. bigger is better
SWEP.AutoSwitchTo			= true		-- Auto switch to if we pick it up
SWEP.AutoSwitchFrom			= true		-- Auto switch from if you pick up a better weapon
SWEP.HoldType 				= "ar2"		-- how others view you carrying the weapon
-- normal melee melee2 fist knife smg ar2 pistol rpg physgun grenade shotgun crossbow slam passive 
-- you're mostly going to use ar2, smg, shotgun or pistol. rpg makes for good sniper rifles

SWEP.ViewModelFOV			= 72
SWEP.ViewModelFlip			= false
SWEP.ViewModel				= "models/weapons/v_ww1_grass1874.mdl"	-- Weapon view model
SWEP.WorldModel				= "models/weapons/w_gras1874.mdl"	-- Weapon world model
SWEP.Base				= "tfa_bash_base" --the Base this weapon will work on. PLEASE RENAME THE BASE! 
SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true
SWEP.FiresUnderwater = false
SWEP.ShowWorldModel			= true
SWEP.UseHands = true
SWEP.Type = "Bolt Action Rifle"

SWEP.MoveSpeed = 0.7
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.7

SWEP.Primary.Sound			= Sound("weapons/tfa_ww1_gras1874/gras1874-1.wav")
SWEP.Primary.RPM			= 255			-- This is in Rounds Per Minute
SWEP.Primary.ClipSize			= 1	-- Size of a clip
SWEP.Primary.DefaultClip		= 25		-- Bullets you start with
SWEP.Primary.KickUp			= 7.0		-- Maximum up recoil (rise)
SWEP.Primary.KickDown			= 0.0		-- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal		= 0.2		-- Maximum up recoil (stock)
SWEP.Primary.Automatic			= false	-- Automatic = true; Semi Auto = false
SWEP.Primary.Ammo			= "SniperPenetratedRound"			-- pistol, 357, smg1, ar2, buckshot, slam, SniperPenetratedRound, AirboatGun
SWEP.Primary.StaticRecoilFactor = 1
SWEP.IronRecoilMultiplier = 1

SWEP.Shotgun = true --Enable shotgun style reloading.
SWEP.ShellTime			= nil

SWEP.Attachments = {
                        [1] = { offset = { 0, 0 }, atts = { "tfa_sword_bayonet_gras" }, order = 2 }
}

-- Pistol, buckshot, and slam always ricochet. 
--Use AirboatGun for a light metal peircing shotgun pellets
SWEP.SelectiveFire		= FALSE	

SWEP.data 				= {}				--The starting firemode

SWEP.Primary.Damage		= 105	-- Base damage per bullet
SWEP.Primary.Spread		= 0.0008	-- Define from-the-hip accuracy 1 is terrible, .0001 is exact)
SWEP.Primary.IronAccuracy = 0.0008 -- Ironsight accuracy, should be the same for shotguns
SWEP.Secondary.IronFOV			= 57		-- How much you 'zoom' in. Less is more!

-- Enter iron sight info and bone mod info below
SWEP.IronSightsPos = Vector(-2.425, 0, 0.839)
SWEP.IronSightsAng = Vector(0.904, -0.04, 0)
SWEP.InspectPos = Vector(2.394, -3.77, -0.412)
SWEP.InspectAng = Vector(1.488, 8.663, 0)
SWEP.FireModeName = "Bolt-Action"

SWEP.Offset = {
	Pos = {
		Up = -2.35,
		Right = 0.114,
		Forward = 13.1
	},
	Ang = {
		Up = 0,
		Right = -12,
		Forward = 180
	},
	Scale = 0.9
} --Procedural world model animation, defaulted for CS:S purposes.

SWEP.VElements = {
                        ["bayonet"] = { type = "Model", model = "models/weapons/upgrades/v_ww1_grass1874_bayonet.mdl", bone = "Root", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false }
}

SWEP.WElements = {
	["ref"] = { type = "Model", model = SWEP.WorldModel, bone = "oof", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.9, 0.9, 0.9), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false },
              ["bayonet"] = { type = "Model", model = "models/weapons/upgrades/w_gras1874_bayonet.mdl", bone = "W_WEP_SPEC", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false }
}

SWEP.Idle_Mode = TFA.Enum.IDLE_BOTH --TFA.Enum.IDLE_DISABLED = no idle, TFA.Enum.IDLE_LUA = lua idle, TFA.Enum.IDLE_ANI = mdl idle, TFA.Enum.IDLE_BOTH = TFA.Enum.IDLE_ANI + TFA.Enum.IDLE_LUA

SWEP.Secondary.BashDamage = 45
SWEP.DisableChambering = true

SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_ANI -- ANI = mdl, HYBRID = ani + lua, Lua = lua only

SWEP.SprintAnimation = {
	["loop"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, --Sequence or act
		["value"] = "base_sprint", --Number for act, String/Number for sequence
                             ["value_empty"] = "base_sprint_empty", --Number for act, String/Number for sequence
		["is_idle"] = true
	}
}

SWEP.PumpAction = {
	["type"] = TFA.Enum.ANIMATION_ACT, --Sequence or act
	["value"] = ACT_VM_PULLBACK_LOW, --Number for act, String/Number for sequence
	["value_is"] = ACT_VM_PULLBACK_HIGH
}	