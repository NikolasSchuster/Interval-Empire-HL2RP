
local PLUGIN = PLUGIN
local terminal
local cplogo = Material("intervalui/ui/terminal/combine.png","noclamp smooth")

surface.CreateFont("StationCHud2", {
    font = "Nagonia",
    size = ScreenScale(10),
    extended = true,
    scanlines = 0,
})

surface.CreateFont("StationCHud2.5", {
    font = "Nagonia",
    size = 28,
    extended = true,
    scanlines = 0,
})

surface.CreateFont("StationCHud1", {
    font = "Nagonia",
    weight = 1,
    size = 4,
    antialias = true,
    weight = 0
})


surface.CreateFont("StationCHud0.5", {
    font = "Inter Thin",
    weight = 1,
    extended = true,
    size = ScreenScale(4),
    antialias = true,
    weight = 0
})

surface.CreateFont("StationCHud0.5n", {
    font = "Inter",
    weight = 1,
    extended = true,
    size = ScreenScale(4),
    antialias = true,
    weight = 0
})

surface.CreateFont("StationCHud.warn", {
    font = "Nagonia",
    size = 8,
    extended = true,
    antialias = true,
    scanlines = 0,
})

surface.CreateFont("StationCHud3", {
    font = "Nagonia",
    size = ScreenScale(8),
    extended = true,
    antialias = true,
    scanlines = 0,
})

function PLUGIN:Think()
    for k, v in ipairs(ents.FindInSphere(LocalPlayer():GetPos(), 150)) do
        if v:GetClass() ==  "ix_forcefield_terminal" and IsValid(v) then
            local entityPos = v:GetPos()
            local distanceThreshold = 150
            for _, ply in ipairs(player.GetAll()) do
                if IsValid(ply) then
                    local playerPos = ply:GetPos()
                    local distance = playerPos:Distance(entityPos)
                    if distance <= distanceThreshold then
                        terminal = v
                    end
                end
            end
        end
    end
end

PANEL = {}

local function SawTooth(freq, offset, min, max)
	return max - (((CurTime() * freq) + offset) % 1) * (max - min)
end

local function DrawCenteredRect(x, y, width, height)
	surface.DrawRect(x - width * 0.5, y - height * 0.5, width, height)
end

function PANEL:Init()
	self.color = color_white
	self.freq = 1
end

function PANEL:SetColor(col)
	self.color = col
end

function PANEL:SetFrequency(freq)
	self.freq = tonumber(freq) or 1
end

function PANEL:SetLarge(bLarge)
	self.bLarge = tobool(bLarge)
end

function PANEL:Paint(w, h)
	surface.SetDrawColor(self.color)

	if (!self.bLarge) then
		local cubeSize = w * 0.5
		-- Top left
		local curve = SawTooth(self.freq, 0.75, cubeSize * 0.25, cubeSize)

		DrawCenteredRect(w * 0.25, h * 0.25, curve, curve)

		-- Top right
		curve = SawTooth(self.freq, 0.5, cubeSize * 0.25, cubeSize)

		DrawCenteredRect(w * 0.75, h * 0.25, curve, curve)

		-- Bottom right
		curve = SawTooth(self.freq, 0.25, cubeSize * 0.25, cubeSize)

		DrawCenteredRect(w * 0.75, h * 0.75, curve, curve)

		-- Bottom left
		curve = SawTooth(self.freq, 0, cubeSize * 0.25, cubeSize)

		DrawCenteredRect(w * 0.25, h * 0.75, curve, curve)
	else
		local curid = 0
		local cubeSize = (w * 0.25)

		for i = 0, 3 do
			if ((i + 1) % 2 == 0) then
				for ii = 3, 0, -1 do
					local size = SawTooth(self.freq, -(curid / 16), cubeSize / 3, cubeSize)
					local posx = ii * cubeSize + cubeSize * 0.5
					local posy = i * cubeSize + cubeSize * 0.5

					DrawCenteredRect(posx, posy, size, size)

					curid = curid + 1
				end
			else
				for ii = 0, 3 do
					local size = SawTooth(self.freq, -(curid / 16), cubeSize / 3, cubeSize)
					local posx = ii * cubeSize + cubeSize * 0.5
					local posy = i * cubeSize + cubeSize * 0.5

					DrawCenteredRect(posx, posy, size, size)

					curid = curid + 1
				end
			end
		end
	end
end

vgui.Register("ixHelixSpinner", PANEL)

local PANEL = {}

function PANEL:Init()
    self.color = Color(195,123,15)
    self.paintW = 0
end

function PANEL:Paint(width, height)
    if self.Hovered then
        self.paintW = Lerp(FrameTime() * 10, self.paintW, width)
    else
        self.paintW = Lerp(FrameTime() * 10, self.paintW, 0)
    end

    surface.SetDrawColor(146,87,32, 50)
    surface.DrawRect(1,1,self.paintW - 1,height - 1)

    surface.SetDrawColor(self.color)
    surface.DrawOutlinedRect(0,0,width,height)
end

vgui.Register("ixStationButton", PANEL, "DButton")

PANEL = {}

function PANEL:Init()
    self.paintW = 0
end

function PANEL:Paint(width, height)
    if self.Hovered then
        self.paintW = Lerp(FrameTime() * 10, self.paintW, width)
    else
        self.paintW = Lerp(FrameTime() * 10, self.paintW, 0)
    end

    surface.SetDrawColor(195,15,15, 50)
    surface.DrawRect(1,1,self.paintW - 1,height - 1)

    surface.SetDrawColor(195,15,15)
    surface.DrawOutlinedRect(0,0,width,height)
end

vgui.Register("ixStationAlertButton", PANEL, "DButton")

local PANEL = {}

function PANEL:Init()
    self:SetSize(ScrW() / 5, ScrH() / 5)
    self:SetPos(0,0)
    self.colorblue = Color(195,111,15)
    
    self.WelcomeMenu = self:Add("EditablePanel")
    self.WelcomeMenu:SetPos(0,0)
    self.WelcomeMenu:SetVisible(true)
    self.WelcomeMenu:SetSize(ScrW() / 5, ScrH() / 5)

    self.MainMenu = self:Add("EditablePanel")
    self.MainMenu:SetPos(0,0)
    self.MainMenu:SetVisible(false)
    self.MainMenu:SetSize(ScrW() / 5, ScrH() / 5)

    self.pcmenu = self:Add("EditablePanel")
    self.pcmenu:SetPos(0,0)
    self.pcmenu:SetVisible(false)
    self.pcmenu:SetSize(ScrW() / 5, ScrH() / 5)

    self.warnscreen = self:Add("EditablePanel")
    self.warnscreen:SetPos(0,0)
    self.warnscreen:SetVisible(false)
    self.warnscreen:SetSize(ScrW() / 5, ScrH() / 5)

    self.fieldscreen = self:Add("EditablePanel")
    self.fieldscreen:SetPos(0,0)
    self.fieldscreen:SetVisible(false)
    self.fieldscreen:SetSize(ScrW() / 5, ScrH() / 5)

    self.spinner = self:Add("ixHelixSpinner")
    self.spinner:SetSize(64, 64)
    self.spinner:SetPos(self:GetWide() * 0.5 - 32, self:GetTall() * 0.5 - 32)
    self.spinner:SetLarge(true)
    self.spinner:SetFrequency(0.8)
    self.spinner:SetPaintedManually(true)
    self.spinner:SetVisible(false)
    self.spinner:SetColor(self.colorblue)

    self.welcomebutton = self.WelcomeMenu:Add("ixStationButton")
    self.welcomebutton:SetSize(120,20)
    self.welcomebutton:SetPos(self:GetWide() / 2.7, self:GetTall() / 2.3)
    self.welcomebutton:SetText(string.utf8upper("ВОЙТИ"))
    self.welcomebutton:SetTextColor(self.colorblue)
    self.welcomebutton:SetFont("StationCHud0.5")
    self.welcomebutton.DoClick = function()
        surface.PlaySound("newtime/ui_click.wav")
        surface.PlaySound("newtime/ui_return.wav")
        self.WelcomeMenu:SetVisible(false)
        self.spinner:SetVisible(true)
        timer.Simple(math.random(0.5,1.5), function()
            if not IsValid(self) then return end
            self.spinner:SetVisible(false)
            self.labelhour:SetVisible(true)
            self.MainMenu:SetVisible(true)
        end)
    end

    self.returnbutton = self.MainMenu:Add("DButton") --#
    self.returnbutton:SetSize(120,20)
    self.returnbutton:SetPos(self:GetWide() / 2.7, self:GetTall() / 2)
    self.returnbutton:SetText(string.utf8upper("ВЫЙТИ"))
    self.returnbutton:SetTextColor(self.colorblue)
    self.returnbutton:SetFont("StationCHud0.5")
    self.returnbutton.DoClick = function()
        surface.PlaySound("newtime/ui_click.wav")
        surface.PlaySound("newtime/ui_return.wav")
        self.WelcomeMenu:SetVisible(true)
        self.labelhour:SetVisible(false)
        self.labelhourred:SetVisible(false)
        self.MainMenu:SetVisible(false)
    end
    self.returnbutton.Paint = function(s, w, h)
        if s.Hovered then
            s.paintW = Lerp(FrameTime() * 10, s.paintW or 0, w)
        else
            s.paintW = Lerp(FrameTime() * 10, s.paintW or 0, 0)
        end
        surface.SetDrawColor(146,87,32, 50)
        surface.DrawRect(1, 1, s.paintW - 1, h - 1)
        surface.SetDrawColor(self.colorblue)
        surface.DrawOutlinedRect(0, 0, w, h)
    end

    self.callbutton = self.MainMenu:Add("DButton")
    self.callbutton:SetSize(120,20)
    self.callbutton:SetPos(self:GetWide() / 2.7, self:GetTall() / 3)
    self.callbutton:SetText(string.utf8upper("ВЫЗОВ"))
    self.callbutton:SetTextColor(self.colorblue)
    self.callbutton:SetFont("StationCHud0.5")
    self.callbutton.DoClick = function()
        surface.PlaySound("newtime/ui_click.wav")
        self.WelcomeMenu:SetVisible(false)
        self.MainMenu:SetVisible(false)
        self.pcmenu:SetVisible(true)
    end
    self.callbutton.Paint = self.returnbutton.Paint

    self.fieldbutton = self.MainMenu:Add("DButton")
    self.fieldbutton:SetSize(120,20)
    self.fieldbutton:SetPos(self:GetWide() / 2.7, self:GetTall() / 4.5)
    self.fieldbutton:SetText(string.utf8upper("ПОЛЯ"))
    self.fieldbutton:SetTextColor(self.colorblue)
    self.fieldbutton:SetFont("StationCHud0.5")
    self.fieldbutton.DoClick = function()
        surface.PlaySound("newtime/ui_click.wav")
        self.MainMenu:SetVisible(false)
        self.fieldscreen:SetVisible(true)
        self.terminalEntity:SetSkin(2)
    end
    self.fieldbutton.Paint = self.returnbutton.Paint

    local modes = PLUGIN.modes

    local function createModeButton(modeIndex, yPos)
        local modeData = modes[modeIndex]
        if not modeData then return end

        local btn = self.fieldscreen:Add("DButton")
        btn:SetSize(140, 25)
        btn:SetPos(self:GetWide() / 2 - 70, yPos)
        btn:SetText(string.utf8upper(modeData[2]))
        btn:SetFont("StationCHud0.5")
        btn:SetTextColor(modeData[3])

        btn.Paint = function(s, w, h)

            if s.Hovered then
                s.paintW = Lerp(FrameTime() * 10, s.paintW or 0, w)
            else
                s.paintW = Lerp(FrameTime() * 10, s.paintW or 0, 0)
            end
            surface.SetDrawColor(146,87,32, 50)
            surface.DrawRect(1, 1, s.paintW - 1, h - 1)
            surface.SetDrawColor(self.colorblue)
            surface.DrawOutlinedRect(0, 0, w, h)
        end

        btn.DoClick = function()
            surface.PlaySound("newtime/ui_click.wav")
            if not IsValid(self.terminalEntity) then return end

            net.Start("ixTerminalSetAllFieldsMode")
            net.WriteEntity(self.terminalEntity)
            net.WriteUInt(modeIndex, 8)
            net.SendToServer()

            self.MainMenu:SetVisible(false)
            self.fieldscreen:SetVisible(false)
            self.spinner:SetVisible(true)
            timer.Simple(0.5, function()
                if IsValid(self) then
                    self.spinner:SetVisible(false)
                    self.MainMenu:SetVisible(true)
                end
            end)
        end

        return btn
    end

    local startY = 30
    local spacing = 35
    for i = 1, 3 do
        createModeButton(i, startY + (i-1)*spacing)
    end

    self.fieldsBack = self.fieldscreen:Add("ixStationButton")
    self.fieldsBack:SetSize(60, 18)
    self.fieldsBack:SetPos(self:GetWide() / 2 - 30, self:GetTall() - 30)
    self.fieldsBack:SetText(string.utf8upper("НАЗАД"))
    self.fieldsBack:SetTextColor(self.colorblue)
    self.fieldsBack:SetFont("StationCHud0.5")
    self.fieldsBack.DoClick = function()
        surface.PlaySound("newtime/ui_click.wav")
        self.fieldscreen:SetVisible(false)
        self.MainMenu:SetVisible(true)
        self.terminalEntity:SetSkin(0)
    end

    self.callpc = self.pcmenu:Add("EditablePanel")
    self.callpc:SetSize(150,80)
    self.callpc:SetPos(self:GetWide() / 3,self:GetTall() / 4.8)
    self.callpc.Paint = function(s,w,h)
        local sinalpha = TimedSin(.65, 45, 155, 0)
        surface.SetDrawColor(Color(146,87,32, 50),Color(195,123,15))
        surface.SetMaterial(cplogo)
        surface.DrawTexturedRect(s:GetWide() / 3.15,s:GetTall() - 70,w / 2.5,h / 1.5)

        surface.SetDrawColor(146,87,32, 50)
        surface.DrawRect(0,0,w,h)

        surface.SetDrawColor(self.colorblue)
        surface.DrawOutlinedRect(0,0,w,h,2)
    end

    self.warning = self.callpc:Add("DLabel")
    self.warning:SetSize(200,30)
    self.warning:SetPos(self:GetWide() / 8, self:GetTall() / 30)
    self.warning:SetText(string.utf8upper([[ВНИМАНИЕ !]]))
    self.warning:SetTextColor(self.colorblue)
    self.warning:SetFont("StationCHud0.5")

    self.warning2 = self.callpc:Add("DLabel")
    self.warning2:SetSize(200,30)
    self.warning2:SetPos(self:GetWide() / 30, self:GetTall() / 8)
    self.warning2:SetText(string.utf8upper([[            ЛОЖНАЯ ТРЕВОГА 
 ПОВЛЕЧЕТ ЗА СОБОЙ НАКАЗАНИЕ !]]))
    self.warning2:SetTextColor(self.colorblue)
    self.warning2:SetFont("StationCHud.warn")

    self.returnpcbutton = self.pcmenu:Add("ixStationButton")
    self.returnpcbutton:SetSize(60,18)
    self.returnpcbutton:SetPos(self:GetWide() / 3.2,self:GetTall() / 1.35)
    self.returnpcbutton:SetText(string.utf8upper("НАЗАД")) 
    self.returnpcbutton:SetTextColor(self.colorblue)
    self.returnpcbutton:SetFont("StationCHud0.5")
    self.returnpcbutton.paintW = 0
    self.returnpcbutton.DoClick = function(s,w,h)
        surface.PlaySound("trexhla/civil_station_appuie.mp3")
        surface.PlaySound("trexhla/civil_station_fermer.mp3")
        self.WelcomeMenu:SetVisible(false)
        self.pcmenu:SetVisible(false)
        self.MainMenu:SetVisible(true)
    end

    self.buttonnet = self.pcmenu:Add("ixStationButton")
    self.buttonnet:SetSize(60,18)
    self.buttonnet:SetPos(self:GetWide() / 1.8,self:GetTall() / 1.35)
    self.buttonnet:SetText(string.utf8upper("ВЫЗВАТЬ")) 
    self.buttonnet:SetTextColor(self.colorblue)
    self.buttonnet:SetFont("StationCHud0.5")
    self.buttonnet.paintW = 0
    self.buttonnet.DoClick = function(s,w,h)
        if LocalPlayer():IsCombine() then return LocalPlayer():Notify("Ты не можешь вызвать сотрудника ГО.") or surface.PlaySound("newtime/ui_return.wav")  end
        surface.PlaySound("newtime/ui_click.wav")
        surface.PlaySound("newtime/ui_return.wav")

        
        self.WelcomeMenu:SetVisible(false)
        self.pcmenu:SetVisible(false)
        self.MainMenu:SetVisible(false)
        self.warnscreen:SetVisible(true)

        self.labelhour:SetVisible(false)

        self.labelhourred:SetVisible(true)

        net.Start("ixTerminalRequest")
        net.SendToServer()
    end

    self.alertpc = self.warnscreen:Add("EditablePanel")
    self.alertpc:SetSize(150,80)
    self.alertpc:SetPos(self:GetWide() / 3,self:GetTall() / 4.8)
    self.alertpc.Paint = function(s,w,h)
        local sinalpha = TimedSin(.65, 45, 155, 0)
        surface.SetDrawColor(Color(146,87,32, 50),Color(195,123,15))
        surface.SetMaterial(cplogo)
        surface.DrawTexturedRect(s:GetWide() / 3.15,s:GetTall() - 70,w / 2.5,h / 1.5)

        surface.SetDrawColor(146,87,32, 50)
        surface.DrawRect(0,0,w,h)

        surface.SetDrawColor(195,15,15)
        surface.DrawOutlinedRect(0,0,w,h,2)
    end

    self.alertpc1 = self.alertpc:Add("DLabel")
    self.alertpc1:SetSize(200,30)
    self.alertpc1:SetPos(self:GetWide() / 8, self:GetTall() / 30)
    self.alertpc1:SetText(string.utf8upper([[ОЖИДАЙТЕ]]))
    self.alertpc1:SetTextColor(Color(195,123,15))
    self.alertpc1:SetFont("StationCHud0.5")

    self.alertpc2 = self.alertpc:Add("DLabel")
    self.alertpc2:SetSize(200,30)
    self.alertpc2:SetPos(self:GetWide() / 30, self:GetTall() / 8)
    self.alertpc2:SetText(string.utf8upper([[                   СОТРУДНИКИ 
ГРАЖ ДАНСКОЙ ОБОРОНЫ В ПУТИ !]]))
    self.alertpc2:SetTextColor(Color(195,123,15))
    self.alertpc2:SetFont("StationCHud.warn")

    if LocalPlayer():IsCombine()  then
        self.returnpcwarnbutton = self.warnscreen:Add("ixStationAlertButton")
        self.returnpcwarnbutton:SetSize(200,20)
        self.returnpcwarnbutton:SetPos(self:GetWide() / 3.75,self:GetTall() / 1.35)
        self.returnpcwarnbutton:SetText(string.utf8upper("ОСТАНОВИТЬ ТРЕВОГУ")) 
        self.returnpcwarnbutton:SetTextColor(Color(195,123,15))
        self.returnpcwarnbutton:SetFont("StationCHud0.5")
        self.returnpcwarnbutton.paintW = 0
        self.returnpcwarnbutton.DoClick = function(s,w,h)
            surface.PlaySound("newtime/ui_click.wav")
            surface.PlaySound("newtime/ui_return.wav")
            self.WelcomeMenu:SetVisible(false)
            self.pcmenu:SetVisible(false)
            self.warnscreen:SetVisible(false)
            self.MainMenu:SetVisible(true)
        
            self.labelhour:SetVisible(true)
            
            self.labelhourred:SetVisible(false)
        
            net.Start("ixTerminalStopRequest")
            net.SendToServer()
        end
    end


    local format = ix.option.Get("24hourTime", false) and "%A %d %B %Y. %H:%M" or "%A %d %B %Y. %I:%M %p"
    self.labelhour = self:Add("DLabel")
    self.labelhour:SetSize(200,30)
    self.labelhour:SetVisible(false)
    self.labelhour:SetPos(self:GetWide() / 3.5, self:GetTall() / 1.8)
    self.labelhour:SetText(ix.date.GetFormatted(format))
    self.labelhour:SetTextColor(self.colorblue)
    self.labelhour:SetFont("StationCHud0.5n")
    self.labelhour.Think = function()
        local new = ix.date.GetFormatted(format)
        if self.labelhour:GetText() != new then
            self.labelhour:SetText(new)
        end
    end

    self.labelhourred = self:Add("DLabel")
    self.labelhourred:SetSize(200,30)
    self.labelhourred:SetVisible(false)
    self.labelhourred:SetPos(self:GetWide() / 3.35, self:GetTall() / 1.5)
    self.labelhourred:SetText(ix.date.GetFormatted(format))
    self.labelhourred:SetTextColor(Color(195,123,15))
    self.labelhourred:SetVisible(false)
    self.labelhourred:SetFont("StationCHud0.5n")
    self.labelhourred.Think = function()
        local new = ix.date.GetFormatted(format)
        if self.labelhourred:GetText() != new then
            self.labelhourred:SetText(new)
        end
    end
    
    if IsValid(terminal) then
        if terminal:IsAlerting() then
            self.pcmenu:SetVisible(false)
            self.MainMenu:SetVisible(false)
            self.WelcomeMenu:SetVisible(false)
            self.warnscreen:SetVisible(true )
        
            self.labelhour:SetVisible(false)
        
            self.labelhourred:SetVisible(true)
        end
    end
end


function PANEL:SetTerminalEntity(ent)
    self.terminalEntity = ent
end


vgui.Register('ixFTerminalScreen', PANEL, 'EditablePanel')