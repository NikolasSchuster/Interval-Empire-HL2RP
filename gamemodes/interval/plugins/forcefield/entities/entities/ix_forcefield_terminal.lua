ENT.Type = 'anim'
ENT.PrintName = 'Forcefield Terminal'
ENT.Category = 'HL2 RP'
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
ENT.PhysgunDisabled = false
ENT.bNoPersist = true

local scale = 0.07
local screenWidth, screenHeight = 56, 32.7
local halfWide, halfTall = screenWidth / 2, screenHeight / 2

local PLUGIN = PLUGIN
if (SERVER) then
	function ENT:Initialize()
		self.m_bInitialized = true
		self:SetModel('models/props_combine/monitor.mdl')
		self:SetMoveType(MOVETYPE_VPHYSICS)
		self:PhysicsInit(SOLID_VPHYSICS)
		self:SetUseType(SIMPLE_USE)
		self:SetSolid(SOLID_VPHYSICS)
		timer.Simple(.5,function()
			self:SetNetVar("isAlerting", false )
		end)
		self:SetNetVar('id', math.random(10000, 99999))
		local physics_object = self:GetPhysicsObject()

		if (IsValid(physics_object)) then
			physics_object:Sleep()
			physics_object:EnableMotion(false)
		end
	end

	function ENT:SpawnFunction(player, trace, class)
		if (!trace.Hit) then return end
		local entity = ents.Create("ix_forcefield_terminal")
		entity:SetPos(trace.HitPos + trace.HitNormal * 1.5)
		entity:Spawn()
		return entity
	end

	local use_delay = 1
	local use_occurrence = -use_delay

	function ENT:Use(client)
	    --self:EmitSound("buttons/combine_button5.wav")
		Interval.PrintSuccess(client:Nick()..' взаимодействует с полем# '..self:id())
	end

	local default_delay = 10

	function ENT:hacked(bool, delay)
		if bool then
			self:EmitSound("hl2rp/forcefield/hacked.wav")

			for i = 1, #self:get_forcefields() do
				local forcefield = self:get_forcefields()[i]
				forcefield:SetMode(3)
			end

			local spark = ents.Create('env_spark')
			spark:SetPos(self:GetPos() + Vector(0, 0, 10))
			spark:SetKeyValue('magnitude', 1)
			spark:SetKeyValue('maxdelay', 0.4)
			spark:SetKeyValue('traillength', 1)
			spark:Spawn()
			spark:Fire('StartSpark')
			self:SetNetVar('hacked', true)
			self.spark = spark
			if delay != nil then
				timer.Simple(delay, function()
					if IsValid(spark) then
						spark:Fire('StopSpark')
					end
					self:SetNetVar('hacked', false)

					for i = 1, #self:get_forcefields() do
						local forcefield = self:get_forcefields()[i]
						forcefield:SetMode(1)
					end
				end)
			end
		else
			if self.spark and IsValid(self.spark) then
				self.spark:Fire('StopSpark')
				self.spark:Remove()
			end
			self:SetNetVar('hacked', false)

			for i = 1, #self:get_forcefields() do
				local forcefield = self:get_forcefields()[i]
				forcefield:SetMode(1)
			end
		end
	end
else
	local render_size = 256

	function ENT:Initialize()
		self.render_target = GetRenderTarget('RT_forcefield_' .. self:EntIndex() .. CurTime(), render_size, render_size, false)

		self.render_target_material = CreateMaterial('RTM_forcefield_' .. self:EntIndex() .. CurTime(), 'UnlitTwoTexture', {
			['$selfilium'] = '1',
			['$texture2'] = 'dev/dev_scanline',
			['Proxies'] = {
				['TextureScroll'] = {
					['texturescrollvar'] = '$texture2transform',
					['texturescrollrate'] = '3',
					['texturescrollangle'] = '90'
				}
			}
		})

	end

	local medium_font = 'ixMonoMediumFont'
	local small_font = 'ixMonoSmallFont'
	local text_terminal = 'Терминал #%s'
	local text_forcefield = 'Поле #%s'

	local material_glow = ix.util.GetMaterial('sprites/glow04_noz')
	local function DrawCorners(x, y, w, h, length, thickness)

		-- Top left

		surface.DrawRect(x, y, length, thickness)

		surface.DrawRect(x, y, thickness, length)



		-- Top right

		surface.DrawRect(x + (w - length), y, length, thickness)

		surface.DrawRect(x + (w - thickness), y, thickness, length)



		-- Bottom left

		surface.DrawRect(x, y + (h - length), thickness, length)

		surface.DrawRect(x, y + (h - thickness), length, thickness)



		-- Bottom right

		surface.DrawRect(x + (w - thickness), y + (h - length), thickness, length)

		surface.DrawRect(x + (w - length), y + (h - thickness), length, thickness)

	end

	--	surface.SetFont(medium_font)
	--	local text_w, text_h = surface.GetTextSize(text_terminal:format(self:id()))
	--	draw.SimpleText(text_terminal:format(self:id()), medium_font, render_size * 0.5 - text_w * 0.5, 6, color_white)
	--	surface.SetFont(small_font)
	--	local y = 32
	--	for i = 1, #self:get_forcefields() do
	--		local forcefield = self:get_forcefields()[i]
	--		local mode = forcefield:GetMode()
	--		forcefield_mode = forcefield:GetMode()
	--		currentForcefield = forcefield
	--		local modeIndex = mode
	--		surface.SetDrawColor(PLUGIN.modes[modeIndex][3])
	--		local text_w, text_h = surface.GetTextSize(text_forcefield:format(forcefield:EntIndex(), PLUGIN.modes[modeIndex][2])), 20
	--		surface.DrawRect(95, y, text_w+10, text_h)
	--		--surface.SetDrawColor(PLUGIN.modes[modeIndex][3])
	--		surface.SetDrawColor(color_white)
	--		DrawCorners(95, y, text_w+10, text_h, 3, 1)
	--		draw.SimpleText(text_forcefield:format(forcefield:EntIndex()), small_font, 100, y+4, color_white)
	--		--draw.SimpleText(text_forcefield:format(forcefield:EntIndex(), PLUGIN.modes[modeIndex][2]), small_font, 58, y+4, color_white)
	--		--draw.SimpleText(text_forcefield, small_font, 58, y+4, color_white)
	--		y = y + text_h + 6
	--	end

	local function glow_color(r, g, b, a, speed)
		speed = speed or 1
		local abs = math.abs(math.sin((RealTime() - 0.08) * speed))
		r = r * abs
		g = g * abs
		b = b * abs
		a = (a or 255) * abs

		return r, g, b, a
	end

	function ENT:Think()
		if (!self.m_bInitialized) then
			self:Initialize()
		end
	
		local bShouldDraw = EyePos():DistToSqr(self:GetPos()) < 16000
	
		if (!IsValid(self.panel) and bShouldDraw) then
		    self.panel = vgui.Create("ixFTerminalScreen")
		    self.panel.terminalEntity = self
		elseif (IsValid(self.panel) and !bShouldDraw) then
		    self.panel:Remove()
		end

		self:NextThink(CurTime() + 1)
		return true
	end
	function ENT:DrawScreen()
		if (!self.panel or halo.RenderedEntity() == self) then
			return
		end

		local up = self:GetUp()
		local right = self:GetRight()
		local forward = self:GetForward()

		local drawAng = self:GetAngles()
		drawAng:RotateAroundAxis(right, 180)
		drawAng:RotateAroundAxis(forward, 90)
		drawAng:RotateAroundAxis(up, 90)

		local drawPos = self:GetPos()
		drawPos:Add(right * (halfWide - 42.1) + up * (screenHeight - 26) + forward * -24.2)

		vgui.Start3D2D(drawPos, drawAng + Angle(0,-10,0), scale)
		vgui.MaxRange3D2D(84)
		self.panel:Paint3D2D()
		vgui.End3D2D()
	end

	function ENT:Draw()
		self:DrawModel()

		if (EyePos():DistToSqr(self:GetPos()) < 16000) then
			self:DrawScreen()
		end
	end

	function ENT:OnRemove()
		if (IsValid(self.panel)) then
			self.panel:Remove()
		end
		self:StopSound("combine_tech/civic_station/station_menu_alarm.wav")
		self:StopSound("terminal/combine_terminal_loop1.wav")

	end
end

function ENT:id()
	return self:GetNetVar('id')
end

function ENT:get_forcefields()
	local forcefields = {}

	for _, v in ipairs(ents.FindByClass('ix_forcefield')) do
		if v:id() == self:id() then
			forcefields[#forcefields + 1] = v
		end
	end

	return forcefields
end
