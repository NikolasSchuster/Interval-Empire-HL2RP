list.Set( "ContentCategoryIcons", "TFA Interval | Особое", "models/12.png" )
SWEP.Base					= "tfa_gun_base"
SWEP.Category 				= "TFA Interval | Особое"
SWEP.Author                 = "Easy, Aqua's, N-Dev & xFreemanEmer"
SWEP.Manufacturer           = "Unknown"
SWEP.Description            = "Full-auto nail gun. Slow firing power tool uses compressed air to launch fast moving projectiles. High damage at close range with fast handling speeds."
SWEP.PrintName				= "Nailgun"	
SWEP.Slot					= 2
SWEP.SlotPos				= 20
SWEP.DrawAmmo				= true
SWEP.DrawWeaponInfoBox		= false
SWEP.BounceWeaponIcon   	= false
SWEP.DrawCrosshair			= true
SWEP.Weight					= 30
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.MuzzleFlashEnabled 	= false
SWEP.HoldType 					= "pistol"
SWEP.MuzzleFlashEffect 			= "tfa_muzzleflash_silenced"
SWEP.MuzzleAttachment 			= "muzzle_flash"
SWEP.ShellAttachment 			= "shell"
SWEP.MuzzleFlashEnabled 		= true
SWEP.MuzzleAttachmentRaw 		= nil
SWEP.AutoDetectMuzzleAttachment = false

SWEP.ViewModelFOV			= 60
SWEP.ViewModelFlip			= false
SWEP.ViewModel				= "models/weapons/nail_gun/c_smg1.mdl"
SWEP.CrouchAng				= Vector(0, 0, -10)
SWEP.CrouchPos 				= Vector(-3.651, 3.8, -3.5)
SWEP.VMPos 					= Vector(2, 3.8, -1.5)
SWEP.VMPos_Additive 		= false
SWEP.WorldModel				= "models/weapons/nail_gun/w_smg1.mdl"
SWEP.Spawnable				= true
SWEP.UseHands 				= true
SWEP.AdminSpawnable			= true
SWEP.FiresUnderwater 		= false

SWEP.Primary.Sound 			= Sound ("weapon_nailgun.fire")
SWEP.Primary.RPM			= 508
SWEP.Primary.ClipSize		= 40
SWEP.Primary.DefaultClip	= 40
SWEP.Primary.KickUp			= 0.3
SWEP.Primary.KickDown		= 0.3
SWEP.Primary.KickHorizontal	= 0.3
SWEP.Primary.Automatic		= true
SWEP.Primary.Ammo			= "smg1"

SWEP.SelectiveFire			= false
SWEP.Secondary.IronFOV		= 65
SWEP.data					= {}	
SWEP.data.ironsights		= 1
SWEP.Primary.NumShots		= 1
SWEP.Primary.Damage			= 50	
SWEP.Primary.Spread			= .022	
SWEP.Primary.IronAccuracy	= .012 

SWEP.IronSightsPos			= Vector(-3.651, 0, -0.5)
SWEP.IronSightsAng			= Vector(5.63, 0, 4)
SWEP.SightsPos				= Vector(-3.651, 0, -0.5)
SWEP.SightsAng				= Vector(5.63, 0, 4)
SWEP.RunSightsPos			= Vector(2.4, -14, -12)
SWEP.RunSightsAng			= Vector(50, 0, 0)

SWEP.MoveSpeed = 0.95
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.95

SWEP.DisableIdleAnimations	= false