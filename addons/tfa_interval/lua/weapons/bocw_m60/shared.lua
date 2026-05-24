-- Variables that are used on both client and server
SWEP.Gun = ("bocw_m60") -- must be the name of your swep but NO CAPITALS!
SWEP.Category				= "TFA Interval | Пулемёты" --Category where you will find your weapons
SWEP.MuzzleAttachment			= "1" 	-- Should be "1" for CSS models or "muzzle" for hl2 models
SWEP.ShellAttachment			= "2" 	-- Should be "2" for CSS models or "1" for hl2 models
SWEP.Author				= "Laby"
SWEP.Contact				= ""
SWEP.Purpose				= "Silencing the trees"
SWEP.PrintName				= "M60"		-- Weapon name (Shown on HUD)	
SWEP.Slot				= 2				-- Slot in the weapon selection menu
SWEP.SlotPos				= 3			-- Position in the slot
SWEP.DrawAmmo				= true		-- Should draw the default HL2 ammo counter
SWEP.DrawWeaponInfoBox		= true		-- Should draw the weapon info box
SWEP.BounceWeaponIcon   	= false		-- Should the weapon icon bounce?
SWEP.DrawCrosshair			= true		-- set false if you want no crosshair
SWEP.Weight					= 35		-- rank relative ot other weapons. bigger is better
SWEP.AutoSwitchTo			= true		-- Auto switch to if we pick it up
SWEP.AutoSwitchFrom			= true		-- Auto switch from if you pick up a better weapon
SWEP.HoldType 				= "ar2"		-- how others view you carrying the weapon
SWEP.Type = "The Pig"
-- normal melee melee2 fist knife smg ar2 pistol rpg physgun grenade shotgun crossbow slam passive 
-- you're mostly going to use ar2, smg, shotgun or pistol. rpg makes for good sniper rifles

SWEP.ViewModelFOV			= 75
SWEP.ViewModelFlip			= false
SWEP.ViewModel				= "models/weapons/bocw_m60.mdl"	-- Weapon view model
SWEP.WorldModel				= "models/weapons/w_bocw_m60.mdl"	-- Weapon view model
SWEP.Base				= "tfa_bash_base" --the Base this weapon will work on. PLEASE RENAME THE BASE! 
SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true
SWEP.FiresUnderwater = false
SWEP.ShowWorldModel			= true
SWEP.UseHands = true

SWEP.Primary.Sound			= Sound("weapons/bocw_m60/bocw_fire.wav") -- This is the sound of the weapon, when you shoot.
SWEP.Primary.RPM			= 500			-- This is in Rounds Per Minute
SWEP.Primary.ClipSize			= 100	-- Size of a clip
SWEP.Primary.DefaultClip		= SWEP.Primary.ClipSize * 10		-- Bullets you start with
SWEP.Primary.KickUp			= 0.8	-- Maximum up recoil (rise)
SWEP.Primary.KickDown			= 0.0		-- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal		= 0.2	-- Maximum up recoil (stock)
SWEP.Primary.Automatic			= true	-- Automatic = true; Semi Auto = false
SWEP.Primary.Ammo			= "smg1"			-- pistol, 357, smg1, ar2, buckshot, slam, SniperPenetratedRound, AirboatGun

SWEP.MoveSpeed = 0.40 --Multiply the player's movespeed by this.

SWEP.IronRecoilMultiplier = 1
SWEP.IronSightTime 	 = 0.600
SWEP.DisableChambering = true

SWEP.IronSightsMoveSpeed = SWEP.MoveSpeed  * 0.40 --Multiply the player's movespeed by this when sighting.
-- Pistol, buckshot, and slam always ricochet. 
--Use AirboatGun for a light metal peircing shotgun pellets

SWEP.SelectiveFire		= false


SWEP.Secondary.IronFOV			= 63		-- How much you 'zoom' in. Less is more! 	

SWEP.data 				= {}				--The starting firemode

SWEP.Primary.Damage		= 50	-- Base damage per bullet
SWEP.Primary.Spread		= 0.005	-- Define from-the-hip accuracy 1 is terrible, .0001 is exact)
SWEP.Primary.IronAccuracy = 0.0010 -- Ironsight accuracy, should be the same for shotguns
SWEP.IronSightHoldTypeOverride = "ar2" --This variable overrides the ironsights holdtype, choosing it instead of something from the above tables.  Change it to "" to disable.

SWEP.MuzzleFlashEnabled = true -- Enable muzzle flash
SWEP.SmokeParticle = "" -- Smoke particle (ID within the PCF), defaults to something else based on holdtype; "" to disable
SWEP.EjectionSmokeEnabled = false -- Disable automatic ejection smoke
SWEP.MuzzleFlashEffect = "tfa_muzzleflash_rifle"	 

-- Enter iron sight info and bone mod info below
SWEP.VMPos = Vector(0, 0, 5)
SWEP.VMAng = Vector(0, 0, 0)
SWEP.IronSightsPos = Vector(-4.87, -7.6, 0.5)
SWEP.IronSightsAng = Vector(-0.02, -0.1, 0)
SWEP.RunSightsPos = Vector(4.198, 1.411, 0.439)
SWEP.RunSightsAng = Vector(-4.118, 19.232, 0)
SWEP.InspectPos = Vector(4.221, -2.613, 1.004)
SWEP.InspectAng = Vector(22.513, 27.396, 25.326)
SWEP.Idle_Mode = TFA.Enum.IDLE_BOTH --TFA.Enum.IDLE_DISABLED = no idle, TFA.Enum.IDLE_LUA = lua idle, TFA.Enum.IDLE_ANI = mdl idle, TFA.Enum.IDLE_BOTH = TFA.Enum.IDLE_ANI + TFA.Enum.IDLE_LUA

SWEP.Blowback_Shell_Enabled = true
SWEP.LuaShellEjectDelay = 0 --The delay to actually eject things
SWEP.LuaShellEffect = "RifleShellEject" --The effect used for shell ejection; Defaults to that used for blowback
SWEP.BlowbackEnabled = true --Enable Blowback?
SWEP.BlowbackVector = Vector(0,-0.5,0) --Vector to move bone <or root> relative to bone <or view> orientation.
SWEP.BlowbackCurrentRoot = 0 --Amount of blowback currently, for root
SWEP.BlowbackBoneMods = {
	["tag_charging_handle_animate"] = { scale = Vector(1, 1, 1), pos = Vector(3, 0, 0), angle = Angle(0, 0, 0) },
	["tag_handle_animate"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, -20) },
}
SWEP.BlowbackCurrent = 0 --Amount of blowback currently, for bones
SWEP.Blowback_Only_Iron = true --Only do blowback on ironsights 

SWEP.Offset = {
        Pos = {
        Up = -4,
        Right = 1,
        Forward = 5,
        },
        Ang = {
        Up = 90,
        Right = 0,
        Forward = 185,
        },
		Scale = 1.0
}

SWEP.LuaShellEject = true

SWEP.Bodygroups_V = nil --{
	--[0] = 1,
	--[1] = 4,
	--[2] = etc.
--}

DEFINE_BASECLASS( SWEP.Base )

SWEP.BeltBG = 1
SWEP.BeltMax = 7

SWEP.EventTable = {
	[ACT_VM_RELOAD] = {
		{ ["time"] = 5, ["type"] = "lua", ["value"] = function(self)
			self.Bodygroups_V[ self.BeltBG ] = math.Clamp( self:Ammo1() + self:Clip1(), 0, self.BeltMax )
		end}
	}
}

function SWEP:Think2( ... )
	if self:GetStatus() ~= TFA.GetStatus("reloading") then
		self.Bodygroups_V[ self.BeltBG ] = math.Clamp( self:Clip1(), 0, self.BeltMax )
	end
	return BaseClass.Think2( self, ... )
end
