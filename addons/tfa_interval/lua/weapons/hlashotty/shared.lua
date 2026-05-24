
SWEP.Base               = "tfa_gun_base"
SWEP.Category               = "TFA Interval | Дробовики"
SWEP.Manufacturer = "CMB"
SWEP.Author             = "wowm0d"
SWEP.Contact                = ""
SWEP.Purpose                = ""
SWEP.Instructions               = ""
SWEP.Spawnable              = true
SWEP.AdminSpawnable         = false
SWEP.DrawCrosshair          = true
SWEP.DrawCrosshairIS = false
SWEP.PrintName              = "CPUS 29-27001"
SWEP.Slot               = 3
SWEP.SlotPos                = 73
SWEP.AutoSwitchTo           = true
SWEP.AutoSwitchFrom         = true
SWEP.Weight             = 30

SWEP.Primary.Sound = Sound("HLA_SHOTTY.1") -- This is the sound of the weapon, when you shoot.
SWEP.Primary.PenetrationMultiplier = 1 --Change the amount of something this gun can penetrate through
SWEP.Primary.Damage = 4 -- Damage, in standard damage points.
SWEP.Primary.DamageTypeHandled = true --true will handle damagetype in base
SWEP.Primary.NumShots = 12 --The number of shots the weapon fires.  SWEP.Shotgun is NOT required for this to be >1.
SWEP.Primary.Automatic = false -- Automatic/Semi Auto
SWEP.Primary.RPM = 80

SWEP.Primary.ClipSize = 4 -- This is the size of a clip
SWEP.Primary.DefaultClip = 0 -- This is the number of bullets the gun gives you, counting a clip as defined directly above.
SWEP.Primary.Ammo = "buckshot" -- What kind of ammo.  Options, besides custom, include pistol, 357, smg1, ar2, buckshot, slam, SniperPenetratedRound, and AirboatGun.
SWEP.Primary.Delay = 0.15 -- Задержка 0.15 секунды между выстрелами

SWEP.Primary.KickUp = 5.0 -- This is the maximum upwards recoil (rise)
SWEP.Primary.KickDown = 0.0 -- This is the maximum downwards recoil (skeet)
SWEP.Primary.KickHorizontal = 4.0 -- This is the maximum sideways recoil (no real term)
SWEP.Primary.StaticRecoilFactor = 1 --Amount of recoil to directly apply to EyeAngles.  Enter what fraction or percentage (in decimal form) you want.  This is also affected by a convar that defaults to 0.5.
--Firing Cone Related

SWEP.Primary.Spread = .07 --This is hip-fire acuracy.  Less is more (1 is horribly awful, .0001 is close to perfect)
SWEP.Primary.IronAccuracy = .07 -- Ironsight accuracy, should be the same for shotguns

SWEP.MoveSpeed = 0.95
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.95

SWEP.ViewModel          = "models/hla/shotgun/c_shotgun.mdl"
SWEP.ViewModelFOV           = 60
SWEP.UseHands = true
SWEP.WorldModel         = "models/hla/shotgun/w_shotgun.mdl"
SWEP.HoldType = "revolver"

SWEP.Idle_Mode = TFA.Enum.IDLE_ANI

SWEP.EventTable = {
  [ACT_SHOTGUN_RELOAD_FINISH] = {
      {["time"] = 0.2, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Close")},
      {["time"] = 0.75, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Back")},
      {["time"] = 1.05, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Forward")},
  },
  [ACT_VM_RELOAD] = {
      {["time"] = 0.1, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Shell")}
  },
  [ACT_VM_RELOAD_DEPLOYED] = {
      {["time"] = 0.2, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Close")}
  },
  [ACT_VM_RELOAD_EMPTY] = {
  	  {["time"] = 0.06, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Forward")},
      {["time"] = 0.3, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Open")},
      {["time"] = 1.10, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Shell")}
  },
  [ACT_SHOTGUN_RELOAD_START] = {
      {["time"] = 0.2, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Open")},
      {["time"] = 1.10, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Shell")}
  },
  [ACT_RELOAD_SHOTGUN_LOW] = {
      {["time"] = 0.2, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Open")},
      {["time"] = 1.10, ["type"] = "sound", ["value"] = Sound("HLA_SHOTTY.Shell")}
  }
}

SWEP.RunSightsPos = Vector(1.5, -8.5, -6.5)
SWEP.RunSightsAng = Vector(38, 3.5, 0)
SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_LUA
SWEP.AllowSprintAttack = false

SWEP.Shotgun = true
SWEP.ShotgunEmptyAnim = true
SWEP.ShotgunEmptyAnim_Shell = false
SWEP.ShotgunStartAnimShell = true
SWEP.ShellTime = .75
SWEP.CanJam = false

SWEP.Secondary.IronFOV = 70
SWEP.IronSightsPos = Vector(-6.35, -1.8, 1.2)
SWEP.IronSightsAng = Vector(0, 0, 0)

SWEP.LuaShellEject = true
SWEP.LuaShellModel = "models/hdweapons/shotgun_shell.mdl"

SWEP.MuzzleAttachment           = "attachment_muzzle"
SWEP.ShellAttachment            = "attachment_eject"
SWEP.MuzzleFlashEnabled = true

DEFINE_BASECLASS( SWEP.Base )

local preAmmo = 0

SWEP.Animations = {
	["reload_shotgun_finish_chambered"] = {
		["type"] = TFA.Enum.ANIMATION_ACT,
		["value"] = ACT_VM_RELOAD_DEPLOYED
	},
	["reload_chambered"] = {
		["type"] = TFA.Enum.ANIMATION_ACT,
		["value"] = ACT_RELOAD_SHOTGUN_LOW
	}
}

function SWEP:ChooseShotgunReloadAnim()
	if not self:VMIV() then return end

	if self:GetActivityEnabled(ACT_VM_RELOAD_SILENCED) and self:GetSilenced() then
		typev, tanim = self:ChooseAnimation("reload_silenced")
	elseif self:GetActivityEnabled(ACT_VM_RELOAD_EMPTY) and self.ShotgunEmptyAnim and (self:Clip1() == 0 or self:IsJammed()) then
		typev, tanim = self:ChooseAnimation("reload_empty")
	elseif self:GetActivityEnabled(ACT_RELOAD_SHOTGUN_LOW) and self.ShotgunEmptyAnim and (self:Clip1() == 1) then
		typev, tanim = self:ChooseAnimation("reload_chambered")
	elseif self.SequenceEnabled[ACT_SHOTGUN_RELOAD_START] then
		typev, tanim = self:ChooseAnimation("reload_shotgun_start")
	else
		local _
		_, tanim = self:ChooseIdleAnim()

		return false, tanim
	end

	if typev ~= TFA.Enum.ANIMATION_SEQ then
		return self:SendViewModelAnim(tanim)
	else
		return self:SendViewModelSeq(tanim)
	end
end

function SWEP:ChooseShotgunPumpAnim()
	if not self:VMIV() then return end

	if (preAmmo >= 1) then
		typev, tanim = self:ChooseAnimation("reload_shotgun_finish_chambered")
	else
	    typev, tanim = self:ChooseAnimation("reload_shotgun_finish")
	end

	if typev ~= TFA.Enum.ANIMATION_SEQ then
		return self:SendViewModelAnim(tanim)
	else
		return self:SendViewModelSeq(tanim)
	end
end

function SWEP:PreReload(released)
	if (released) then
		preAmmo = self:Clip1()
	end
end

function SWEP:Think2( ... )
    BaseClass.Think2(self, ... )
    self.Skin = self:Clip1()
end
