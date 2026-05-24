SWEP.Gun = ("tfa_hl2r_smg1")

SWEP.Category				= "TFA Interval | Особое"
SWEP.Author				= ""
SWEP.MuzzleAttachment			= "muzzle"
SWEP.ShellEjectAttachment		= ""
SWEP.Blowback_Shell_Enabled = false --Shoot shells through blowback animations
SWEP.Blowback_Shell_Effect = "ShellEject"--Which shell effect to use
SWEP.LuaShellEject = false --Enable shell ejection through lua?
SWEP.LuaShellEjectDelay = 0 --The delay to actually eject things
SWEP.LuaShellEffect = "ShellEject" --The effect used for shell ejection; Defaults to that used for blowback
SWEP.PrintName				= "OVERWATCH STANDARD ISSUE SUB-MACHINEGUN\n(SMG2)"	
SWEP.Slot				= 2
SWEP.SlotPos				= 1
SWEP.ViewModelFOV			= 54
SWEP.DrawAmmo				= true
SWEP.DrawCrosshair			= true
SWEP.Weight				= 15
SWEP.AutoSwitchTo			= true
SWEP.AutoSwitchFrom			= true
SWEP.HoldType 				= "smg"
SWEP.ViewModelFlip			= false
SWEP.Spawnable				= true
SWEP.UseHands 				= true
SWEP.AdminSpawnable			= true
SWEP.ViewModel				= "models/weapons/tfa_misc/c_combine_smg.mdl"
SWEP.WorldModel				= "models/weapons/tfa_misc/w_combine_smg.mdl"
SWEP.Base					= "tfa_gun_base"
SWEP.FiresUnderwater = false
SWEP.Secondary.IronFOV			= 70	
SWEP.data 				= {}

SWEP.RunSightsPos = Vector(1.66, -1.81, 1.72)
SWEP.RunSightsAng = Vector(-14.07, 31.658, 0)
--SWEP.RunSightsPos = Vector(3.14, -1.005, 1.679)
--SWEP.RunSightsAng = Vector(-14.07, 29.548, -11.256)
SWEP.AllowReloadWhileDraw = true
SWEP.AllowReloadWhileHolster = true
SWEP.AllowReloadWhileSprinting = true
SWEP.AllowReloadWhileNearWall = true
SWEP.Primary.NumShots	= 1
SWEP.Primary.Damage		= 25
SWEP.Primary.Sound			= Sound("TFA_MISC_SMG2.1")
SWEP.Primary.RPM			= 700
SWEP.DefaultFireMode = "auto"
SWEP.SelectiveFire = true --Allow selecting your firemode?
SWEP.Primary.RPM_Burst = 750 -- RPM for burst fire, overrides semi.  This is in Rounds Per Minute / RPM
SWEP.Primary.BurstDelay = 0.5 -- Delay between bursts, leave nil to autocalculate
SWEP.BurstFireCount = 3
SWEP.FireModes = {"Automatic","3Burst"}
SWEP.Primary.ClipSize			= 35
SWEP.Primary.DefaultClip		= 100
SWEP.Primary.BaseKick			= 0.1
SWEP.Primary.KickUp				= 0.2
SWEP.Primary.MaxKick 			= 0.3
SWEP.Primary.KickDown			= 0.1
SWEP.Primary.KickHorizontal		= 0.0
SWEP.Primary.Automatic			= true
SWEP.DisableChambering = false
SWEP.Primary.Ammo			= "ar2"
SWEP.Secondary.Ammo			= "SMG1_Grenade"
SWEP.Secondary.Sound		= Sound( "TFA_MISC_SMG2.2" )
SWEP.Secondary.ClipSize				= -1
SWEP.Secondary.DefaultClip			= 3
SWEP.Primary.Spread		= 0.0006
SWEP.Primary.IronAccuracy = 0.0006
SWEP.data.ironsights			= 1

SWEP.MoveSpeed = 0.85
SWEP.IronSightsMoveSpeed     = SWEP.MoveSpeed  * 0.85

SWEP.IronSightsPos = Vector(-5.357, 0, 1.664)
SWEP.IronSightsAng = Vector(-1.25, -4.151, 0)

SWEP.InspectPos = Vector(8.843, -3.016, -1.005)
SWEP.InspectAng = Vector(10.553, 43.618, 0)

SWEP.MuzzleFlashEffect = "tfa_misc_muzzleflash_smg2" --Change to a string of your muzzle flash effect.  Copy/paste one of the existing from the base.
SWEP.SecondaryMuzzleFlash = "tfa_misc_muzzleflash_smg2_alt"

SWEP.Tracer				= 0		--Bullet tracer.  TracerName overrides this.
SWEP.TracerName 		= "tfa_misc_smg2_tracer" 	--Change to a string of your tracer name.  Can be custom.
								--There is a nice example at https://github.com/garrynewman/garrysmod/blob/master/garrysmod/gamemodes/base/entities/effects/tooltracer.lua
SWEP.TracerCount 		= 1 	--0 disables, otherwise, 1 in X chance

--SWEP.IronSightsPos_LEG = Vector(-1.3, 0, 1.32)
--SWEP.IronSightsAng_LEG = Vector(0.6,0,0)

SWEP.EventTable = {
	[ACT_VM_DRAW] = {
		{time = 0, type = "sound", value = Sound("TFA_MISC_SMG2.Draw")},
	},
	[ACT_VM_RELOAD] = {
		{time = 17 / 60, type = "sound", value = Sound("TFA_MISC_SMG2.Magout")},
		{time = 60 / 60, type = "sound", value = Sound("TFA_MISC_SMG2.Magin")},
	},
}
SWEP.IronAnimation = {
}

SWEP.SprintAnimation = {
	["loop"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, --Sequence or act
		["value"] = "Sprint", --Number for act, String/Number for sequence
		["is_idle"] = true
	}
}

SWEP.WalkAnimation = {
	["loop"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, --Sequence or act
		["value"] = "Walk", --Number for act, String/Number for sequence
		["is_idle"] = true
	},
}

SWEP.Attachments = {
}

SWEP.AttachmentExclusions = {
}


SWEP.AllowViewAttachment = true --Allow the view to sway based on weapon attachment while reloading or drawing, IF THE CLIENT HAS IT ENABLED IN THEIR CONVARS.
SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_ANI -- ANI = mdl, HYBRID = ani + lua, Lua = lua only
SWEP.Sights_Mode = TFA.Enum.LOCOMOTION_LUA -- ANI = mdl, HYBRID = lua but continue idle, Lua = stop mdl animation
SWEP.Walk_Mode = TFA.Enum.LOCOMOTION_ANI -- ANI = mdl, HYBRID = ani + lua, Lua = lua only
SWEP.Idle_Mode = TFA.Enum.IDLE_BOTH --TFA.Enum.IDLE_DISABLED = no idle, TFA.Enum.IDLE_LUA = lua idle, TFA.Enum.IDLE_ANI = mdl idle, TFA.Enum.IDLE_BOTH = TFA.Enum.IDLE_ANI + TFA.Enum.IDLE_LUA
SWEP.Idle_Blend = 0 --Start an idle this far early into the end of a transition
SWEP.Idle_Smooth = 0 --Start an idle this far early into the end of another animation
SWEP.SprintBobMult = 0

DEFINE_BASECLASS( "tfa_gun_base" )

local reloadfix = 1
local canglf = 1
local clik = 1
local up = 0

SWEP.FireAnims = {
	[0] = ACT_VM_PRIMARYATTACK,
	[1] = ACT_VM_RECOIL1,
	[2] = ACT_VM_RECOIL2,
	[3] = ACT_VM_RECOIL3
}

function SWEP:ChooseShootAnim()
	local cnt = self:GetNW2Int("FireCount")
	local ind = self.FireAnims[cnt] or self.FireAnims[3]
	self:SendViewModelAnim(ind)
	--self:EventShell()
	self:SetNW2Int("FireCount", cnt + 1)

	return true, ACT_VM_PRIMARYATTACK
end

function SWEP:Deploy( ... )
	self.SetNW2Int = self.SetNW2Int or self.SetNWInt
	self.GetNW2Int = self.GetNW2Int or self.GetNWInt
	self.SetNW2Bool = self.SetNW2Bool or self.SetNWBool
	self.GetNW2Bool = self.GetNW2Bool or self.GetNWBool
	self:SetNW2Int("FireCount",0)
	
	return BaseClass.Deploy(self, ...)
end

function SWEP:Think(...)
	
	local nsfac = self:GetNW2Int("FireCount") + 1

	if self:GetStatus() == TFA.GetStatus("idle") then
		if not self.LastIdleTime then
			self.LastIdleTime = CurTime()
		elseif CurTime() > self.LastIdleTime + 0.1 then
			self:SetNW2Int("FireCount",0)
		end
	else
		self.LastIdleTime = nil
	end
	
	return BaseClass.Think(self,...)
end

function SWEP:CanSecondaryAttack()
	
	if self:Ammo2() < 1 then
		if not self.HasPlayedEmptyClick then
			self:EmitSound("TFA_MISC_SMG2.Empty")

			self.HasPlayedEmptyClick = true
		end
		return false
	end
	
	if self.FiresUnderwater == false and self:GetOwner():WaterLevel() >= 3 then
		self:SetNextSecondaryFire(CurTime() + 0.5)
		self:EmitSound("TFA_MISC_SMG2.Empty")
		return false
	else
		return true
	end
end


function SWEP:AltAttack()
	
	local vecSrc = self.Owner:GetShootPos();
	local Forward = self.Owner:EyeAngles():Forward()
	local Right = self.Owner:EyeAngles():Right()
	local Up = self.Owner:EyeAngles():Up()
	
	local	vecThrow;
	// Don't autoaim on grenade tosses
	vecThrow = self.Owner:GetAimVector()* 1000.0;
	
	if CurTime() > self:GetNextSecondaryFire() and self:CanSecondaryAttack() and self:Ammo2() > 0 and TFA.Enum.ReadyStatus[self:GetStatus()] and not self:GetSprinting() then
		if SERVER then
			local ent = ents.Create( "tfa_smg2_plasmanade" )
			if (self:GetIronSights())then
				ent:SetPos(self.Owner:EyePos() + ( self.Owner:GetAimVector() * 16 ))
			else
				ent:SetPos( self.Owner:GetShootPos() + Forward * 7 + Right * 6 + Up * -12 );
			end
			ent:SetAngles( self.Owner:EyeAngles() )
			ent:Spawn()
			ent:Activate()
			if (self:GetIronSights()) then
				ent:GetPhysicsObject():SetVelocity( Forward*1200.0 );
				ent:GetPhysicsObject():AddAngleVelocity( Vector( -400, 0, 400 ) );
			else
				ent:GetPhysicsObject():SetVelocity(self.Owner:GetAimVector()*1000)
				ent:GetPhysicsObject():AddAngleVelocity( Vector( -400, 0, 400 ) );
			end
			ent:SetOwner(self.Owner)
		end

		self:SendViewModelAnim(ACT_VM_SECONDARYATTACK)
		
		local fx1 = EffectData()
		fx1:SetEntity(self)
		fx1:SetAttachment(3)
		fx1:SetOrigin(self.Owner:GetShootPos())
		fx1:SetNormal(self.Owner:GetAimVector())
		util.Effect( self.SecondaryMuzzleFlash, fx1 )
		
		self:SetNextSecondaryFire(CurTime() + 1.0)
		self.Owner:SetAmmo(self.Owner:GetAmmoCount(self.Secondary.Ammo) - 1, self.Secondary.Ammo)
		if (not sp) then
			self:EmitSoundSafe(self.Secondary.Sound)
		else
			self:EmitSound(self.Secondary.Sound)
		end
	end
end