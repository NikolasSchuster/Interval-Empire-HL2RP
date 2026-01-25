
local gradient = ix.util.GetMaterial("vgui/gradient-u")
local gradient2 = ix.util.GetMaterial("vgui/gradient-d")

local PANEL = {}

AccessorFunc(PANEL, "color", "Color")
AccessorFunc(PANEL, "value", "Value", FORCE_NUMBER)
AccessorFunc(PANEL, "boostValue", "Boost", FORCE_NUMBER)
AccessorFunc(PANEL, "max", "Max", FORCE_NUMBER)

function PANEL:Init()
	self:SetTall(35)

	self.add = self:Add("DButton")
	self.add:SetSize(30, 30)
	self.add:Dock(RIGHT)
	self.add:DockMargin(2, 2, 2, 2)
	self.add:SetFont("interval_ui.Small")
	self.add:SetText("+")
	self.add.OnMousePressed = function()
		self.pressing = 1
		self:DoChange()
		self.add:SetAlpha(150)
	end
	self.add.OnMouseReleased = function()
		if (self.pressing) then
			self.pressing = nil
			self.add:SetAlpha(255)
		end
	end
	self.add.OnCursorExited = self.add.OnMouseReleased
	self.add.Paint = function(this, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(1, 84, 0))
	end

	self.sub = self:Add("DButton")
	self.sub:SetSize(30, 30)
	self.sub:Dock(LEFT)
	self.sub:DockMargin(2, 2, 2, 2)
	self.sub:SetFont("interval_ui.Small")
	self.sub:SetText("-")
	self.sub.OnMousePressed = function()
		self.pressing = -1
		self:DoChange()
		self.sub:SetAlpha(150)
	end
	self.sub.OnMouseReleased = function()
		if (self.pressing) then
			self.pressing = nil
			self.sub:SetAlpha(255)
		end
	end
	self.sub.OnCursorExited = self.sub.OnMouseReleased
	self.sub.Paint = function(this, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(157, 1, 1))
	end

	self.value = 0
	self.deltaValue = self.value
	self.max = 10

	self.bar = self:Add("DPanel")
	self.bar:Dock(FILL)
	self.bar.Paint = function(this, w, h)
		surface.SetDrawColor(0, 0, 0, 25)
		surface.DrawRect(0, 0, w, h)

		w, h = w - 4, h - 4

		local value = self.deltaValue / self.max

		if (value > 0) then
			local color = self.color and self.color or ix.config.Get("color")
			local boostedValue = self.boostValue or 0
			local add = 0

			if (self.deltaValue != self.value) then
				add = 35
			end

			-- your stat
			do
				if !(boostedValue < 0 and math.abs(boostedValue) > self.value) then
					-- surface.SetDrawColor(Color(0, 0, 0))
					-- surface.DrawRect(2, 2, w * value, h)

					draw.RoundedBox(6, 2, 2, w * value, h, Color(1, 84, 0, 246))
				end
			end

			-- boosted stat
			do
				local boostValue

				if (boostedValue != 0) then
					if (boostedValue < 0) then
						local please = math.min(self.value, math.abs(boostedValue))
						boostValue = ((please or 0) / self.max) * (self.deltaValue / self.value)
					else
						boostValue = ((boostedValue or 0) / self.max) * (self.deltaValue / self.value)
					end

					if (boostedValue < 0) then
						surface.SetDrawColor(200, 40, 40, 230)

						local bWidth = math.abs(w * boostValue)
						surface.DrawRect(2 + w * value - bWidth, 2, bWidth, h)

						surface.SetDrawColor(0, 0, 0)
						surface.SetMaterial(gradient)
						surface.DrawTexturedRect(2 + w * value - bWidth, 2, bWidth, h)
					else
						surface.SetDrawColor(1, 84, 0, 230)
						surface.DrawRect(2 + w * value, 2, w * boostValue, h)

						surface.SetDrawColor(0, 0, 0)
						surface.DrawRect(2 + w * value, 2, w * boostValue, h)
					end
				end
			end
		end
	end

	self.label = self.bar:Add("DLabel")
	self.label:Dock(FILL)
	self.label:SetExpensiveShadow(1, Color(0, 0, 0))
	self.label:SetContentAlignment(5)
end

function PANEL:Think()
	if (self.pressing) then
		if ((self.nextPress or 0) < CurTime()) then
			self:DoChange()
		end
	end

	self.deltaValue = math.Approach(self.deltaValue, self.value, FrameTime() * 15)
end

function PANEL:DoChange()
	if ((self.value == 0 and self.pressing == -1) or (self.value == self.max and self.pressing == 1)) then
		return
	end

	self.nextPress = CurTime() + 0.2

	if (self:OnChanged(self.pressing) != false) then
		self.value = math.Clamp(self.value + self.pressing, 0, self.max)
	end
end

function PANEL:OnChanged(difference)
end

function PANEL:Paint(w, h)
	draw.RoundedBox(2, 0, 0, w, h, Color(0, 0, 0))
end

function PANEL:SetText(text)
	self.label:SetFont("interval_ui.Small")
	self.label:SetText(text)
end

function PANEL:SetReadOnly()
	self.sub:Remove()
	self.add:Remove()
end

vgui.Register("ixAttributeBar", PANEL, "DPanel")

if (IsValid(ix.gui.characterMenu)) then
	ix.gui.characterMenu:Remove()

	--TODO: REMOVE ME
	ix.gui.characterMenu = vgui.Create("ixCharMenu")
end