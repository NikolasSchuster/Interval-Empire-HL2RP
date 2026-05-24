AddCSLuaFile()

ENT.Base = "base_entity"
ENT.Type = "anim"
ENT.PrintName = "Терминал создания CID"
ENT.Category = "НЕ СОХРАНЯТЬ"
ENT.Spawnable = true
ENT.RenderGroup = RENDERGROUP_BOTH

if SERVER then
	function ENT:Initialize()
		self:SetModel("models/props_combine/breenconsole.mdl")
		self:SetSolid(SOLID_VPHYSICS)
		self:SetUseType(SIMPLE_USE)
		self.health = 50
		self.nextUseTime = 0
		self.inUseBy = nil
		self.inMenu = false
	end

	function ENT:OnTakeDamage(damage)
		local atk = damage:GetAttacker()
		local dmg = damage:GetDamage()

		if not self:GetNetVar("destroyed", false) then
			self.health = self.health - dmg
		end

		if self.health <= 0 and self:GetNetVar("destroyed", false) == false then
			self:Destruct(atk)
		end
	end

	function ENT:Destruct(atk)
		self.health = 0
		self:SetNetVar("destroyed", true)
		local spark = ents.Create("env_spark")
		spark:SetPos(self:GetPos() + Vector(0, 10, 0))
		spark:Fire("SparkOnce")
		
		local explosion = ents.Create("npc_grenade_frag")
		explosion:SetPos(spark:GetPos())
		explosion:Fire("Timer", 0.01)
		explosion:Fire("SetTimer", 0.01)
	end

	function ENT:Use(user)
		if self:GetNetVar("destroyed", false) then
			user:Notify("Этот терминал сломан!")
			self:EmitSound("buttons/combine_button_locked.wav")
			return
		end

		-- if IsValid(self.inUseBy) then
			-- if self.inUseBy == user then
				self:ResetUse()
				timer.Simple(0.5, function()
					if IsValid(self) and IsValid(user) then
						self:DoUse(user)
					end
				end)
				-- return
			-- else
				-- user:Notify("Терминал уже используется другим офицером!")
				-- return
			-- end
		-- end

		if CurTime() < self.nextUseTime then
			return
		end

		self:DoUse(user)
	end
	
	function ENT:DoUse(user)
		if user:IsCombine() then
			self.nextUseTime = CurTime() + 2
			self.inUseBy = user
			self.inMenu = true
			self:StartCIDCreation(user)
		else
			user:Notify("Ты не имеешь доступа к терминалу.")
		end
	end
	
	function ENT:ResetUse()
		if IsValid(self.inUseBy) then
			if self.inUseBy:IsFrozen() then
				self.inUseBy:SetMoveType(MOVETYPE_WALK)
				self.inUseBy:SetAllowWeaponsInVehicle(true)
			end
		end
		
		self.inUseBy = nil
		self.inMenu = false
		self.nextUseTime = 0
	end
	
	function ENT:StartCIDCreation(ply)
		if IsValid(ply) and IsValid(self) and self.inUseBy == ply then
			netstream.Start(ply, "OpenVizorMenu")
		end
	end
	
	function ENT:CloseMenu(ply)
		if IsValid(ply) and self.inUseBy == ply then
			ply:SetMoveType(MOVETYPE_WALK)
			ply:SetAllowWeaponsInVehicle(true)
			self.inUseBy = nil
			self.inMenu = false
			self.nextUseTime = CurTime() + 1
		end
	end
	
	function ENT:OnRemove()
	end
	
	function ENT:Think()
		if IsValid(self.inUseBy) then
			if not IsValid(self.inUseBy) or not self.inUseBy:IsPlayer() then
				self:ResetUse()
			end
		end
		
		self:NextThink(CurTime() + 1)
		return true
	end
else
	-- Клиентская часть: только отрисовка модели (без 3D2D)
	function ENT:Draw()
		self:DrawModel()
	end
end