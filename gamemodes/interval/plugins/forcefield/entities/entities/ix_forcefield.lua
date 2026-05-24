-- New ForceFields (modified for terminal control)

AddCSLuaFile()

ENT.Type = "anim"
ENT.PrintName = "Forcefield"
ENT.Category = "HL2 RP"
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.RenderGroup = RENDERGROUP_BOTH
ENT.PhysgunDisabled = true
ENT.bNoPersist = true

-- Reference to the ForceFields plugin (if loaded)
local PLUGIN = ix and ix.plugin and ix.plugin.list and ix.plugin.list.ForceFields

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "Mode")
	self:NetworkVar("Entity", 0, "Dummy")
	-- ID is stored as a net var for compatibility with old terminal
	-- We'll also provide an id() method to retrieve it
end

if (SERVER) then
	function ENT:SpawnFunction(client, trace)
		local angles = (client:GetPos() - trace.HitPos):Angle()
		angles.p = 0
		angles.r = 0
		angles:RotateAroundAxis(angles:Up(), 270)

		local entity = ents.Create("ix_forcefield")
		entity:SetPos(trace.HitPos + Vector(0, 0, 40))
		entity:SetAngles(angles:SnapTo("y", 90))
		entity:Spawn()
		entity:Activate()

		return entity
	end

	function ENT:Initialize()
		self:SetModel("models/props_combine/combine_fence01b.mdl")
		self:SetSolid(SOLID_VPHYSICS)
		self:SetUseType(SIMPLE_USE)
		self:PhysicsInit(SOLID_VPHYSICS)

		-- Trace to find where the second fence post should go
		local data = {}
			data.start = self:GetPos() + self:GetRight() * -16
			data.endpos = self:GetPos() + self:GetRight() * -480
			data.filter = self
		local trace = util.TraceLine(data)

		local angles = self:GetAngles()
		angles:RotateAroundAxis(angles:Up(), 90)

		-- Create the dummy fence post
		self.dummy = ents.Create("prop_physics")
		self.dummy:SetModel("models/props_combine/combine_fence01a.mdl")
		self.dummy:SetPos(trace.HitPos)
		self.dummy:SetAngles(self:GetAngles())
		self.dummy:Spawn()
		self.dummy.PhysgunDisabled = true
		self:DeleteOnRemove(self.dummy)

		-- Create custom collision mesh (a convex shape covering the barrier area)
		local verts = {
			{pos = Vector(0, 0, -25)},
			{pos = Vector(0, 0, 150)},
			{pos = self:WorldToLocal(self.dummy:GetPos()) + Vector(0, 0, 150)},
			{pos = self:WorldToLocal(self.dummy:GetPos()) - Vector(0, 0, 25)},
			{pos = Vector(0, 0, -25)}
		}
		self:PhysicsFromMesh(verts)

		local physObj = self:GetPhysicsObject()
		if (IsValid(physObj)) then
			physObj:EnableMotion(false)
			physObj:Sleep()
		end

		self:SetCustomCollisionCheck(true)
		self:EnableCustomCollisions(true)
		self:SetDummy(self.dummy)

		physObj = self.dummy:GetPhysicsObject()
		if (IsValid(physObj)) then
			physObj:EnableMotion(false)
			physObj:Sleep()
		end

		self:SetMoveType(MOVETYPE_NOCLIP)
		self:SetMoveType(MOVETYPE_PUSH)
		self:MakePhysicsObjectAShadow()

		-- Default mode (1 = allow all, 2 = CID check, 3 = block citizens)
		self:SetMode(1)
		self:SetSkin(1) -- mode 1 shows inactive skin
		self.dummy:SetSkin(1) -- mode 1 shows inactive skin

		-- Link to a nearby terminal (if any)
		self:LinkToNearbyTerminal()
	end

	-- Find a terminal within 200 units and set our ID to match its ID
	function ENT:LinkToNearbyTerminal()
		local terminals = ents.FindInSphere(self:GetPos(), 200)
		for _, terminal in ipairs(terminals) do
			if IsValid(terminal) and terminal:GetClass() == "ix_forcefield_terminal" then
				self:SetNetVar("id", terminal:id()) -- store ID as net var
				break
			end
		end
	end
	function ENT:set_id(id)
		self:SetNetVar('id', id)
	end
	-- Return the terminal ID (0 if none)
	function ENT:id()
		return self:GetNetVar("id", 0)
	end

	-- Called by the terminal to change the mode
	function ENT:SetModeFromTerminal(mode)
		if mode < 1 or mode > 3 then return end
		self:SetMode(mode)

		-- Update skin: mode 1 = off (skin 1), others = on (skin 0)
		if mode == 1 then
			self:SetSkin(1)
			self.dummy:SetSkin(1)
			self:EmitSound("npc/turret_floor/die.wav")
		else
			self:SetSkin(0)
			self.dummy:SetSkin(0)
			self:EmitSound("buttons/combine_button5.wav", 140, 100 + (mode - 1) * 15)
		end
	end

	-- Touch sounds (unchanged)
	function ENT:StartTouch(entity)
		if (!self.buzzer) then
			self.buzzer = CreateSound(entity, "ambient/machines/combine_shield_touch_loop1.wav")
			self.buzzer:Play()
			self.buzzer:ChangeVolume(0.8, 0)
		else
			self.buzzer:ChangeVolume(0.8, 0.5)
			self.buzzer:Play()
		end

		self.entities = (self.entities or 0) + 1
	end

	function ENT:EndTouch(entity)
		self.entities = math.max((self.entities or 0) - 1, 0)

		if (self.buzzer and self.entities == 0) then
			self.buzzer:FadeOut(0.5)
		end
	end

	function ENT:OnRemove()
		if (self.buzzer) then
			self.buzzer:Stop()
			self.buzzer = nil
		end

	end

	-- Use function: now only displays current mode (if Combine)
	function ENT:Use(activator)
		if ((self.nextUse or 0) < CurTime()) then
			self.nextUse = CurTime() + 1.5
		else
			return
		end

		if (activator:IsCombine()) then
			local mode = self:GetMode()
			local modeName = "Unknown"
			if PLUGIN and PLUGIN.modes and PLUGIN.modes[mode] then
				modeName = PLUGIN.modes[mode][2] -- assuming [2] is the name
			else
				-- Fallback names if plugin not loaded
				local names = {[1]="Только Альянс", [2]="Только CID", [3]="Выключ"}
				modeName = names[mode] or "Unknown"
			end
			activator:ChatPrint("Текущий режим: " .. modeName)
			self:EmitSound("buttons/combine_button5.wav")
		else
			self:EmitSound("buttons/combine_button3.wav")
		end
	end

	-- Collision hook
	hook.Add("ShouldCollide", "ix_forcefields", function(a, b)
		local client
		local entity

		if (a:IsPlayer()) then
			client = a
			entity = b
		elseif (b:IsPlayer()) then
			client = b
			entity = a
		end

		if (IsValid(entity) and entity:GetClass() == "ix_forcefield") then
			if (IsValid(client)) then
				-- Combine and admins always pass
				if (client:IsCombine() or client:Team() == FACTION_ADMIN) then
					return false
				end

				local mode = entity:GetMode() or 1

				-- Use plugin's shouldBlock function if available
				if PLUGIN and PLUGIN.modes and PLUGIN.modes[mode] then
				    local modeFunc = PLUGIN.modes[mode][1]  -- функция всегда первый элемент
				    if modeFunc then
				        return modeFunc(client, entity)  -- передаём клиента и саму энтити
				    end
				else
					local modeData = PLUGIN.modes[mode]
					if modeData then
					    local func = modeData.shouldBlock or modeData[1]
					    if func then
					        return func(client, entity)
					    end
					end
					-- Fallback to original new forcefield logic
					-- Mode 1: allow all (return false)
					-- Mode 2: block if no CID
					-- Mode 3: block all citizens
					if mode == 1 then
						return false
					elseif mode == 2 then
						local character = client:GetCharacter()
						if character and character:GetInventory() and !character:GetInventory():HasItem("cid") then
							return true
						else
							return false
						end
					elseif mode == 3 then
						return true
					end
				end
			else
				-- Non-player entities: collide if mode not 1? Original allowed all. Keep same.
				return entity:GetMode() != 1
			end
		end
	end)
else
	-- Client-side code (unchanged except using PLUGIN for mode names? Not needed)
	local SHIELD_MATERIAL = ix.util.GetMaterial("effects/combineshield/comshieldwall3")

	function ENT:Initialize()
		local data = {}
			data.start = self:GetPos() + self:GetRight()*-16
			data.endpos = self:GetPos() + self:GetRight()*-480
			data.filter = self
		local trace = util.TraceLine(data)

		self:EnableCustomCollisions(true)
		self:PhysicsInitConvex({
			vector_origin,
			Vector(0, 0, 150),
			trace.HitPos + Vector(0, 0, 150),
			trace.HitPos
		})
	end

	function ENT:Draw()
		self:DrawModel()

		if (self:GetMode() == 3) then
			return
		end

		local angles = self:GetAngles()
		local matrix = Matrix()
		matrix:Translate(self:GetPos() + self:GetUp() * -40)
		matrix:Rotate(angles)

		render.SetMaterial(SHIELD_MATERIAL)

		local dummy = self:GetDummy()

		if (IsValid(dummy)) then
			local vertex = self:WorldToLocal(dummy:GetPos())
			self:SetRenderBounds(vector_origin, vertex + self:GetUp() * 150)

			cam.PushModelMatrix(matrix)
				self:DrawShield(vertex)
			cam.PopModelMatrix()

			matrix:Translate(vertex)
			matrix:Rotate(Angle(0, 180, 0))

			cam.PushModelMatrix(matrix)
				self:DrawShield(vertex)
			cam.PopModelMatrix()
		end
	end

	function ENT:DrawShield(vertex)
		mesh.Begin(MATERIAL_QUADS, 1)
			mesh.Position(vector_origin)
			mesh.TexCoord(0, 0, 0)
			mesh.AdvanceVertex()

			mesh.Position(self:GetUp() * 190)
			mesh.TexCoord(0, 0, 3)
			mesh.AdvanceVertex()

			mesh.Position(vertex + self:GetUp() * 190)
			mesh.TexCoord(0, 3, 3)
			mesh.AdvanceVertex()

			mesh.Position(vertex)
			mesh.TexCoord(0, 3, 0)
			mesh.AdvanceVertex()
		mesh.End()
	end
end

-- Return the ID (for terminal use)
function ENT:id()
	return self:GetNetVar("id", 0)
end