AddCSLuaFile()

if CLIENT then
SWEP.WepSelectIcon = surface.GetTextureID( "vgui/hud/swep_assaslek_icon" )
SWEP.DrawWeaponInfoBox	= true
SWEP.BounceWeaponIcon = false
killicon.Add( "swep_assaslek", "vgui/hud/swep_assaslek", Color( 0, 0, 0, 255 ) )
end

SWEP.Base = "weapon_base"
SWEP.PrintName = "Когти Ассасина Пришельца"
SWEP.Author = "Creydan"
SWEP.Category = "LCD Interval | Оружие"
SWEP.Instructions = "LMB - attack, RMB - jump"
SWEP.Spawnable = true
SWEP.AdminSpawnable = false


SWEP.HoldType = "knife"
SWEP.ViewModel = "" --Model("models/weapons/v_hands.mdl")
SWEP.WorldModel = ""

SWEP.HitDistance = 50

SWEP.Primary.ClipSize		= 1
SWEP.Primary.DefaultClip	= 1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Delay = 1

SWEP.Secondary.ClipSize		= 5
SWEP.Secondary.DefaultClip	= 5
SWEP.Secondary.Automatic	= false
SWEP.Secondary.Ammo			= "none"
SWEP.Secondary.Delay = 5

SWEP.Nightvision = false
SWEP.NextReload = CurTime()
SWEP.ReloadDelay = CurTime()
SWEP.ReloadAdd = 4

SWEP.Slot				= 3
SWEP.SlotPos			= 4

function SWEP:Initialize()
	self:SetWeaponHoldType( self.HoldType )
end

local HitSounds = { "npc/fast_zombie/claw_strike1.wav", "npc/fast_zombie/claw_strike2.wav", "npc/fast_zombie/claw_strike3.wav" }
local MissSounds = { "npc/fast_zombie/claw_miss2.wav", "npc/fast_zombie/claw_miss1.wav" }
function SWEP:PrimaryAttack()

	if !self:CanPrimaryAttack() then return end
	
	self.Weapon:SendWeaponAnim( ACT_VM_PRIMARYATTACK ) 
	local tr = self.Owner:GetEyeTrace()
	local distance = self.Owner:EyePos():Distance(tr.Entity:GetPos()) < 150
	--if IsValid(tr.Entity) and self.Owner.Invis then self:UnMask() end
	self.Owner:SetAnimation( PLAYER_ATTACK1 )
	
		--timer.Simple(0.2,function()
			--if self.Owner.Invis == true then self:UnMask() end
			local tr = self.Owner:GetEyeTrace()
			if IsValid(tr.Entity) and SERVER and distance then
				tr.Entity:TakeDamage( math.Rand(50,60), self:GetOwner(), self )
				self.Owner:EmitSound( table.Random(HitSounds), 100, 100 )
			elseif SERVER then
				self.Owner:EmitSound( "npc/fast_zombie/claw_miss2.wav", 100, 100,0.6 )
			end
		--end)
			
	self:SetNextPrimaryFire( CurTime() + self.Primary.Delay )
end


function SWEP:SecondaryAttack()
	if ( SERVER ) then
		if ( not self:CanSecondaryAttack() ) or self.Owner:IsOnGround() == false then return end
		self.SecondaryDelay = CurTime()+2
		self.Owner:SetPos(self.Owner:GetPos()+Vector(0,0,10))
		self.Owner:SetVelocity( self.Owner:GetForward() * 700 )
		self:SetNextSecondaryFire( CurTime() + self.Secondary.Delay )
		--self:PrimaryAttack()
	end
end

function SWEP:Deploy()
	if ( SERVER ) then
		self.Owner:SetRenderMode( RENDERMODE_TRANSCOLOR )
		self.Owner.ShouldReduceFallDamage = true
		return true
	end
end

local function ReduceFallDamage( target, dmginfo ) 
	if target:IsPlayer() and target.ShouldReduceFallDamage and dmginfo:IsFallDamage() then
		return true
	end
end

hook.Add("EntityTakeDamage", "ReduceFallDamage", ReduceFallDamage)