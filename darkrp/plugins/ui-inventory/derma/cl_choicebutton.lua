
local buttonPadding = ScreenScale(14) * 0.5
local animationTime = 0.5

-- base menu button
DEFINE_BASECLASS("DButton")
local PANEL = {}

AccessorFunc(PANEL, "backgroundColor", "BackgroundColor")
AccessorFunc(PANEL, "backgroundAlpha", "BackgroundAlpha")
AccessorFunc(PANEL, "options", "Options")

function PANEL:Init()
	self:SetFont("interval_ui.Button")
	self:SetTextColor(Color(255, 255, 255))
	self:SetPaintBackground(false)
	self:SetContentAlignment(4)
	self:SetTextInset(buttonPadding, 0)
	self:TDLib():SetupTransition("FadeHover", 5, TDLibUtil.HoverFunc)

	self.padding = {32, 12, 32, 12} -- left, top, right, bottom
	self.backgroundColor = Color(0, 0, 0)
	self.backgroundAlpha = 128
	self.currentBackgroundAlpha = 0
end

function PANEL:GetPadding()
	return self.padding
end

function PANEL:SetPadding(left, top, right, bottom)
	self.padding = {
		left or self.padding[1],
		top or self.padding[2],
		right or self.padding[3],
		bottom or self.padding[4]
	}
end

function PANEL:SetText(text, noTranslation)
	BaseClass.SetText(self, noTranslation and text:utf8upper() or L(text):utf8upper())
end

function PANEL:SizeToContents()
	BaseClass.SizeToContents(self)

	local width, height = self:GetSize()
	self:SetSize(width + self.padding[1] + self.padding[3], height + self.padding[2] + self.padding[4])
end

local gradientLeft = surface.GetTextureID("vgui/gradient-l")

function PANEL:PaintBackground(w, h)
	-- surface.SetDrawColor(color_black)
	-- surface.SetTexture(gradientLeft)
	-- surface.DrawTexturedRect(0, 0, width, height - 10)

	-- surface.SetDrawColor(ColorAlpha(self.backgroundColor, self.currentBackgroundAlpha))
	-- surface.DrawRect(0, 0, width, height)

	-- surface.SetFont(self:GetFont())
	-- local textWidth, textHeight = surface.GetTextSize(self:GetText())

	-- ix.util.DrawText(self:GetText(), width * 0.5, height * 0.5, ColorAlpha(ix.config.Get("color"), this.FadeHover * 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Button.blur")

	-- draw.RoundedBox(0, 20, height - 15, self.FadeHover * textWidth, 2, self:GetTextColor())

	-- surface.DrawRect(10, 5, 5, 1)
	-- surface.DrawRect(10, 6, 1, 5-1)
	-- surface.DrawRect(textWidth + 40 -5, height - 20-1, 5, 1)
	-- surface.DrawRect(textWidth + 40 -1, height - 20-5, 1, 5-1)

	surface.SetDrawColor(ColorAlpha(color_black, 185))
	surface.DrawRect(0, 0, w, h)

	surface.SetDrawColor(ColorAlpha(color_white, 185))
	surface.DrawOutlinedRect(0, 0, w, h, 2)
end

function PANEL:Paint(width, height)
	self:PaintBackground(width, height)
	BaseClass.Paint(self, width, height)
end

function PANEL:SetTextColorInternal(color)
	BaseClass.SetTextColor(self, color)
	self:SetFGColor(color)
end

function PANEL:SetTextColor(color)
	self:SetTextColorInternal(color)
	self.color = color
end

function PANEL:SetDisabled(bValue)
	local color = self.color

	if (bValue) then
		self:SetTextColorInternal(Color(math.max(color.r - 60, 0), math.max(color.g - 60, 0), math.max(color.b - 60, 0)))
	else
		self:SetTextColorInternal(color)
	end

	BaseClass.SetDisabled(self, bValue)
end

function PANEL:OnMousePressed(code)
	if (self:GetDisabled()) then
		return
	end

	if (self.color) then
		self:SetTextColor(self.color)
	else
		self:SetTextColor(ix.config.Get("color"))
	end

	LocalPlayer():EmitSound("Helix.Press")

	if (code == MOUSE_LEFT and self.DoClick) then
		self:DoClick(self)
	elseif (code == MOUSE_RIGHT and self.DoRightClick) then
		self:DoRightClick(self)
	end
end

function PANEL:OnMouseReleased(key)
	if (self:GetDisabled()) then
		return
	end

	if (self.color) then
		self:SetTextColor(self.color)
	else
		self:SetTextColor(color_white)
	end
end

function PANEL:DoClick()
	if ix.gui.selector and IsValid(ix.gui.selector) then
		ix.gui.selector:Remove()
	end

	ix.gui.selector = vgui.Create("EditablePanel")
	ix.gui.selector:SetSize(ScrW(), ScrH())
	ix.gui.selector:Center()
	ix.gui.selector:MakePopup()

	ix.gui.selector.Paint = function(this, w, h)
		surface.SetDrawColor(ColorAlpha(color_black, 185))
		surface.DrawRect(0, 0, w, h)
	
		ix.util.DrawBlur(this, 9)

		local text = self:GetText()

		ix.util.DrawText(text, w * 0.5, 200, ix.config.Get("color"), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Button.blur")
		ix.util.DrawText(text, w * 0.5, 200, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Button")
	end

	ix.gui.selector.OnMousePressed = function(this, code)
		if (code == MOUSE_LEFT) then
			ix.gui.selector:Remove()
		end
	end

	local centered = ix.gui.selector:Add("DScrollPanel")
	centered:SetSize(400, 500)
	centered:Center()
	centered:MakePopup()

	centered.Paint = function(this, w, h)
		surface.SetDrawColor(ColorAlpha(color_black, 255))
		surface.DrawRect(0, 0, w, h)

		surface.SetDrawColor(ColorAlpha(color_white, 185))
		surface.DrawOutlinedRect(0, 0, w, h, 2)
	end

	local vbar = centered:GetVBar()
	if (vbar) then
		vbar:Hide()
		vbar:SetWide(0)
	end

	for k, v in pairs(self:GetOptions() or {}) do
		local button = centered:Add("ixMenuButton2")
		button:Dock(TOP)
		button:DockMargin(4, 4, 4, 4)
		button:SetTall(75)
		button:SetFont("interval_ui.Medium")
		button:SetContentAlignment(5)
		button:SetText(v)
		button.DoClick = function(this)
			self.selected = k
			self.text = v

			self:OnValueUpdated(k)
		end
		button.PaintOver = function(this, w, h)
			local text = self.text or v

			self:SetText(text)

			if (self.selected == k) then
				surface.SetDrawColor(ix.config.Get("color"))
				surface.DrawOutlinedRect(0, 0, w, h, 2)
			end
		end
	end

	local save = ix.gui.selector:Add("ixMenuButton2")
	save:SetSize(400, 50)
	save:SetFont("interval_ui.Medium")
	save:SetContentAlignment(5)
	save:SetText("Сохранить")
	save:Center()
	save:MakePopup()
	save.DoClick = function(this)
		ix.gui.selector:Remove()
	end

	local xPos, yPos = save:GetPos()

	save:SetPos(xPos, yPos + 350)

	save.Paint = function(this, w, h)
	end
end

function PANEL:OnValueUpdated(value)
end

vgui.Register("ixChoiceButton", PANEL, "DButton")

if (IsValid(ix.gui.characterMenu)) then
	ix.gui.characterMenu:Remove()

	--TODO: REMOVE ME
	ix.gui.characterMenu = vgui.Create("ixCharMenu")
end