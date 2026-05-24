SWEP.Base = "tfa_nmrih_base_fa"
SWEP.Category = "TFA Interval | Винтовки"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true

SWEP.PrintName = "Winchester 1892"
SWEP.Purpose				= "A family-owned rifle, passed down, and now used by you. Cool! It's a break action rifle that rewards accuracy with a nice steady damage output."
SWEP.Primary.HullSize = 1
SWEP.ViewModel			= "models/weapons/tfa_nmrih/v_fa_win1892.mdl" --Viewmodel path
SWEP.ViewModelFOV = 50

SWEP.VMPos = Vector(1,-3,-1)
SWEP.VMAng = Vector(0,0,-2)
SWEP.VMPos_Additive = false --why isn't this standard for ALL guns? dumb...

SWEP.ViewModelBoneMods = {
	["Thumb1"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) },
	["Thumb2"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(0, -10, 0) },
	["Thumb3"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(10, 10, 20) },
	["valvebiped.bip01_l_hand"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, 0), angle = Angle(-10, -10, 20) },
	["bullet"] = { scale = Vector(01, 01, 01), pos = Vector(0, 0, 0), angle = Angle(0, 0, 0) } 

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
["fire1"] = 1,
[ACT_VM_RELOAD] = 1.25,
[ACT_VM_RELOAD_EMPTY] = 1.25,
["Sprint_"] = 1.5,
["holster"] = 1.25,
["reload_start"] = 1.25,
["reload_end"] = 1.5,
}


SWEP.IronSightsPos = Vector(-3.225, 0, 1.639)
SWEP.IronSightsAng = Vector(-0.237, 0, 0)

SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_HYBRID 
SWEP.RunSightsPos = Vector(0, 0, 0)
SWEP.RunSightsAng = Vector(0, 0, 0)

SWEP.SafetyPos = Vector(5, -5, 0)
SWEP.SafetyAng = Vector(-15, 30, -15)

SWEP.InspectPos = Vector(6, -4, -1)
SWEP.InspectAng = Vector(15, 22, 15)

SWEP.WorldModel			= "models/weapons/tfa_nmrih/w_fa_win1892.mdl" --Viewmodel path
SWEP.HoldType = "ar2"
SWEP.Offset = { --Procedural world model animation, defaulted for CS:S purposes.
        Pos = {
        Up = -0.5,
        Right = 1,
        Forward = 0,
        },
        Ang = {
        Up = -1,
        Right = -8,
        Forward = 178
        },
		Scale = 1.2
}

SWEP.Scoped = false

SWEP.Shotgun = true
SWEP.ShellTime = 1

SWEP.Primary.ClipSize = 15
SWEP.Primary.DefaultClip = 60

SWEP.MoveSpeed = 0.85
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.85

SWEP.Primary.Sound = "Weapon_Win1892.Single"
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 48
SWEP.Primary.Damage = 70
SWEP.Primary.NumShots = 1
SWEP.Primary.Spread		= 0.001					--This is hip-fire acuracy.  Less is more (1 is horribly awful, .0001 is close to perfect)
SWEP.Primary.IronAccuracy = 0.001	-- Ironsight accuracy, should be the same for shotguns
SWEP.FireModeName = "Lever Action"

SWEP.Primary.KickUp			= 7.0					-- This is the maximum upwards recoil (rise)
SWEP.Primary.KickDown			= 0.0					-- This is the maximum downwards recoil (skeet)
SWEP.Primary.KickHorizontal			= 0.5					-- This is the maximum sideways recoil (no real term)
SWEP.Primary.StaticRecoilFactor = 1 	--Amount of recoil to directly apply to EyeAngles.  Enter what fraction or percentage (in decimal form) you want.  This is also affected by a convar that defaults to 0.5.
SWEP.IronRecoilMultiplier = 0.7

SWEP.Secondary.IronFOV = 75 --Ironsights FOV (90 = same)
SWEP.BoltAction = true --Un-sight after shooting?
SWEP.BoltTimerOffset = 0.3 --How long do we remain in ironsights after shooting?

SWEP.LuaShellEffect = "RifleShellEject"
SWEP.LuaShellEjectDelay = 0.65

SWEP.Callback = {}
SWEP.Callback.PlayerThinkClientFrame = function(self,ply)
	if IsValid(self) and self:OwnerIsValid() then
		local vm = ply:GetViewModel()
		local seq = vm:GetSequence()
		local act = vm:GetSequenceActivity(seq)		
		if !(act == ACT_VM_RELOAD or act==ACT_VM_RELOAD_EMPTY or act==ACT_VM_DRAW or act==ACT_VM_FIDGET or act==ACT_VM_PRIMARYATTACK) then self.ViewModelBoneMods = self.ViewModelBoneModsHide else self.ViewModelBoneMods = self.ViewModelBoneModsDefault end
	end
end
