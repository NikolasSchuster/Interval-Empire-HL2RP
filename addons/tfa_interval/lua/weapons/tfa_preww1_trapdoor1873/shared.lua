-- Variables that are used on both client and server
SWEP.Gun = ("tfa_preww1_trapdoor1873") -- must be the name of your swep but NO CAPITALS!
SWEP.Category				= "TFA Interval | Винтовки" --Category where you will find your weapons
SWEP.MuzzleAttachment			= "1" 	-- Should be "1" for CSS models or "muzzle" for hl2 models
SWEP.ShellAttachment			= "shell" 	-- Should be "2" for CSS models or "1" for hl2 models
SWEP.Manufacturer = "Springfield" --Gun Manufactrer (e.g. Hoeckler and Koch )
SWEP.Author				= "The Master MLG"
SWEP.Contact				= ""
SWEP.Purpose				= "The first breech-loading rifle that the USA tightened hold on. A rifle that wouldn't overachieve that preconized but allegedly plauditory lushness that was somehow foreboded to be brought into bear. its ad libitum utilization as a standard-issue rifle wasn't daintily and overzealously intumesced for that many years. Rather, it was notoriously and per curiam shut out with such turgidity forasmuch as that the army whereby this was rifle was hintingly seared, didn't really expect it to hold fast to that stroppy annealment they fancifully convivialized about before the conception thereof. Albeit it thusly passed the torch to its other variant (which would be brought to fruition in 1884) that was on a par with it vis-à-vis cadaverous hominess and gimmicks. howbeit, as time flowed on, that variant with some spiffy pregivenness forehanded, was vixenishly ditched therewithal. Upon being resultingly foisted upon quite the hoicked bemirement for the defacing crevasse on their army's accouterments, another weapon would be outputted and integrated in the USA army, even though, i won't simply be skewed towards evincing its name."
SWEP.Instructions				= ""
SWEP.PrintName				= "Trapdoor 1873"		-- Weapon name (Shown on HUD)	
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

SWEP.ViewModelFOV			= 68
SWEP.ViewModelFlip			= false
SWEP.ViewModel				= "models/weapons/v_trapdoor_1884.mdl"	-- Weapon view model
SWEP.WorldModel				= "models/weapons/w_preww1_trapdoor1873.mdl"	-- Weapon world model
SWEP.Base				= "tfa_bash_base" --the Base this weapon will work on. PLEASE RENAME THE BASE! 
SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true
SWEP.FiresUnderwater = false
SWEP.ShowWorldModel			= true
SWEP.UseHands = true
SWEP.Type = "Breech-loading rifle"

SWEP.MoveSpeed = 0.80
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.80

SWEP.Primary.Sound			= Sound("weapons/tfa_preww1_trapdoor1873/trapdoor-1.wav")
SWEP.Primary.RPM			= 255			-- This is in Rounds Per Minute
SWEP.Primary.ClipSize			= 1	-- Size of a clip
SWEP.Primary.DefaultClip		= 10		-- Bullets you start with
SWEP.Primary.KickUp			= 8.0		-- Maximum up recoil (rise)
SWEP.Primary.KickDown			= 0.0		-- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal		= 0.2		-- Maximum up recoil (stock)
SWEP.Primary.Automatic			= false	-- Automatic = true; Semi Auto = false
SWEP.Primary.Ammo			= "SniperPenetratedRound"			-- pistol, 357, smg1, ar2, buckshot, slam, SniperPenetratedRound, AirboatGun
SWEP.Primary.StaticRecoilFactor = 1
SWEP.IronRecoilMultiplier = 1

-- Pistol, buckshot, and slam always ricochet. 
--Use AirboatGun for a light metal peircing shotgun pellets
SWEP.SelectiveFire		= FALSE	

SWEP.data 				= {}				--The starting firemode

SWEP.Primary.Damage		= 125	-- Base damage per bullet
SWEP.Primary.Spread		= 0.0009	-- Define from-the-hip accuracy 1 is terrible, .0001 is exact)
SWEP.Primary.IronAccuracy = 0.0009 -- Ironsight accuracy, should be the same for shotguns
SWEP.Secondary.IronFOV			= 60		-- How much you 'zoom' in. Less is more!

-- Enter iron sight info and bone mod info below
SWEP.IronSightsPos = Vector(-2.937, 0, 1.565)
SWEP.IronSightsAng = Vector(0.316, 0, 0)
SWEP.RunSightsPos = Vector(1.955, 0, 0.587)
SWEP.RunSightsAng = Vector(-7.119, 10.322, 0)
SWEP.InspectPos = Vector(3.484, -1.869, -1.507)
SWEP.InspectAng = Vector(9.427, 18.336, 0)
SWEP.FireModeName = "Breech-Loading"

SWEP.Offset = {
	Pos = {
		Up = -2.6,
		Right = 0.964,
		Forward = 11.6
	},
	Ang = {
		Up = 0,
		Right = -16,
		Forward = 180
	},
	Scale = 1
} --Procedural world model animation, defaulted for CS:S purposes.

SWEP.WElements = {
	["ref"] = { type = "Model", model = SWEP.WorldModel, bone = "oof", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.9, 0.9, 0.9), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false },
              ["bayonet"] = { type = "Model", model = "models/weapons/upgrades/w_gras1874_bayonet.mdl", bone = "W_WEP_SPEC", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false }
}

SWEP.Idle_Mode = TFA.Enum.IDLE_BOTH --TFA.Enum.IDLE_DISABLED = no idle, TFA.Enum.IDLE_LUA = lua idle, TFA.Enum.IDLE_ANI = mdl idle, TFA.Enum.IDLE_BOTH = TFA.Enum.IDLE_ANI + TFA.Enum.IDLE_LUA

SWEP.Secondary.BashDamage = 55
SWEP.DisableChambering = true