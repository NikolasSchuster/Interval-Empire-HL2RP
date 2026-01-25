AddCSLuaFile()

ENT.Type = "anim"
ENT.PrintName = "Combine Lock"
ENT.Category = "HL2 RP"
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.PhysgunDisable = true
ENT.bNoPersist = true
ENT.LockHealth = 10

function ENT:SetupDataTables()
	self:NetworkVar("Bool", 0, "Locked")
	self:NetworkVar("Bool", 1, "DisplayError")
	self:NetworkVar("Int", 0, "LockHealth")

	if (SERVER) then
		self:NetworkVarNotify("Locked", self.OnLockChanged)
	end
end

if (SERVER) then
	function ENT:GetLockPosition(door, side)
		-- Получаем позицию ручки двери
		local handleBone = door:LookupBone("handle")
		local position = door:GetPos()
		local angles = door:GetAngles()
		
		if handleBone and handleBone >= 1 then
			position = door:GetBonePosition(handleBone)
		else
			-- Если нет кости ручки, используем центр двери
			position = door:GetPos()
		end
		
		-- Определяем сторону двери
		local doorForward = door:GetForward()
		local doorRight = door:GetRight()
		local doorUp = door:GetUp()
		
		-- Позиционируем замок относительно ручки
		if side == 1 then
			-- Передняя сторона (основной замок)
			position = position + doorForward * 2 + doorUp * 5 + doorRight * 0
		else
			-- Задняя сторона (дочерний замок)
			position = position - doorForward * 2 + doorUp * 5 + doorRight * 0
		end
		
		-- Углы замка
		angles = door:GetAngles()
		normal:RotateAroundAxis(normal:Up(), 90)
		normal:RotateAroundAxis(normal:Forward(), 180)
		
		return position, angles
	end

	function ENT:CanPlayerUse(client)
		if not IsValid(client) or not IsValid(self.door) then return false end
		
		-- Проверяем расстояние до замка
		local distance = client:GetPos():Distance(self:GetPos())
		if distance > 100 then return false end
		
		return true
	end

	function ENT:SetDoor(door, position, angles)
		if (!IsValid(door) or !door:IsDoor()) then
			return
		end

		local doorPartner = door:GetDoorPartner()

		self.door = door
		self.door:DeleteOnRemove(self)
		self.door.ixLock = self

		if (IsValid(doorPartner)) then
			self.doorPartner = doorPartner
			self.doorPartner:DeleteOnRemove(self)
			self.doorPartner.ixLock = self
		end

		self:SetPos(position)
		self:SetAngles(angles)
		self:SetParent(door)
	end

	function ENT:SpawnFunction(client, trace)
		local door = trace.Entity

		if (!IsValid(door) or !door:IsDoor() or IsValid(door.ixLock)) then
			return client:NotifyLocalized("dNotValid")
		end

		-- Определяем сторону двери относительно игрока
		local doorForward = door:GetForward()
		local playerToDoor = (door:GetPos() - client:GetPos()):GetNormalized()
		local dot = doorForward:Dot(playerToDoor)
		
		local side = 1
		if dot > 0 then
			side = -1 -- Игрок сзади двери
		end
		
		local position, angles = self:GetLockPosition(door, side)

		local entity = ents.Create("ix_combinelock")
		entity:SetPos(trace.HitPos)
		entity:Spawn()
		entity:Activate()
		entity:SetDoor(door, position, angles)
		
		-- Устанавливаем здоровье основного замка
		timer.Simple(0.1, function()
			if IsValid(entity) then
				entity:SetLockHealth(10)
				print(entity:GetLockHealth())
			end
		end)

		Schema:SaveCombineLocks()
		return entity
	end

	function ENT:Initialize()
		self:SetModel("models/willardnetworks/props_combine/wn_combine_lock.mdl")
		self:SetSolid(SOLID_VPHYSICS)
		self:PhysicsInit(SOLID_VPHYSICS)
		self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
		self:SetUseType(SIMPLE_USE)

		self.nextUseTime = 0
		
		-- Инициализируем здоровье
		timer.Simple(0, function()
			if IsValid(self) then
				self:SetLockHealth(50)
			end
		end)
	end

	function ENT:OnTakeDamage(dmginfo)
		if not IsValid(self) or not IsValid(self.door) then return end
		
		local damage = dmginfo:GetDamage()
		local attacker = dmginfo:GetAttacker()
		
		-- Проверяем, что урон нанесен игроком или оружием
		if IsValid(attacker) and (attacker:IsPlayer() or attacker:IsWeapon()) then
			local currentHealth = self:GetLockHealth()

			print(dmginfo)
			print(currentHealth)

			self:SetLockHealth(currentHealth - 1) -- Каждый удар/выстрел снимает 1 HP
			
			-- Эффекты при получении урона
			self:EmitSound("physics/metal/metal_box_impact_hard" .. math.random(1, 3) .. ".wav", 75, 100)
			
			-- Создаем искры
			local effectData = EffectData()
			effectData:SetOrigin(self:GetPos())
			effectData:SetNormal(Vector(0, 0, 1))
			util.Effect("cball_explode", effectData)
			
			-- Если здоровье закончилось, удаляем замок
			if self:GetLockHealth() <= 0 then
				self:RemoveLock()
			end
		end
	end

	function ENT:RemoveLock()
		if not IsValid(self) or not IsValid(self.door) then return end
		
		-- Эффекты разрушения
		self:EmitSound("physics/metal/metal_box_break" .. math.random(1, 2) .. ".wav", 100, 100)
		
		-- Создаем эффект взрыва
		local effectData = EffectData()
		effectData:SetOrigin(self:GetPos())
		effectData:SetScale(0.5)
		util.Effect("Explosion", effectData)
		
		-- Разблокируем дверь
		if IsValid(self.door) then
			self.door:Fire("unlock")
			self.door.ixLock = nil
		end
		
		if IsValid(self.doorPartner) then
			self.doorPartner:Fire("unlock")
			self.doorPartner.ixLock = nil
		end
		
		-- Удаляем замок
		self:Remove()
		
		-- Сохраняем изменения
		if (!ix.shuttingDown) then
			Schema:SaveCombineLocks()
		end
	end

	function ENT:RepairLock(client)
		if not IsValid(self) or not IsValid(self.door) then return false end
		
		if self:GetLockHealth() >= 50 then
			if client then
				client:Notify("Замок уже полностью исправен!")
			end
			return false
		end
		
		-- Восстанавливаем здоровье
		self:SetLockHealth(10)
		
		-- Эффекты ремонта
		self:EmitSound("physics/metal/metal_box_impact_soft" .. math.random(1, 3) .. ".wav", 75, 120)
		
		-- Создаем эффект искр
		local effectData = EffectData()
		effectData:SetOrigin(self:GetPos())
		effectData:SetNormal(Vector(0, 0, 1))
		util.Effect("cball_explode", effectData)
		
		if client then
			client:Notify("Замок отремонтирован!")
		end
		
		-- Сохраняем изменения
		if (!ix.shuttingDown) then
			Schema:SaveCombineLocks()
		end
		
		return true
	end

	function ENT:OnRemove()
		if (IsValid(self)) then
			self:SetParent(nil)
		end

		if (IsValid(self.door)) then
			self.door:Fire("unlock")
			self.door.ixLock = nil
		end

		if (IsValid(self.doorPartner)) then
			self.doorPartner:Fire("unlock")
			self.doorPartner.ixLock = nil
		end

		if (!ix.shuttingDown) then
			Schema:SaveCombineLocks()
		end
	end

	function ENT:OnLockChanged(name, bWasLocked, bLocked)
		if (!IsValid(self.door)) then
			return
		end

		
		if self.parentLock and IsValid(self.parentLock) then
			self.parentLock:SetLocked(bLocked)
		end

		if (bLocked) then
			self:EmitSound("buttons/combine_button2.wav")
			self.door:Fire("lock")
			self.door:Fire("close")

			if (IsValid(self.doorPartner)) then
				self.doorPartner:Fire("lock")
				self.doorPartner:Fire("close")
			end
		else
			self:EmitSound("buttons/combine_button7.wav")
			self.door:Fire("unlock")

			if (IsValid(self.doorPartner)) then
				self.doorPartner:Fire("unlock")
			end
		end
	end

	function ENT:DisplayError()
		self:EmitSound("buttons/combine_button_locked.wav")
		self:SetDisplayError(true)

		timer.Simple(1.2, function()
			if (IsValid(self)) then
				self:SetDisplayError(false)
			end
		end)
	end

	function ENT:Toggle(client)
		if (self.nextUseTime > CurTime()) then
			return
		end

		-- Проверяем возможность использования
		if not self:CanPlayerUse(client) then
			client:Notify("Подойдите ближе к замку!")
			return
		end

		if (!client:IsCombine() and client:Team() != FACTION_ADMIN) then
			self:DisplayError()
			self.nextUseTime = CurTime() + 2

			return
		end

		self:SetLocked(!self:GetLocked())
		self.nextUseTime = CurTime() + 2
	end

	function ENT:Use(client)
		self:Toggle(client)
	end
else
	local glowMaterial = ix.util.GetMaterial("sprites/glow04_noz")
	local color_green = Color(0, 255, 0, 255)
	local color_blue = Color(0, 100, 255, 255)
	local color_red = Color(255, 50, 50, 255)
	local color_yellow = Color(255, 255, 0, 255)

	function ENT:Draw()
		self:DrawModel()

		local color = color_green
		local health = self:GetLockHealth()
		local maxHealth = 50

		if (self:GetDisplayError()) then
			color = color_red
		elseif (self:GetLocked()) then
			color = color_blue
		elseif (health < maxHealth) then
			-- Показываем желтый цвет при повреждении
			color = color_yellow
		end

		local position = self:GetPos() + self:GetUp() * -8.7 + self:GetForward() * -3.85 + self:GetRight() * -6

		render.SetMaterial(glowMaterial)
		render.DrawSprite(position, 10, 10, color)
		
		-- Показываем состояние здоровья
		if health < maxHealth then
			local healthPercent = health / maxHealth
			local barWidth = 20
			local barHeight = 2
			
			-- Фон полоски здоровья
			surface.SetDrawColor(0, 0, 0, 200)
			surface.DrawRect(position.x - barWidth/2, position.y - barHeight/2 - 15, barWidth, barHeight)
			
			-- Полоска здоровья
			local healthColor = Color(255 * (1 - healthPercent), 255 * healthPercent, 0, 255)
			surface.SetDrawColor(healthColor)
			surface.DrawRect(position.x - barWidth/2, position.y - barHeight/2 - 15, barWidth * healthPercent, barHeight)
		end
	end
end