--[[-------------------------------------------------------------------------
    ОБЩИЕ СТИЛИ И УТИЛИТЫ VIZOR
---------------------------------------------------------------------------]]
surface.CreateFont("VizorTitle", {
    font = "LCD",
    size = 24,
    weight = 500,
    antialias = true
})

surface.CreateFont("12345", {
    font = "LCD",
    size = 16,
    weight = 400,
    antialias = true
})

surface.CreateFont("23145312", {
    font = "LCD",
    size = 12,
    weight = 400,
    antialias = true
})

surface.CreateFont("VizorTabs", {
    font = "LCD",
    size = 14,
    weight = 500,
    antialias = true
})

surface.CreateFont("22334", {
    font = "LCD",
    size = 28,
    weight = 600,
    antialias = true
})

local VIZOR_COLORS = {
    BACKGROUND = Color(20, 15, 8, 240),
    BORDER = Color(255, 140, 0, 120),
    GLOW = Color(255, 174, 0, 255),
    TEXT = Color(255, 220, 150, 255),
    TEXT_DIM = Color(255, 174, 0, 220),
    HIGHLIGHT = Color(255, 174, 0, 255),
    PROGRESS_BG = Color(40, 30, 15, 200),
    PROGRESS_FILL = Color(255, 174, 0, 255),
    TAB_ACTIVE = Color(255, 140, 0, 80),
    TAB_INACTIVE = Color(100, 70, 20, 40),
    SUCCESS = Color(100, 255, 100, 255),
    ERROR = Color(255, 80, 80, 255),
    WARNING = Color(255, 200, 0, 255)
}

local function DrawVizorFrame(panel, w, h)
    ix.util.DrawBlur(panel, 10)

    draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 120))

    surface.SetDrawColor(color_white)
    surface.SetMaterial(panel.IsBlank and Material("interval_ui/terminal/bg3_blank.png") or Material("interval_ui/terminal/bg2.png"))
    surface.DrawTexturedRect(0, 0, w, h)
end

ix.vizorWindows = ix.vizorWindows or {}

local function CloseAllVizorWindows()
    for k, v in pairs(ix.vizorWindows) do
        ix.vizorWindows[k] = nil
        if IsValid(v) then
            v:Remove()
        end
    end
end

local function RegisterVizorWindow(panel)
    CloseAllVizorWindows()
    ix.vizorWindows[panel] = panel
end

--[[-------------------------------------------------------------------------
    ПАНЕЛЬ ЗАГРУЗКИ (Vizor 2 Style)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(false)
    self:MakePopup()
    self:SetKeyboardInputEnabled(false)
    
    self.startTime = CurTime()
    self.loadTime = 2.5
    self.loaded = false
    
    self.loadingText = "C77 COMPUTER SYSTEMS JRMIE LLC / #" .. math.random(33700, 33800) .. " / build 517"
    self.subText = "ИНИЦИАЛИЗАЦИЯ СИСТЕМЫ..."
    
    self.textAlpha = 255
    self.textDirection = -1
    self.blinkTimer = 0
end

function PANEL:Think()
    local elapsed = CurTime() - self.startTime
    
    if CurTime() > self.blinkTimer then
        self.blinkTimer = CurTime() + 0.1
        self.textAlpha = math.Clamp(self.textAlpha + (self.textDirection * 25), 150, 255)
        if self.textAlpha <= 150 or self.textAlpha >= 255 then
            self.textDirection = self.textDirection * -1
        end
    end
    
    if elapsed >= self.loadTime and not self.loaded then
        self.loaded = true
        timer.Simple(0.3, function()
            if IsValid(self) then
                self:Remove()
                vgui.Create("ixVizorMainMenu")
            end
        end)
    end
end

function PANEL:Paint(w, h)
    DrawVizorFrame(self, w, h)
    
    local progress = math.Clamp((CurTime() - self.startTime) / self.loadTime, 0, 1)
    local barWidth = w * 0.4
    local barHeight = 25
    local barX = (w - barWidth) / 2
    local barY = h * 0.6
    
    surface.SetDrawColor(VIZOR_COLORS.PROGRESS_BG)
    surface.DrawRect(barX, barY, barWidth, barHeight)
    
    local pulse = math.sin(CurTime() * 8) * 0.2 + 0.8
    surface.SetDrawColor(
        VIZOR_COLORS.PROGRESS_FILL.r,
        VIZOR_COLORS.PROGRESS_FILL.g,
        VIZOR_COLORS.PROGRESS_FILL.b,
        255 * pulse
    )
    surface.DrawRect(barX, barY, barWidth * progress, barHeight)
    
    surface.SetDrawColor(VIZOR_COLORS.GLOW)
    surface.DrawOutlinedRect(barX, barY, barWidth, barHeight, 2)

    surface.SetDrawColor(color_white)
    surface.SetMaterial(Material("interval_ui/terminal/logo_center.png"))
    surface.DrawTexturedRect(w/2 - 225, h/2 - 190, 450, 185)

    surface.SetDrawColor(color_white)
    surface.SetMaterial(Material("interval_ui/terminal/text_right.png"))
    surface.DrawTexturedRect(w - 500, 20, 470, 150)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorLoading", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ГЛАВНОЕ МЕНЮ (Vizor 3 Style)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(false)
    self:MakePopup()
    self:SetKeyboardInputEnabled(false)
    
    self.sessionId = math.random(33700, 33800)
    self.buildNumber = "build 517"
    local names = {"Jeremy Arch", "A. Vance", "E. Mossman", "I. Kleiner", "B. Calhoun"}
    self.userName = table.Random(names)
    
    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(40, 90, 40, 40)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("Здравствуйте, " .. LocalPlayer():Name() .. "!")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.title:SetContentAlignment(4)
    self.title:SetTextInset(70, 0)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 20)
    self.title.PaintOver = function(self, w, h)
        surface.SetDrawColor(VIZOR_COLORS.TEXT_DIM)
        surface.SetMaterial(Material("interval_ui/terminal/alliance.png"))
        surface.DrawTexturedRect(0, 0, 48, 48)
    end
    
    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("/ Выберите программу:")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.subtitle:SetContentAlignment(4)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 50)
    
    self.btnRegister = self:CreateMenuButton("| РЕГИСТРАЦИЯ ГРАЖДАНСКОГО ЛИЦА", function()
        vgui.Create("ixVizorCIDCreator")
    end)
    
    self.btnDatabase = self:CreateMenuButton("| ПРОСМОТРЕТЬ БАЗУ ГРАЖДАНСКИХ ЛИЦ", function()
        vgui.Create("ixVizorDatabase")
    end)
    
    self.btnExit = self:CreateMenuButton("| ЗАВЕРШИТЬ РАБОТУ", function()
        self:Remove()
    end)
end

function PANEL:CreateMenuButton(text, onClick)
    local btn = self.mainPanel:Add("DButton")
    btn:Dock(TOP)
    btn:SetTall(80)
    btn:SetText("")
    btn.DoClick = onClick
    
    btn.Paint = function(b, w, h)
        draw.RoundedBox(0, 0, 0, w, h, ColorAlpha(VIZOR_COLORS.TEXT_DIM, 10))

        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 40)
            surface.DrawRect(0, 0, w, h)
            
            surface.SetDrawColor(VIZOR_COLORS.GLOW)
            surface.DrawRect(0, 0, w, 2)
            surface.DrawRect(0, h-2, w, 2)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        
        local displayText = b:IsHovered() and "> " .. text .. " <" or text
        draw.SimpleText(displayText, "interval_ui.SubTitle", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.TEXT, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    btn:DockMargin(0, 0, 0, 20)
    return btn
end

function PANEL:Paint(w, h)
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorMainMenu", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    СОЗДАНИЕ CID КАРТЫ (Vizor 4 Style)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(false)
    self:MakePopup()
    
    self.sessionId = math.random(33700, 33800)
    
    self.mainPanel = self:Add("DScrollPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(35, 90, 35, 35)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("Регистрация гражданского лица")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.title:SetContentAlignment(4)
    self.title:SizeToContents()
    self.title:SetTextInset(70, 0)
    self.title:DockMargin(0, 0, 0, 10)
    self.title.PaintOver = function(self, w, h)
        surface.SetDrawColor(VIZOR_COLORS.TEXT_DIM)
        surface.SetMaterial(Material("interval_ui/terminal/alliance.png"))
        surface.DrawTexturedRect(0, 0, 48, 48)
    end
    
    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("| Введите данные:")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.subtitle:SetContentAlignment(4)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 30)
    
    local fieldHeight = 40
    
    self.txtName = self:CreateInputField("Ф.И.О.:", "ВВЕДИТЕ ПОЛНОЕ ИМЯ", fieldHeight)
    self.txtOrigin = self:CreateInputField("ОТКУДА:", "СИТИ-XX, СТРАНА/РЕГИОН", fieldHeight)
    self.txtPurpose = self:CreateInputField("ЦЕЛЬ:", "РАБОТА, МИГРАЦИЯ, ПОИСК РОДСТВЕННИКОВ", fieldHeight)

    local statusList = {
        "Отброс Общества",
        "Переведенный Гражданин",
        "Гражданин Сектора",
        "Добропорядочный гражданин",
        "Уважаемый Гражданин",
        "Почитаемый Гражданин",
        "Высокопоставленный Гражданин",
        "Истинный Гражданин"
    }

    self.lblStatus = self.mainPanel:Add("DLabel")
    self.lblStatus:Dock(TOP)
    self.lblStatus:SetText("СТАТУС ГРАЖДАНИНА:")
    self.lblStatus:SetFont("interval_ui.Small")
    self.lblStatus:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblStatus:SetContentAlignment(4)
    self.lblStatus:DockMargin(20, 0, 0, 5)

    self.cmbStatus = self.mainPanel:Add("DComboBox")
    self.cmbStatus:Dock(TOP)
    self.cmbStatus:SetTall(fieldHeight)
    self.cmbStatus:SetValue("ВЫБЕРИТЕ СТАТУС")
    for _, s in ipairs(statusList) do
        self.cmbStatus:AddChoice(s)
    end
    self.cmbStatus:DockMargin(20, 0, 20, 20)

    self.cmbStatus.Paint = function(cmb, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 40)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    self.lblCombat = self.mainPanel:Add("DLabel")
    self.lblCombat:Dock(TOP)
    self.lblCombat:SetText("ЕСТЬ ЛИ БОЕВОЙ ОПЫТ?")
    self.lblCombat:SetFont("interval_ui.Small")
    self.lblCombat:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblCombat:SetContentAlignment(4)
    self.lblCombat:DockMargin(20, 0, 0, 5)
    
    self.cmbCombat = self.mainPanel:Add("DComboBox")
    self.cmbCombat:Dock(TOP)
    self.cmbCombat:SetTall(fieldHeight)
    self.cmbCombat:SetValue("ВЫБЕРИТЕ ВАРИАНТ")
    self.cmbCombat:AddChoice("НЕТ")
    self.cmbCombat:AddChoice("БАЗОВАЯ ПОДГОТОВКА")
    self.cmbCombat:AddChoice("ОПЫТ ГРАЖДАНСКОЙ ВОЙНЫ")
    self.cmbCombat:AddChoice("ОПЫТ СОПРОТИВЛЕНИЯ")
    self.cmbCombat:AddChoice("ВОЕННЫЙ ОПЫТ")
    self.cmbCombat:DockMargin(20, 0, 20, 20)
    
    self.cmbCombat.Paint = function(cmb, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 40)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    self.lblAppearance = self.mainPanel:Add("DLabel")
    self.lblAppearance:Dock(TOP)
    self.lblAppearance:SetText("ОПИСАНИЕ ВНЕШНОСТИ:")
    self.lblAppearance:SetFont("interval_ui.Small")
    self.lblAppearance:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblAppearance:SetContentAlignment(4)
    self.lblAppearance:DockMargin(20, 0, 0, 5)
    
    self.txtAppearance = self.mainPanel:Add("DTextEntry")
    self.txtAppearance:Dock(TOP)
    self.txtAppearance:SetTall(100)
    self.txtAppearance:SetMultiline(true)
    self.txtAppearance:SetPlaceholderText("РОСТ, ВЕС, ЦВЕТ ВОЛОС/ГЛАЗ, ОТЛИЧИТЕЛЬНЫЕ ЧЕРТЫ...")
    self.txtAppearance:DockMargin(20, 0, 20, 35)
    
    self.txtAppearance.Paint = self:GetInputPaint()
    
    self.buttonPanel = self.mainPanel:Add("DPanel")
    self.buttonPanel:Dock(TOP)
    self.buttonPanel:SetTall(50)
    self.buttonPanel:DockPadding(30, 10, 30, 0)
    self.buttonPanel.Paint = function() end
    
    self.btnCancel = self:CreateActionButton("> ОТМЕНИТЬ", function()
        self:Remove()
        vgui.Create("ixVizorMainMenu")
    end, Color(255, 100, 100))
    
    self.btnConfirm = self:CreateActionButton("> ПОДТВЕРДИТЬ", function()
        self:SubmitCID()
    end, VIZOR_COLORS.HIGHLIGHT)
end

function PANEL:CreateInputField(label, placeholder, height)
    local lbl = self.mainPanel:Add("DLabel")
    lbl:Dock(TOP)
    lbl:SetText(label)
    lbl:SetFont("interval_ui.Small")
    lbl:SetTextColor(VIZOR_COLORS.TEXT)
    lbl:SetContentAlignment(4)
    lbl:DockMargin(20, 0, 0, 5)
    
    local txt = self.mainPanel:Add("DTextEntry")
    txt:Dock(TOP)
    txt:SetTall(height)
    txt:SetPlaceholderText(placeholder)
    txt:DockMargin(20, 0, 20, 20)
    txt.Paint = self:GetInputPaint()
    
    return txt
end

function PANEL:GetInputPaint()
    return function(txt, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        
        if txt:GetText() == "" then
            draw.SimpleText(txt:GetPlaceholderText(), "interval_ui.Small", 5, h/2, 
                Color(VIZOR_COLORS.TEXT_DIM.r, VIZOR_COLORS.TEXT_DIM.g, VIZOR_COLORS.TEXT_DIM.b, 150), 
                TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
        
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
end

function PANEL:CreateActionButton(text, onClick, color)
    local btn = self.buttonPanel:Add("DButton")
    btn:Dock(LEFT)
    btn:SetWide(220)
    btn:SetText("")
    btn.DoClick = onClick
    
    btn.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        local displayText = b:IsHovered() and ">> " .. string.sub(text, 3) .. " <<" or text
        draw.SimpleText(displayText, "interval_ui.Medium", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return btn
end

function PANEL:SubmitCID()
    local name = string.Trim(self.txtName:GetText() or "")
    local origin = string.Trim(self.txtOrigin:GetText() or "")
    local purpose = string.Trim(self.txtPurpose:GetText() or "")
    local status = self.cmbStatus:GetValue()
    local combat = self.cmbCombat:GetValue()
    local appearance = string.Trim(self.txtAppearance:GetText() or "")
    
    if string.len(name) < 3 then
        Derma_Message("ВВЕДИТЕ КОРРЕКТНОЕ ФИО (МИНИМУМ 3 СИМВОЛА)", "ОШИБКА", "OK")
        return
    end
    
    if string.len(origin) < 2 then
        Derma_Message("ВВЕДИТЕ МЕСТО ПРИБЫТИЯ", "ОШИБКА", "OK")
        return
    end
    
    if string.len(purpose) < 2 then
        Derma_Message("ВВЕДИТЕ ЦЕЛЬ ВИЗИТА", "ОШИБКА", "OK")
        return
    end
    
    if status == "ВЫБЕРИТЕ СТАТУС" then
        Derma_Message("ВЫБЕРИТЕ СТАТУС ГРАЖДАНИНА", "ОШИБКА", "OK")
        return
    end
    
    if combat == "ВЫБЕРИТЕ ВАРИАНТ" then
        combat = "НЕТ"
    end
    
    netstream.Start("SubmitNewCID", {
        name,
        origin,
        purpose,
        combat,
        appearance,
        status
    })
    
    self:Remove()
    vgui.Create("ixVizorMainMenu")
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorCIDCreator", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ОКНО ПРОСМОТРА ГРАЖДАНИНА (Vizor 6 Style)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()
    
    self.sessionId = math.random(33700, 33800)
    self.citizenData = {}

    self.backPanel = self:Add("DPanel")
    self.backPanel:Dock(FILL)
    self.backPanel:DockPadding(30, 80, 30, 30)

    self.mainPanel = self.backPanel:Add("DScrollPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("База гражданских лиц")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.title:SetContentAlignment(4)
    self.title:SetTextInset(70, 0)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 5)
    self.title.PaintOver = function(self, w, h)
        surface.SetDrawColor(VIZOR_COLORS.TEXT_DIM)
        surface.SetMaterial(Material("interval_ui/terminal/alliance.png"))
        surface.DrawTexturedRect(0, 0, 48, 48)
    end
    
    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("| Загрузка... |")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    self.subtitle:SetContentAlignment(4)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 30)
    
    self.infoPanel = self:CreateInfoPanel()
    self.statsPanel = self:CreateStatsPanel()
    self.descPanel = self:CreateDescriptionPanel()
    self.buttonPanel = self:CreateActionButtons()
end

function PANEL:CreateInfoPanel()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(200)
    panel:DockMargin(0, 0, 0, 20)
    
    panel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 20)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
    end
    
    self.infoText = panel:Add("DLabel")
    self.infoText:Dock(FILL)
    self.infoText:SetText("")
    self.infoText:SetFont("interval_ui.Medium")
    self.infoText:SetTextColor(VIZOR_COLORS.TEXT)
    self.infoText:SetWrap(true)
    self.infoText:DockMargin(20, 15, 20, 15)
    
    return panel
end

function PANEL:CreateStatsPanel()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(120) 
    panel:DockMargin(0, 0, 0, 20)
    
    panel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 20)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
    end
    

    local loyaltyPanel = self:CreateStatPanel(panel, "ОЧКИ ЛОЯЛЬНОСТИ", 0)
    loyaltyPanel:Dock(LEFT)
    loyaltyPanel:SetWide(200)
    loyaltyPanel:DockMargin(0, 10, 5, 10)
    
    local violationsPanel = self:CreateStatPanel(panel, "ОЧКИ НАРУШЕНИЙ", 0)
    violationsPanel:Dock(LEFT)
    violationsPanel:SetWide(200)
    violationsPanel:DockMargin(5, 10, 5, 10)
    
    local statusPanel = self:CreateStatPanel(panel, "СТАТУС ГРАЖДАНИНА", "НЕИЗВЕСТНО")
    statusPanel:Dock(LEFT)
    statusPanel:SetWide(300)
    statusPanel:DockMargin(5, 10, 0, 10)
    

    self.loyaltyLabel = loyaltyPanel.valueLbl
    self.violationsLabel = violationsPanel.valueLbl
    self.statusLabel = statusPanel.valueLbl
    
    return panel
end


function PANEL:CreateStatPanel(parent, label, initialValue)
    local panel = parent:Add("DPanel")
    panel.Paint = function() end
    
    local lblLabel = panel:Add("DLabel")
    lblLabel:Dock(TOP)
    lblLabel:SetTall(40)
    lblLabel:SetText(label)
    lblLabel:SetFont("interval_ui.Small")
    lblLabel:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    lblLabel:SetContentAlignment(5)
    lblLabel:DockMargin(0, 5, 0, 0)
    
    local lblValue = panel:Add("DLabel")
    lblValue:Dock(FILL)
    lblValue:SetText(tostring(initialValue))
    lblValue:SetFont("interval_ui.Medium")
    lblValue:SetTextColor(VIZOR_COLORS.TEXT)
    lblValue:SetContentAlignment(5)
    
    panel.valueLbl = lblValue
    return panel
end

function PANEL:CreateDescriptionPanel()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(FILL)
    panel:DockMargin(0, 0, 0, 20)
    
    panel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 20)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
    end
    
    self.combatDesc = self:CreateDescriptionLabel(panel, "БОЕВОЙ ОПЫТ", 1)
    self.appearanceDesc = self:CreateDescriptionLabel(panel, "ВНЕШНОСТЬ", 2)
    
    return panel
end

function PANEL:CreateDescriptionLabel(parent, label, pos)
    local panel = parent:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(parent:GetTall() / 2)
    panel.Paint = function() end
    
    local lblLabel = panel:Add("DLabel")
    lblLabel:Dock(TOP)
    lblLabel:SetTall(25)
    lblLabel:SetText(label .. ":")
    lblLabel:SetFont("interval_ui.Small")
    lblLabel:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    lblLabel:DockMargin(15, pos == 1 and 10 or 5, 0, 0)
    
    local lblValue = panel:Add("DLabel")
    lblValue:Dock(FILL)
    lblValue:SetText("ЗАГРУЗКА...")
    lblValue:SetFont("interval_ui.Medium")
    lblValue:SetTextColor(VIZOR_COLORS.TEXT)
    lblValue:SetWrap(true)
    lblValue:DockMargin(15, 5, 15, pos == 1 and 10 or 15)
    
    return lblValue
end

function PANEL:CreateActionButtons()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(50)
    panel:DockPadding(10, 0, 10, 0)
    panel.Paint = function() end
    
    local buttons = {
        {text = "> ИЗМЕНИТЬ ДАННЫЕ", action = function()
            if self.citizenData and not self.citizenData.deleted then
                local edit = vgui.Create("ixVizorEditCitizen")
                edit:SetCitizen(self.citizenData)
                edit:SetParent(self)
            elseif self.citizenData and self.citizenData.deleted then
                Derma_Message("Невозможно редактировать удалённую карту", "ОШИБКА", "OK")
            end
        end, color = VIZOR_COLORS.TEXT},
        {text = "> ЛИЧНОЕ ДЕЛО", action = function()
            if self.citizenData then
                self:Remove()
                vgui.Create("ixVizorPersonalFile"):SetCitizen(self.citizenData)
            end
        end, color = VIZOR_COLORS.TEXT},
        {text = "> УДАЛИТЬ ИЗ БАЗЫ", action = function()
            if self.citizenData and self.citizenData.deleted then
                Derma_Message("Эта карта уже помечена как ошибочная", "ИНФОРМАЦИЯ", "OK")
                return
            end
            Derma_Query("ПОМЕТИТЬ ГРАЖДАНИНА " .. (self.citizenData.name or "") .. " КАК ОШИБОЧНОГО?\n(Карта останется у владельца)", "ПОДТВЕРЖДЕНИЕ",
                "ДА", function() 
                    netstream.Start("DeleteCitizen", {citizen = self.citizenData})
                    Derma_Message("ГРАЖДАНИН ПОМЕЧЕН КАК ОШИБОЧНЫЙ", "УСПЕХ", "OK")
                    self:Remove()
                    vgui.Create("ixVizorDatabase")
                end,
                "НЕТ", function() end)
        end, color = VIZOR_COLORS.ERROR},
        {text = "> НАЗАД", action = function() 
            self:Remove()
            vgui.Create("ixVizorDatabase")
        end, color = VIZOR_COLORS.TEXT}
    }
    
    for i, btnData in ipairs(buttons) do
        local btn = self:CreateActionButton(panel, btnData.text, btnData.action, btnData.color)
        if i == 1 then
            btn:Dock(LEFT)
        elseif i == 4 then
            btn:Dock(RIGHT)
        else
            btn:Dock(LEFT)
            btn:DockMargin(10, 0, 0, 0)
        end
    end
    
    return panel
end

function PANEL:CreateActionButton(parent, text, onClick, color)
    local btn = parent:Add("DButton")
    btn:SetWide(200)
    btn:SetText("")
    btn.DoClick = onClick
    
    btn.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        
        local displayText = b:IsHovered() and ">> " .. string.sub(text, 3) .. " <<" or text
        draw.SimpleText(displayText, "interval_ui.Small", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return btn
end

function PANEL:SetCitizen(data)
    self.citizenData = data
    
    if data.deleted then
        self.subtitle:SetText("/// ОШИБКА: ЗАПИСЬ УДАЛЕНА ///")
        self.subtitle:SetTextColor(VIZOR_COLORS.ERROR)
    else
        self.subtitle:SetText("/// " .. (data.name or "ИМЯ ГРАЖДАНИНА") .. " №" .. (data.cid or "0000") .. " ///")
        self.subtitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    end
    
    local nameDisplay = data.deleted and "ОШИБКА" or (data.name or "НЕИЗВЕСТНО")
    local info = string.format(
        "- %s\n- №%s\n- %s\n- ЦЕЛЬ: %s\n- ОФИЦЕР: %s\n- ДАТА: %s",
        nameDisplay,
        data.cid or "0000",
        data.origin or "НЕ УКАЗАНО",
        data.purpose or "НЕ УКАЗАНА",
        data.officer or "НЕИЗВЕСТНО",
        data.issue_date or "НЕИЗВЕСТНО"
    )
    self.infoText:SetText(info)
    
    self.loyaltyLabel:SetText(data.loyalty or "0")
    self.violationsLabel:SetText(data.violations or "0")
    
    -- Статус теперь берётся из данных карты, а не вычисляется автоматически
    local status = data.deleted and "УДАЛЕН" or (data.status or "НЕИЗВЕСТНО")
    if data.wanted and not data.deleted then
        status = "В РОЗЫСКЕ: " .. status
    end
    self.statusLabel:SetText(status)
    
    -- Цвет статуса можно определить по логике, но теперь он не привязан к очкам
    local color = VIZOR_COLORS.TEXT
    if data.deleted then
        color = VIZOR_COLORS.ERROR
    elseif data.wanted then
        color = VIZOR_COLORS.ERROR
    else
        color = VIZOR_COLORS.HIGHLIGHT
    end
    self.statusLabel:SetTextColor(color)
    
    self.combatDesc:SetText(data.combat_experience or "НЕТ")
    self.appearanceDesc:SetText(data.appearance or "НЕ УКАЗАНО")
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorCitizenView", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ЛИЧНОЕ ДЕЛО ГРАЖДАНИНА Vizor 8 Style
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)

    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()

    self.sessionId = math.random(33700, 33800)
    self.citizenData = {}
    self.currentTab = "ЗАМЕТКИ"

    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(30, 80, 30, 70)
    self.mainPanel.Paint = function() end

    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("ЛИЧНОЕ ДЕЛО ГРАЖДАНИНА")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT)
    self.title:SetContentAlignment(5)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 5)

    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("/// ЗАГРУЗКА... ///")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    self.subtitle:SetContentAlignment(5)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 25)

    -- Панель статуса с возможностью изменения
    self.statusPanel = self.mainPanel:Add("DPanel")
    self.statusPanel:Dock(TOP)
    self.statusPanel:SetTall(40)
    self.statusPanel:DockMargin(0, 0, 0, 10)
    self.statusPanel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 20)
        surface.DrawRect(0, 0, w, h)
    end

    self.statusLabel = self.statusPanel:Add("DLabel")
    self.statusLabel:Dock(LEFT)
    self.statusLabel:SetWide(200)
    self.statusLabel:SetText("СТАТУС:")
    self.statusLabel:SetFont("interval_ui.Small")
    self.statusLabel:SetTextColor(VIZOR_COLORS.TEXT)
    self.statusLabel:DockMargin(10, 10, 0, 0)

    self.statusValue = self.statusPanel:Add("DLabel")
    self.statusValue:Dock(LEFT)
    self.statusValue:SetWide(300)
    self.statusValue:SetText("")
    self.statusValue:SetFont("interval_ui.Medium")
    self.statusValue:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    self.statusValue:DockMargin(10, 10, 0, 0)

    self.btnChangeStatus = self.statusPanel:Add("DButton")
    self.btnChangeStatus:Dock(RIGHT)
    self.btnChangeStatus:SetWide(120)
    self.btnChangeStatus:SetText("[ИЗМЕНИТЬ]")
    self.btnChangeStatus:SetFont("interval_ui.Small")
    self.btnChangeStatus:DockMargin(0, 5, 10, 5)
    self.btnChangeStatus.DoClick = function()
        self:OpenStatusMenu()
    end

    self.tabPanel = self:CreateTabs()
    self.scrollPanel = self.mainPanel:Add("DScrollPanel")
    self.scrollPanel:Dock(FILL)
    self.scrollPanel:DockMargin(0, 0, 0, 15)
    self.actionPanel = self:CreateActionButtons()
end

function PANEL:OpenStatusMenu()
    local menu = DermaMenu()
    local statuses = {
        "Отброс Общества",
        "Переведенный Гражданин",
        "Гражданин Сектора",
        "Добропорядочный гражданин",
        "Уважаемый Гражданин",
        "Почитаемый Гражданин",
        "Высокопоставленный Гражданин",
        "Истинный Гражданин"
    }
    for _, status in ipairs(statuses) do
        menu:AddOption(status, function()
            netstream.Start("SetCitizenStatus", {
                citizen = self.citizenData,
                status = status
            })
            self.citizenData.status = status
            self.statusValue:SetText(status)
        end)
    end
    menu:Open()
end

function PANEL:CreateTabs()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(50)
    panel:DockMargin(0, 0, 0, 20)
    panel.Paint = function() end

    local tabs = {"ЗАМЕТКИ", "ЛОЯЛЬНОСТЬ", "МЕДЗАПИСЬ", "МЕДОТЕТЫ", "НАРУШЕНИЯ", "НАГРАДЫ"}

    for i, tabName in ipairs(tabs) do
        local btn = panel:Add("DButton")
        btn:Dock(LEFT)
        btn:SetWide(130)
        btn:SetText("")
        btn.tabName = tabName

        btn.Paint = function(b, w, h)
            if self.currentTab == b.tabName then
                surface.SetDrawColor(VIZOR_COLORS.TAB_ACTIVE)
                surface.DrawRect(0, h-4, w, 4)
                surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 20)
                surface.DrawRect(0, 0, w, h)
            end

            surface.SetDrawColor(VIZOR_COLORS.BORDER)
            surface.DrawOutlinedRect(0, 0, w, h, 1)

            if b:IsHovered() and self.currentTab ~= b.tabName then
                surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 15)
                surface.DrawRect(0, 0, w, h)
            end

            draw.SimpleText(b.tabName, "VizorTabs", w/2, h/2,
                self.currentTab == b.tabName and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.TEXT,
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        btn.DoClick = function()
            self.currentTab = tabName
            self:RefreshTab()
        end

        if i > 1 then
            btn:DockMargin(5, 0, 0, 0)
        end
    end

    return panel
end

function PANEL:CreateActionButtons()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(BOTTOM)
    panel:SetTall(50)
    panel:DockPadding(0, 0, 0, 0)
    panel.Paint = function() end

    local actions = {
        {text = "< ЗАПИСАТЬ ДЕЙСТВИЕ >", action = function()
            if self.citizenData then
                local addRecord = vgui.Create("ixVizorAddRecord")
                addRecord:SetCitizen(self.citizenData)
                addRecord:SetParent(self)
            end
        end, color = VIZOR_COLORS.TEXT, width = 180},
        {text = "< ДОБАВИТЬ ЗАМЕТКУ >", action = function()
            if self.citizenData then
                local addNote = vgui.Create("ixVizorAddNote")
                addNote:SetCitizen(self.citizenData)
                addNote:SetParent(self)
            end
        end, color = VIZOR_COLORS.TEXT, width = 180},
        {text = "< ДОБАВИТЬ МЕДЗАПИСЬ >", action = function()
            if self.citizenData then
                local addRecord = vgui.Create("ixVizorAddRecord")
                addRecord:SetCitizen(self.citizenData)
                addRecord:SetPresetType("МЕДЗАПИСЬ")
                addRecord:SetParent(self)
            end
        end, color = VIZOR_COLORS.TEXT, width = 200},
        {text = "< ДОБАВИТЬ МЕДОТЕТ >", action = function()
            if self.citizenData then
                local addRecord = vgui.Create("ixVizorAddRecord")
                addRecord:SetCitizen(self.citizenData)
                addRecord:SetPresetType("МЕДОТЕТ")
                addRecord:SetParent(self)
            end
        end, color = VIZOR_COLORS.TEXT, width = 190},
        {text = "< НАЗАД >", action = function()
            self:Remove()
            vgui.Create("ixVizorDatabase")
        end, color = VIZOR_COLORS.TEXT, width = 120},
        {text = function() 
            if self.citizenData and self.citizenData.wanted then
                return "< СНЯТЬ РОЗЫСК >"
            else
                return "< ВКЛЮЧИТЬ РОЗЫСК >"
            end
        end, action = function()
            if self.citizenData then
                if self.citizenData.deleted then
                    Derma_Message("Нельзя изменить статус удалённой карты", "ОШИБКА", "OK")
                    return
                end
                local newWanted = not self.citizenData.wanted
                netstream.Start("SetCitizenWanted", {
                    citizen = self.citizenData,
                    wanted = newWanted
                })
               
                self.citizenData.wanted = newWanted
                Derma_Message("Статус розыска изменён", "УСПЕХ", "OK")
               
                -- Обновляем отображение статуса
                local status = self.citizenData.status or "НЕИЗВЕСТНО"
                if newWanted then
                    self.statusValue:SetText("В РОЗЫСКЕ: " .. status)
                    self.statusValue:SetTextColor(VIZOR_COLORS.ERROR)
                else
                    self.statusValue:SetText(status)
                    self.statusValue:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
                end
               
                self.actionPanel:Remove()
                self.actionPanel = self:CreateActionButtons()
            end
        end, color = function()
            if self.citizenData and self.citizenData.wanted then
                return VIZOR_COLORS.SUCCESS
            else
                return VIZOR_COLORS.WARNING
            end
        end, width = 180}
    }

    local xPos = 0
    for i, action in ipairs(actions) do
        local btn = panel:Add("DButton")
        btn:SetWide(action.width or 150)
        btn:SetPos(xPos, 0)
        btn:SetText("")
        btn.DoClick = action.action

        btn.Paint = function(b, w, h)
            if b:IsHovered() then
                surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
                surface.DrawRect(0, 0, w, h)
            end

            surface.SetDrawColor(VIZOR_COLORS.BORDER)
            surface.DrawOutlinedRect(0, 0, w, h, 1)

            local text = type(action.text) == "function" and action.text() or action.text
            local color = type(action.color) == "function" and action.color() or action.color
            
            local displayText = b:IsHovered() and ">> " .. string.sub(text, 2, -2) .. " <<" or text
            draw.SimpleText(displayText, "interval_ui.Small", w/2, h/2,
                b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color,
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        xPos = xPos + action.width + 5
    end

    return panel
end

function PANEL:RefreshTab()
    self.scrollPanel:Clear()

    if self.citizenData.deleted then
        local lbl = self.scrollPanel:Add("DLabel")
        lbl:Dock(TOP)
        lbl:SetTall(100)
        lbl:SetText("ЗАПИСЬ УДАЛЕНА")
        lbl:SetFont("interval_ui.Medium")
        lbl:SetTextColor(VIZOR_COLORS.ERROR)
        lbl:SetContentAlignment(5)
        return
    end

    if self.currentTab == "ЗАМЕТКИ" then
        for i, note in ipairs(self.citizenData.notes or {}) do
            self:AddNoteEntry(note, i)
        end
    elseif self.currentTab == "ЛОЯЛЬНОСТЬ" then
        for i, record in ipairs(self.citizenData.records or {}) do
            if record.type == "ЛОЯЛЬНОСТЬ" then
                self:AddRecordEntry(record, i)
            end
        end
    elseif self.currentTab == "МЕДЗАПИСЬ" then
        for i, record in ipairs(self.citizenData.records or {}) do
            if record.type == "МЕДЗАПИСЬ" or record.type == "МЕДЗАТИЛЬ" then
                self:AddRecordEntry(record, i)
            end
        end
    elseif self.currentTab == "МЕДОТЕТЫ" then
        for i, record in ipairs(self.citizenData.records or {}) do
            if record.type == "МЕДОТЕТ" then
                self:AddRecordEntry(record, i)
            end
        end
    elseif self.currentTab == "НАРУШЕНИЯ" then
        for i, record in ipairs(self.citizenData.records or {}) do
            if record.type == "НАРУШЕНИЕ" then
                self:AddRecordEntry(record, i)
            end
        end
    elseif self.currentTab == "НАГРАДЫ" then
        for i, record in ipairs(self.citizenData.records or {}) do
            if record.type == "НАГРАДА" then
                self:AddRecordEntry(record, i)
            end
        end
    end
end

function PANEL:AddNoteEntry(note, index)
    local panel = self.scrollPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(90)
    panel:DockMargin(0, 0, 0, 10)

    panel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 15)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end

    local titleLbl = panel:Add("DLabel")
    titleLbl:Dock(TOP)
    titleLbl:SetTall(25)
    titleLbl:SetText((note.title or "Без названия") .. " | " .. (note.date or "Н/Д") .. " | " .. (note.officer or "Н/Д"))
    titleLbl:SetFont("interval_ui.Small")
    titleLbl:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    titleLbl:DockMargin(15, 10, 10, 0)

    local contentLbl = panel:Add("DLabel")
    contentLbl:Dock(FILL)
    contentLbl:SetText(string.sub(note.content or "", 1, 80) .. "...")
    contentLbl:SetFont("interval_ui.Small")
    contentLbl:SetTextColor(VIZOR_COLORS.TEXT)
    contentLbl:DockMargin(15, 5, 10, 5)

    local btnView = panel:Add("DButton")
    btnView:Dock(RIGHT)
    btnView:SetWide(120)
    btnView:SetText("[ПРОСМОТРЕТЬ]")
    btnView:SetFont("interval_ui.Small")
    btnView:DockMargin(0, 25, 15, 25)

    btnView.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        draw.SimpleText(b:GetText(), "interval_ui.Small", w/2, h/2,
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.TEXT_DIM,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    btnView.DoClick = function()
        local viewNote = vgui.Create("ixVizorViewNote")
        viewNote:SetCitizen(self.citizenData)
        viewNote:SetNote(note.title, note.content, note.date, note.officer, index)
        viewNote:SetParent(self)
    end
end

function PANEL:AddRecordEntry(record, index)
    local panel = self.scrollPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(80)
    panel:DockMargin(0, 0, 0, 10)

    panel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 15)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end

    local typeColor = record.type == "ЛОЯЛЬНОСТЬ" and VIZOR_COLORS.SUCCESS or
                      record.type == "НАГРАДА" and VIZOR_COLORS.HIGHLIGHT or
                      record.type == "НАРУШЕНИЕ" and VIZOR_COLORS.ERROR or
                      (record.type == "МЕДЗАПИСЬ" or record.type == "МЕДЗАТИЛЬ" or record.type == "МЕДОТЕТ") and Color(100, 200, 255) or
                      VIZOR_COLORS.TEXT_DIM

    local typePanel = panel:Add("DPanel")
    typePanel:Dock(LEFT)
    typePanel:SetWide(100)
    typePanel.Paint = function(_, w, h)
        surface.SetDrawColor(typeColor.r, typeColor.g, typeColor.b, 30)
        surface.DrawRect(0, 0, w, h)
    end

    local typeLbl = typePanel:Add("DLabel")
    typeLbl:Dock(FILL)
    typeLbl:SetText(record.type or "ЗАПИСЬ")
    typeLbl:SetFont("interval_ui.Small")
    typeLbl:SetTextColor(typeColor)
    typeLbl:SetContentAlignment(5)

    local infoPanel = panel:Add("DPanel")
    infoPanel:Dock(FILL)
    infoPanel.Paint = function() end

    local valueStr = ""
    if (record.type == "ЛОЯЛЬНОСТЬ" or record.type == "НАГРАДА") and record.loyalty and record.loyalty > 0 then
        valueStr = "ЛОЯЛЬНОСТЬ: +" .. record.loyalty .. " "
    end
    if record.type == "НАРУШЕНИЕ" and record.violation and record.violation > 0 then
        valueStr = valueStr .. "НАРУШЕНИЯ: +" .. record.violation .. " "
    end

    local valueLbl = infoPanel:Add("DLabel")
    valueLbl:Dock(TOP)
    valueLbl:SetTall(25)
    valueLbl:SetText(valueStr)
    valueLbl:SetFont("interval_ui.Small")
    valueLbl:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    valueLbl:DockMargin(10, 10, 0, 0)

    local reasonLbl = infoPanel:Add("DLabel")
    reasonLbl:Dock(TOP)
    reasonLbl:SetTall(25)
    reasonLbl:SetText(record.reason or "")
    reasonLbl:SetFont("interval_ui.Small")
    reasonLbl:SetTextColor(VIZOR_COLORS.TEXT)
    reasonLbl:DockMargin(10, 0, 0, 0)

    local metaLbl = infoPanel:Add("DLabel")
    metaLbl:Dock(TOP)
    metaLbl:SetTall(20)
    metaLbl:SetText((record.date or "Н/Д") .. " | " .. (record.officer or "Н/Д"))
    metaLbl:SetFont("interval_ui.Small")
    metaLbl:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    metaLbl:DockMargin(10, 0, 0, 0)

    local btnDelete = panel:Add("DButton")
    btnDelete:Dock(RIGHT)
    btnDelete:SetWide(80)
    btnDelete:SetText("[X]")
    btnDelete:SetFont("interval_ui.Small")
    btnDelete:SetTextColor(VIZOR_COLORS.ERROR)
    btnDelete:DockMargin(0, 20, 15, 20)

    btnDelete.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.ERROR.r, VIZOR_COLORS.ERROR.g, VIZOR_COLORS.ERROR.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        draw.SimpleText(b:GetText(), "interval_ui.Small", w/2, h/2,
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.ERROR,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    btnDelete.DoClick = function()
        Derma_Query("УДАЛИТЬ ЭТУ ЗАПИСЬ?", "ПОДТВЕРЖДЕНИЕ",
            "ДА", function()
                netstream.Start("DeleteCitizenRecord", {
                    citizen = self.citizenData,
                    recordIndex = index
                })
                table.remove(self.citizenData.records, index)
                self:RefreshTab()
            end,
            "НЕТ", function() end)
    end
end

function PANEL:SetCitizen(data)
    self.citizenData = data
    if data.deleted then
        self.subtitle:SetText("/// ОШИБКА: ЗАПИСЬ УДАЛЕНА ///")
        self.subtitle:SetTextColor(VIZOR_COLORS.ERROR)
        self.statusPanel:SetVisible(false)
    else
        self.subtitle:SetText("/// " .. (data.name or "ИМЯ ГРАЖДАНИНА") .. " №" .. (data.cid or "0000") .. " ///")
        self.subtitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
        
        local status = data.status or "НЕИЗВЕСТНО"
        if data.wanted then
            status = "В РОЗЫСКЕ: " .. status
            self.statusValue:SetTextColor(VIZOR_COLORS.ERROR)
        else
            self.statusValue:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
        end
        self.statusValue:SetText(status)
        self.statusPanel:SetVisible(true)
    end
    self:RefreshTab()
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorPersonalFile", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    РЕДАКТИРОВАНИЕ ГРАЖДАНИНА 
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()
    
    self.sessionId = math.random(33700, 33800)
    self.citizenData = {}
    
    self.mainPanel = self:Add("DScrollPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(35, 80, 35, 35)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("# РЕДАКТИРОВАНИЕ ДАННЫХ ГРАЖДАНИНА")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT)
    self.title:SetContentAlignment(5)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 10)
    
    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("/ ИЗМЕНИТЕ НЕОБХОДИМЫЕ ПОЛЯ:")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.subtitle:SetContentAlignment(5)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 30)
    
    local fieldHeight = 40
    
    self.txtName = self:CreateInputField("Ф.И.О.:", fieldHeight)
    self.txtOrigin = self:CreateInputField("ОТКУДА:", fieldHeight)
    self.txtPurpose = self:CreateInputField("ЦЕЛЬ:", fieldHeight)

    local statusList = {
        "Отброс Общества",
        "Переведенный Гражданин",
        "Гражданин Сектора",
        "Добропорядочный гражданин",
        "Уважаемый Гражданин",
        "Почитаемый Гражданин",
        "Высокопоставленный Гражданин",
        "Истинный Гражданин"
    }

    self.lblStatus = self.mainPanel:Add("DLabel")
    self.lblStatus:Dock(TOP)
    self.lblStatus:SetText("СТАТУС ГРАЖДАНИНА:")
    self.lblStatus:SetFont("interval_ui.Small")
    self.lblStatus:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblStatus:SetContentAlignment(4)
    self.lblStatus:DockMargin(20, 0, 0, 5)

    self.cmbStatus = self.mainPanel:Add("DComboBox")
    self.cmbStatus:Dock(TOP)
    self.cmbStatus:SetTall(fieldHeight)
    for _, s in ipairs(statusList) do
        self.cmbStatus:AddChoice(s)
    end
    self.cmbStatus:DockMargin(20, 0, 20, 20)

    self.cmbStatus.Paint = function(cmb, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 40)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    self.lblCombat = self.mainPanel:Add("DLabel")
    self.lblCombat:Dock(TOP)
    self.lblCombat:SetText("БОЕВОЙ ОПЫТ:")
    self.lblCombat:SetFont("interval_ui.Small")
    self.lblCombat:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblCombat:SetContentAlignment(4)
    self.lblCombat:DockMargin(20, 0, 0, 5)
    
    self.cmbCombat = self.mainPanel:Add("DComboBox")
    self.cmbCombat:Dock(TOP)
    self.cmbCombat:SetTall(fieldHeight)
    self.cmbCombat:AddChoice("НЕТ")
    self.cmbCombat:AddChoice("БАЗОВАЯ ПОДГОТОВКА")
    self.cmbCombat:AddChoice("ОПЫТ ГРАЖДАНСКОЙ ВОЙНЫ")
    self.cmbCombat:AddChoice("ОПЫТ СОПРОТИВЛЕНИЯ")
    self.cmbCombat:AddChoice("ВОЕННЫЙ ОПЫТ")
    self.cmbCombat:DockMargin(20, 0, 20, 20)
    
    self.cmbCombat.Paint = function(cmb, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 40)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    self.lblAppearance = self.mainPanel:Add("DLabel")
    self.lblAppearance:Dock(TOP)
    self.lblAppearance:SetText("ОПИСАНИЕ ВНЕШНОСТИ:")
    self.lblAppearance:SetFont("interval_ui.Small")
    self.lblAppearance:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblAppearance:SetContentAlignment(4)
    self.lblAppearance:DockMargin(20, 0, 0, 5)
    
    self.txtAppearance = self.mainPanel:Add("DTextEntry")
    self.txtAppearance:Dock(TOP)
    self.txtAppearance:SetTall(100)
    self.txtAppearance:SetMultiline(true)
    self.txtAppearance:DockMargin(20, 0, 20, 35)
    
    self.txtAppearance.Paint = self:GetInputPaint()
    
    self.buttonPanel = self.mainPanel:Add("DPanel")
    self.buttonPanel:Dock(TOP)
    self.buttonPanel:SetTall(50)
    self.buttonPanel:DockPadding(30, 10, 30, 0)
    self.buttonPanel.Paint = function() end
    
    self.btnCancel = self:CreateActionButton("> ОТМЕНИТЬ", function()
        self:Remove()
    end, Color(255, 100, 100))
    
    self.btnConfirm = self:CreateActionButton("> СОХРАНИТЬ", function()
        self:SubmitEdit()
    end, VIZOR_COLORS.HIGHLIGHT)
end

function PANEL:CreateInputField(label, height)
    local lbl = self.mainPanel:Add("DLabel")
    lbl:Dock(TOP)
    lbl:SetText(label)
    lbl:SetFont("interval_ui.Small")
    lbl:SetTextColor(VIZOR_COLORS.TEXT)
    lbl:SetContentAlignment(4)
    lbl:DockMargin(20, 0, 0, 5)
    
    local txt = self.mainPanel:Add("DTextEntry")
    txt:Dock(TOP)
    txt:SetTall(height)
    txt:DockMargin(20, 0, 20, 20)
    txt.Paint = self:GetInputPaint()
    
    return txt
end

function PANEL:GetInputPaint()
    return function(txt, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
end

function PANEL:CreateActionButton(text, onClick, color)
    local btn = self.buttonPanel:Add("DButton")
    btn:Dock(LEFT)
    btn:SetWide(160)
    btn:SetText("")
    btn.DoClick = onClick
    
    btn.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        local displayText = b:IsHovered() and ">> " .. string.sub(text, 3) .. " <<" or text
        draw.SimpleText(displayText, "interval_ui.Medium", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return btn
end

function PANEL:SetCitizen(data)
    self.citizenData = data
    self.subtitle:SetText("/// " .. (data.name or "ИМЯ ГРАЖДАНИНА") .. " №" .. (data.cid or "0000") .. " ///")
    
    self.txtName:SetText(data.name or "")
    self.txtOrigin:SetText(data.origin or "")
    self.txtPurpose:SetText(data.purpose or "")
    self.cmbStatus:SetText(data.status or "Переведенный Гражданин")
    self.cmbCombat:SetText(data.combat_experience or "НЕТ")
    self.txtAppearance:SetText(data.appearance or "")
end

function PANEL:SubmitEdit()
    local name = string.Trim(self.txtName:GetText() or "")
    local origin = string.Trim(self.txtOrigin:GetText() or "")
    local purpose = string.Trim(self.txtPurpose:GetText() or "")
    local status = self.cmbStatus:GetValue()
    local combat = self.cmbCombat:GetValue()
    local appearance = string.Trim(self.txtAppearance:GetText() or "")
    
    if string.len(name) < 3 then
        Derma_Message("ВВЕДИТЕ КОРРЕКТНОЕ ФИО (МИНИМУМ 3 СИМВОЛА)", "ОШИБКА", "OK")
        return
    end
    
    netstream.Start("EditCitizenData", {
        citizen = self.citizenData,
        name = name,
        origin = origin,
        purpose = purpose,
        status = status,
        combat = combat,
        appearance = appearance
    })
    
    self.citizenData.name = name
    self.citizenData.origin = origin
    self.citizenData.purpose = purpose
    self.citizenData.status = status
    self.citizenData.combat_experience = combat
    self.citizenData.appearance = appearance
    
    Derma_Message("Данные обновлены", "УСПЕХ", "OK")
    
    -- Открываем окно просмотра с обновлёнными данными
    vgui.Create("ixVizorCitizenView"):SetCitizen(self.citizenData)
    -- self:Remove() не нужен, новое окно закроет текущее автоматически
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorEditCitizen", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ДОБАВИТЬ ЗАПИСЬ (Vizor 10 Style)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()
    
    self.sessionId = math.random(33700, 33800)
    self.recordTypes = {
        ["ЛОЯЛЬНОСТЬ"] = {color = VIZOR_COLORS.SUCCESS, tab = "ЛОЯЛЬНОСТЬ"},
        ["НАРУШЕНИЕ"] = {color = VIZOR_COLORS.ERROR, tab = "НАРУШЕНИЯ"},
        ["МЕДЗАПИСЬ"] = {color = Color(100, 200, 255), tab = "МЕДЗАПИСЬ"},
        ["НАГРАДА"] = {color = VIZOR_COLORS.HIGHLIGHT, tab = "НАГРАДЫ"},
        ["МЕДОТЕТ"] = {color = Color(100, 200, 255), tab = "МЕДОТЕТЫ"}
    }
    
    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(30, 80, 30, 40)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("ДОБАВИТЬ ЗАПИСЬ")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT)
    self.title:SetContentAlignment(5)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 5)
    
    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("/// ЗАГРУЗКА... ///")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    self.subtitle:SetContentAlignment(5)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 25)
    
    self.lblType = self.mainPanel:Add("DLabel")
    self.lblType:Dock(TOP)
    self.lblType:SetText("ТИП ЗАПИСИ:")
    self.lblType:SetFont("interval_ui.Small")
    self.lblType:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblType:DockMargin(0, 0, 0, 5)
    
    self.cmbType = self.mainPanel:Add("DComboBox")
    self.cmbType:Dock(TOP)
    self.cmbType:SetTall(40)
    self.cmbType:SetValue("ВЫБЕРИТЕ ТИП")
    for k, v in pairs(self.recordTypes) do
        self.cmbType:AddChoice(k)
    end
    self.cmbType:DockMargin(0, 0, 0, 20)
    
    self.cmbType.Paint = function(cmb, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    self.cmbType.OnSelect = function(_, index, value)
        self:UpdatePointsVisibility(value)
    end
    
    self.pointsPanel = self:CreatePointsPanel()
    
    self.lblReason = self.mainPanel:Add("DLabel")
    self.lblReason:Dock(TOP)
    self.lblReason:SetText("ОБОСНОВАНИЕ:")
    self.lblReason:SetFont("interval_ui.Small")
    self.lblReason:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblReason:DockMargin(0, 0, 0, 5)
    
    self.txtReason = self.mainPanel:Add("DTextEntry")
    self.txtReason:Dock(TOP)
    self.txtReason:SetTall(100)
    self.txtReason:SetMultiline(true)
    self.txtReason:SetPlaceholderText("ВВЕДИТЕ ПРИЧИНУ ЗАПИСИ...")
    self.txtReason:DockMargin(0, 0, 0, 25)
    
    self.txtReason.Paint = function(txt, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
    
    self.buttonPanel = self.mainPanel:Add("DPanel")
    self.buttonPanel:Dock(BOTTOM)
    self.buttonPanel:SetTall(50)
    self.buttonPanel:DockPadding(20, 0, 20, 0)
    self.buttonPanel.Paint = function() end
    
    self.btnConfirm = self:CreateButton("> ПОДТВЕРДИТЬ", function()
        self:SubmitRecord()
    end, VIZOR_COLORS.HIGHLIGHT, 160)
    
    self.btnCancel = self:CreateButton("> ОТМЕНИТЬ", function()
        self:Remove()
    end, VIZOR_COLORS.ERROR, 160)
end

function PANEL:SetPresetType(recordType)
    self.cmbType:SetText(recordType)
    self:UpdatePointsVisibility(recordType)
end

function PANEL:UpdatePointsVisibility(recordType)
    if recordType == "ЛОЯЛЬНОСТЬ" or recordType == "НАРУШЕНИЕ" then
        self.lblLoyalty:SetVisible(true)
        self.txtLoyalty:SetVisible(true)
        self.lblViolation:SetVisible(true)
        self.txtViolation:SetVisible(true)
    elseif recordType == "НАГРАДА" then
        self.lblLoyalty:SetVisible(true)
        self.txtLoyalty:SetVisible(true)
        self.lblViolation:SetVisible(false)
        self.txtViolation:SetVisible(false)
    elseif recordType == "МЕДЗАПИСЬ" or recordType == "МЕДОТЕТ" then
        self.lblLoyalty:SetVisible(false)
        self.txtLoyalty:SetVisible(false)
        self.lblViolation:SetVisible(false)
        self.txtViolation:SetVisible(false)
    end
end

function PANEL:CreatePointsPanel()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(100)
    panel:DockMargin(0, 0, 0, 20)
    panel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 15)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    local loyaltyPanel = panel:Add("DPanel")
    loyaltyPanel:Dock(TOP)
    loyaltyPanel:SetTall(45)
    loyaltyPanel:DockMargin(15, 10, 15, 0)
    loyaltyPanel.Paint = function() end
    
    self.lblLoyalty = loyaltyPanel:Add("DLabel")
    self.lblLoyalty:Dock(LEFT)
    self.lblLoyalty:SetWide(200)
    self.lblLoyalty:SetText("ОЧКИ ЛОЯЛЬНОСТИ:")
    self.lblLoyalty:SetFont("interval_ui.Small")
    self.lblLoyalty:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblLoyalty:DockMargin(0, 10, 0, 0)
    
    self.txtLoyalty = loyaltyPanel:Add("DTextEntry")
    self.txtLoyalty:Dock(RIGHT)
    self.txtLoyalty:SetWide(100)
    self.txtLoyalty:SetTall(35)
    self.txtLoyalty:SetText("0")
    self.txtLoyalty:SetFont("interval_ui.Medium")
    self.txtLoyalty:SetNumeric(true)
    
    self.txtLoyalty.Paint = function(txt, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
    
    local violationPanel = panel:Add("DPanel")
    violationPanel:Dock(TOP)
    violationPanel:SetTall(45)
    violationPanel:DockMargin(15, 10, 15, 10)
    violationPanel.Paint = function() end
    
    self.lblViolation = violationPanel:Add("DLabel")
    self.lblViolation:Dock(LEFT)
    self.lblViolation:SetWide(200)
    self.lblViolation:SetText("ОЧКИ НАРУШЕНИЯ:")
    self.lblViolation:SetFont("interval_ui.Small")
    self.lblViolation:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblViolation:DockMargin(0, 10, 0, 0)
    
    self.txtViolation = violationPanel:Add("DTextEntry")
    self.txtViolation:Dock(RIGHT)
    self.txtViolation:SetWide(100)
    self.txtViolation:SetTall(35)
    self.txtViolation:SetText("0")
    self.txtViolation:SetFont("interval_ui.Medium")
    self.txtViolation:SetNumeric(true)
    
    self.txtViolation.Paint = function(txt, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
    
    return panel
end

function PANEL:CreateButton(text, onClick, color, width)
    local btn = self.buttonPanel:Add("DButton")
    btn:SetWide(width or 160)
    btn:SetText("")
    btn.DoClick = onClick
    
    if text:find("ОТМЕНИТЬ") then
        btn:Dock(RIGHT)
    else
        btn:Dock(LEFT)
    end
    
    btn.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        local displayText = b:IsHovered() and ">> " .. string.sub(text, 3) .. " <<" or text
        draw.SimpleText(displayText, "interval_ui.Medium", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return btn
end

function PANEL:SetCitizen(data)
    self.citizenData = data
    self.subtitle:SetText("/// " .. (data.name or "ИМЯ ГРАЖДАНИНА") .. " №" .. (data.cid or "0000") .. " ///")
end

function PANEL:SubmitRecord()
    local recordType = self.cmbType:GetValue()
    local loyalty = tonumber(self.txtLoyalty:GetText()) or 0
    local violation = tonumber(self.txtViolation:GetText()) or 0
    local reason = self.txtReason:GetText()
    
    if recordType == "ВЫБЕРИТЕ ТИП" then
        Derma_Message("ВЫБЕРИТЕ ТИП ЗАПИСИ", "ОШИБКА", "OK")
        return
    end
    
    if string.len(reason) < 5 then
        Derma_Message("ВВЕДИТЕ ОБОСНОВАНИЕ (МИНИМУМ 5 СИМВОЛОВ)", "ОШИБКА", "OK")
        return
    end
    
    local newRecord = {
        type = recordType,
        loyalty = loyalty,
        violation = violation,
        reason = reason,
        date = os.date("%d.%m.%Y %H:%M"),
        officer = LocalPlayer():Name()
    }
    
    netstream.Start("AddCitizenRecord", {
        citizen = self.citizenData,
        record = newRecord
    })
    
    
    table.insert(self.citizenData.records, newRecord)
    
    Derma_Message("ЗАПИСЬ ДОБАВЛЕНА\nТИП: " .. recordType .. 
        (loyalty > 0 and "\nЛОЯЛЬНОСТЬ: +" .. loyalty or "") ..
        (violation > 0 and "\nНАРУШЕНИЯ: +" .. violation or ""), 
        "УСПЕХ", "OK")
    
    if IsValid(self:GetParent()) and self:GetParent().RefreshTab then
        self:GetParent():RefreshTab()
    end
    
    self:Remove()
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorAddRecord", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ДОБАВИТЬ ЗАМЕТКУ (Vizor 9 Style)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()
    
    self.sessionId = math.random(33700, 33800)
    
    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(30, 80, 30, 40)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("ДОБАВИТЬ ЗАМЕТКУ")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT)
    self.title:SetContentAlignment(5)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 5)
    
    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("/// ЗАГРУЗКА... ///")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    self.subtitle:SetContentAlignment(5)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 25)
    
    self.lblTitle = self.mainPanel:Add("DLabel")
    self.lblTitle:Dock(TOP)
    self.lblTitle:SetText("ЗАГОЛОВОК:")
    self.lblTitle:SetFont("interval_ui.Small")
    self.lblTitle:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblTitle:DockMargin(0, 0, 0, 5)
    
    self.txtTitle = self.mainPanel:Add("DTextEntry")
    self.txtTitle:Dock(TOP)
    self.txtTitle:SetTall(40)
    self.txtTitle:SetPlaceholderText("ВВЕДИТЕ ЗАГОЛОВОК ЗАМЕТКИ")
    self.txtTitle:DockMargin(0, 0, 0, 20)
    
    self.txtTitle.Paint = function(txt, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
    
    self.lblContent = self.mainPanel:Add("DLabel")
    self.lblContent:Dock(TOP)
    self.lblContent:SetText("СОДЕРЖАНИЕ:")
    self.lblContent:SetFont("interval_ui.Small")
    self.lblContent:SetTextColor(VIZOR_COLORS.TEXT)
    self.lblContent:DockMargin(0, 0, 0, 5)
    
    self.txtContent = self.mainPanel:Add("DTextEntry")
    self.txtContent:Dock(TOP)
    self.txtContent:SetTall(150)
    self.txtContent:SetMultiline(true)
    self.txtContent:SetPlaceholderText("ВВЕДИТЕ СОДЕРЖАНИЕ ЗАМЕТКИ")
    self.txtContent:DockMargin(0, 0, 0, 25)
    
    self.txtContent.Paint = function(txt, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
    
    self.buttonPanel = self.mainPanel:Add("DPanel")
    self.buttonPanel:Dock(BOTTOM)
    self.buttonPanel:SetTall(50)
    self.buttonPanel:DockPadding(20, 0, 20, 0)
    self.buttonPanel.Paint = function() end
    
    self.btnConfirm = self:CreateButton("> ПОДТВЕРДИТЬ", function()
        self:SubmitNote()
    end, VIZOR_COLORS.HIGHLIGHT, 160)
    
    self.btnCancel = self:CreateButton("> ОТМЕНИТЬ", function()
        self:Remove()
    end, VIZOR_COLORS.ERROR, 160)
end

function PANEL:CreateButton(text, onClick, color, width)
    local btn = self.buttonPanel:Add("DButton")
    btn:SetWide(width or 160)
    btn:SetText("")
    btn.DoClick = onClick
    
    if text:find("ОТМЕНИТЬ") then
        btn:Dock(RIGHT)
    else
        btn:Dock(LEFT)
    end
    
    btn.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        local displayText = b:IsHovered() and ">> " .. string.sub(text, 3) .. " <<" or text
        draw.SimpleText(displayText, "interval_ui.Medium", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return btn
end

function PANEL:SetCitizen(data)
    self.citizenData = data
    self.subtitle:SetText("/// " .. (data.name or "ИМЯ ГРАЖДАНИНА") .. " №" .. (data.cid or "0000") .. " ///")
end

function PANEL:SubmitNote()
    local title = self.txtTitle:GetText()
    local content = self.txtContent:GetText()
    
    if string.len(title) < 3 then
        Derma_Message("ВВЕДИТЕ ЗАГОЛОВОК (МИНИМУМ 3 СИМВОЛА)", "ОШИБКА", "OK")
        return
    end
    
    if string.len(content) < 5 then
        Derma_Message("ВВЕДИТЕ СОДЕРЖАНИЕ (МИНИМУМ 5 СИМВОЛОВ)", "ОШИБКА", "OK")
        return
    end
    
    local newNote = {
        title = title,
        content = content,
        date = os.date("%d.%m.%Y %H:%M"),
        officer = LocalPlayer():Name()
    }
    
    netstream.Start("AddCitizenNote", {
        citizen = self.citizenData,
        note = newNote
    })
    
    table.insert(self.citizenData.notes, newNote)
    
    Derma_Message("ЗАМЕТКА ДОБАВЛЕНА", "УСПЕХ", "OK")
    
    if IsValid(self:GetParent()) and self:GetParent().RefreshTab then
        self:GetParent():RefreshTab()
    end
    
    self:Remove()
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorAddNote", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ПРОСМОТРЕТЬ ЗАМЕТКУ (Vizor 11-12 Style)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()
    
    self.sessionId = math.random(33700, 33800)
    self.noteIndex = nil
    
    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(30, 80, 30, 40)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("ПРОСМОТРЕТЬ ЗАМЕТКУ")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT)
    self.title:SetContentAlignment(5)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 5)
    
    self.subtitle = self.mainPanel:Add("DLabel")
    self.subtitle:Dock(TOP)
    self.subtitle:SetText("/// ЗАГРУЗКА... ///")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    self.subtitle:SetContentAlignment(5)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 20)
    
    self.metaPanel = self.mainPanel:Add("DPanel")
    self.metaPanel:Dock(TOP)
    self.metaPanel:SetTall(25)
    self.metaPanel:DockMargin(0, 0, 0, 10)
    self.metaPanel.Paint = function() end
    
    self.dateLbl = self.metaPanel:Add("DLabel")
    self.dateLbl:Dock(LEFT)
    self.dateLbl:SetWide(150)
    self.dateLbl:SetText("")
    self.dateLbl:SetFont("interval_ui.Small")
    self.dateLbl:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    
    self.officerLbl = self.metaPanel:Add("DLabel")
    self.officerLbl:Dock(LEFT)
    self.officerLbl:SetWide(200)
    self.officerLbl:SetText("")
    self.officerLbl:SetFont("interval_ui.Small")
    self.officerLbl:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    
    self.noteTitle = self.mainPanel:Add("DLabel")
    self.noteTitle:Dock(TOP)
    self.noteTitle:SetText("")
    self.noteTitle:SetFont("interval_ui.Medium")
    self.noteTitle:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
    self.noteTitle:SetContentAlignment(4)
    self.noteTitle:SizeToContents()
    self.noteTitle:DockMargin(0, 0, 0, 15)
    
    self.noteContent = self.mainPanel:Add("DLabel")
    self.noteContent:Dock(FILL)
    self.noteContent:SetText("")
    self.noteContent:SetFont("interval_ui.Medium")
    self.noteContent:SetTextColor(VIZOR_COLORS.TEXT)
    self.noteContent:SetWrap(true)
    self.noteContent:DockMargin(0, 0, 0, 15)
    
    self.buttonPanel = self.mainPanel:Add("DPanel")
    self.buttonPanel:Dock(BOTTOM)
    self.buttonPanel:SetTall(50)
    self.buttonPanel:DockPadding(20, 0, 20, 0)
    self.buttonPanel.Paint = function() end
    
    self.btnDelete = self:CreateButton("> УДАЛИТЬ ЗАМЕТКУ", function()
        Derma_Query("УДАЛИТЬ ЭТУ ЗАМЕТКУ?", "ПОДТВЕРЖДЕНИЕ", 
            "ДА", function() 
                netstream.Start("DeleteCitizenNote", {
                    citizen = self.citizenData,
                    noteIndex = self.noteIndex
                })
            
                table.remove(self.citizenData.notes, self.noteIndex)
                Derma_Message("ЗАМЕТКА УДАЛЕНА", "УСПЕХ", "OK")
                if IsValid(self:GetParent()) and self:GetParent().RefreshTab then
                    self:GetParent():RefreshTab()
                end
                self:Remove()
            end,
            "НЕТ", function() end)
    end, VIZOR_COLORS.ERROR, 200)
    
    self.btnBack = self:CreateButton("> НАЗАД", function()
        self:Remove()
    end, VIZOR_COLORS.TEXT, 120)
end

function PANEL:CreateButton(text, onClick, color, width)
    local btn = self.buttonPanel:Add("DButton")
    btn:SetWide(width or 160)
    btn:SetText("")
    btn.DoClick = onClick
    
    if text:find("НАЗАД") then
        btn:Dock(RIGHT)
    else
        btn:Dock(LEFT)
    end
    
    btn.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        local displayText = b:IsHovered() and ">> " .. string.sub(text, 3) .. " <<" or text
        draw.SimpleText(displayText, "interval_ui.Medium", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return btn
end

function PANEL:SetCitizen(data)
    self.citizenData = data
    self.subtitle:SetText("/// " .. (data.name or "ИМЯ ГРАЖДАНИНА") .. " №" .. (data.cid or "0000") .. " ///")
end

function PANEL:SetNote(title, content, date, officer, index)
    self.noteTitle:SetText(title)
    self.noteContent:SetText(content)
    self.dateLbl:SetText("ДАТА: " .. (date or "Н/Д"))
    self.officerLbl:SetText("ОФИЦЕР: " .. (officer or "Н/Д"))
    self.noteIndex = index
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorViewNote", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    БАЗА ДАННЫХ ГРАЖДАН 
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterVizorWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()
    
    self.sessionId = math.random(33700, 33800)
    self.searchText = ""
    self.allCitizens = {}
    self.filteredCitizens = {}
    
    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(25, 80, 25, 25)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("База гражданских лиц - Город 77")
    self.title:SetFont("interval_ui.Title")
    self.title:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.title:SetContentAlignment(4)
    self.title:SetTextInset(70, 0)
    self.title:SizeToContents()
    self.title:DockMargin(0, 0, 0, 10)
    self.title.PaintOver = function(self, w, h)
        surface.SetDrawColor(VIZOR_COLORS.TEXT_DIM)
        surface.SetMaterial(Material("interval_ui/terminal/alliance.png"))
        surface.DrawTexturedRect(0, 0, 48, 48)
    end
    
    self.statsLabel = self.mainPanel:Add("DLabel")
    self.statsLabel:Dock(TOP)
    self.statsLabel:SetText("| Всего записей: Загрузка... |")
    self.statsLabel:SetFont("interval_ui.Medium")
    self.statsLabel:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.statsLabel:SetContentAlignment(4)
    self.statsLabel:SizeToContents()
    self.statsLabel:DockMargin(0, 0, 0, 20)
    
    self.searchPanel = self:CreateSearchPanel()
    self:CreateListView()
    
    self.btnRefresh = self:CreateButton("ОБНОВИТЬ БАЗУ ДАННЫХ", function()
        self:RefreshData()
    end, VIZOR_COLORS.TEXT, 250)
    
    self:RefreshData()
end

function PANEL:CreateSearchPanel()
    local panel = self.mainPanel:Add("DPanel")
    panel:Dock(TOP)
    panel:SetTall(50)
    panel:DockMargin(0, 0, 0, 20)
    
    panel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 25)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    local lblSearch = panel:Add("DLabel")
    lblSearch:Dock(LEFT)
    lblSearch:SetWide(80)
    lblSearch:SetText("ПОИСК:")
    lblSearch:SetFont("interval_ui.Medium")
    lblSearch:SetTextColor(VIZOR_COLORS.TEXT)
    lblSearch:SetContentAlignment(5)
    
    self.txtSearch = panel:Add("DTextEntry")
    self.txtSearch:Dock(FILL)
    self.txtSearch:SetPlaceholderText("ВВЕДИТЕ ФИО, CID, МЕСТО ПРИБЫТИЯ ИЛИ ЦЕЛЬ...")
    self.txtSearch:SetFont("interval_ui.Small")
    self.txtSearch:DockMargin(5, 5, 5, 5)
    
    self.txtSearch.Paint = function(txt, w, h)
        surface.SetDrawColor(0, 0, 0, 0)
        surface.DrawRect(0, 0, w, h)
        txt:DrawTextEntryText(VIZOR_COLORS.TEXT, VIZOR_COLORS.HIGHLIGHT, VIZOR_COLORS.TEXT)
    end
    
    self.txtSearch.OnChange = function()
        self.searchText = self.txtSearch:GetText()
        self:FilterCitizens()
    end
    
    local btnSearch = panel:Add("DButton")
    btnSearch:Dock(RIGHT)
    btnSearch:SetWide(100)
    btnSearch:SetText("НАЙТИ")
    btnSearch:SetFont("interval_ui.Small")
    btnSearch.DoClick = function() self:FilterCitizens() end
    
    btnSearch.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 40)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        draw.SimpleText(b:GetText(), "interval_ui.Small", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.TEXT, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return panel
end

function PANEL:CreateListView()
    self.scrollPanel = self.mainPanel:Add("DScrollPanel")
    self.scrollPanel:Dock(FILL)
    self.scrollPanel:DockMargin(0, 0, 0, 20)
    
    local scrollBar = self.scrollPanel:GetVBar()
    scrollBar:SetWide(12)
    scrollBar.btnGrip.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 180)
        surface.DrawRect(0, 0, w, h)
    end
end

function PANEL:CreateButton(text, onClick, color, width)
    local btn = self.mainPanel:Add("DButton")
    btn:Dock(BOTTOM)
    btn:SetTall(45)
    btn:SetWide(width or 200)
    btn:SetText("")
    btn.DoClick = onClick
    
    btn.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 30)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        
        draw.SimpleText(text, "interval_ui.Medium", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or color, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    return btn
end

function PANEL:RefreshData()
    netstream.Start("GetRegisteredCitizens")
    
    netstream.Hook("ReceiveCitizens", function(data)
        self.allCitizens = data
        self.filteredCitizens = data
        self:PopulateList(data)
        self.statsLabel:SetText("/ ВСЕГО ЗАПИСЕЙ: " .. #data)
    end)
end

function PANEL:PopulateList(citizens)
    self.scrollPanel:Clear()
    
    if #citizens == 0 then
        local lblNoData = self.scrollPanel:Add("DLabel")
        lblNoData:Dock(TOP)
        lblNoData:SetTall(100)
        lblNoData:SetText("НЕТ ДАННЫХ ДЛЯ ОТОБРАЖЕНИЯ")
        lblNoData:SetFont("interval_ui.Medium")
        lblNoData:SetTextColor(VIZOR_COLORS.TEXT_DIM)
        lblNoData:SetContentAlignment(5)
        return
    end
    
    local header = self.scrollPanel:Add("DPanel")
    header:Dock(TOP)
    header:SetTall(40)
    header:DockMargin(0, 0, 0, 5)
    
    header.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 40)
        surface.DrawRect(0, 0, w, h)
    end
    
    local headers = {"CID", "ФИО", "ОТКУДА", "ЦЕЛЬ", "ОФИЦЕР", "СТАТУС", ""}
    local widths = {110, 200, 165, 165, 130, 180, 100}
    local x = 10
    
    for i, text in ipairs(headers) do
        local lbl = header:Add("DLabel")
        lbl:SetPos(x, 0)
        lbl:SetSize(widths[i], 40)
        lbl:SetText(text)
        lbl:SetFont("interval_ui.Medium")
        lbl:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
        lbl:SetContentAlignment(5)
        x = x + widths[i]
    end
    
    for i, citizen in ipairs(citizens) do
        local row = self.scrollPanel:Add("DPanel")
        row:Dock(TOP)
        row:SetTall(55)
        row:DockMargin(0, 0, 0, 2)
        
        local bgColor
        if citizen.deleted then
            bgColor = Color(80, 0, 0, 180)
        elseif citizen.wanted then
            bgColor = Color(120, 0, 0, 180)
        elseif i % 2 == 0 then
            bgColor = Color(VIZOR_COLORS.BACKGROUND.r, VIZOR_COLORS.BACKGROUND.g, VIZOR_COLORS.BACKGROUND.b, 180)
        else
            bgColor = Color(VIZOR_COLORS.BACKGROUND.r, VIZOR_COLORS.BACKGROUND.g, VIZOR_COLORS.BACKGROUND.b, 120)
        end
        
        row.Paint = function(_, w, h)
            surface.SetDrawColor(bgColor)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(VIZOR_COLORS.BORDER)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
        end
        
        local nameDisplay
        local nameColor
        if citizen.deleted then
            nameDisplay = "ОШИБКА"
            nameColor = VIZOR_COLORS.ERROR
        else
            nameDisplay = citizen.name or "НЕИЗВЕСТНО"
            if citizen.wanted then
                nameDisplay = nameDisplay .. " [РОЗЫСК]"
                nameColor = VIZOR_COLORS.ERROR
            else
                nameColor = VIZOR_COLORS.HIGHLIGHT
            end
        end
        
        -- Статус теперь берётся из данных
        local displayStatus = citizen.deleted and "УДАЛЕН" or (citizen.status or "НЕИЗВЕСТНО")
        local statusColor = VIZOR_COLORS.TEXT
        if citizen.deleted then
            statusColor = VIZOR_COLORS.ERROR
        elseif citizen.wanted then
            displayStatus = "В РОЗЫСКЕ: " .. displayStatus
            statusColor = VIZOR_COLORS.ERROR
        else
            statusColor = VIZOR_COLORS.TEXT
        end
        
        local values = {
            citizen.cid or "N/A",
            nameDisplay,
            citizen.origin or "Н/Д",
            citizen.purpose or "Н/Д",
            citizen.officer or "Н/Д",
            displayStatus
        }
        
        x = 10
        for j, value in ipairs(values) do
            local lbl = row:Add("DLabel")
            lbl:SetPos(x, 0)
            lbl:SetSize(widths[j], 55)
            lbl:SetText(value)
            lbl:SetFont("interval_ui.Small")
            if j == 2 then
                lbl:SetTextColor(nameColor)
            elseif j == 6 then
                lbl:SetTextColor(statusColor)
            else
                lbl:SetTextColor(VIZOR_COLORS.TEXT)
            end
            lbl:SetContentAlignment(5)
            x = x + widths[j]
        end
        
        local btnView = row:Add("DButton")
        btnView:SetPos(x, 7)
        btnView:SetSize(90, 40)
        btnView:SetText("ПРОСМОТР")
        btnView:SetFont("interval_ui.Small")
        
        btnView.Paint = function(b, w, h)
            if b:IsHovered() then
                surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 50)
                surface.DrawRect(0, 0, w, h)
            end
            surface.SetDrawColor(VIZOR_COLORS.BORDER)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
            draw.SimpleText(b:GetText(), "interval_ui.Small", w/2, h/2, 
                b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.TEXT, 
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        btnView.DoClick = function()
            self:Remove()
            vgui.Create("ixVizorCitizenView"):SetCitizen(citizen)
        end
    end
end

function PANEL:FilterCitizens()
    if not self.allCitizens then return end
    
    local search = string.lower(self.searchText or "")
    self.filteredCitizens = {}
    
    for _, citizen in ipairs(self.allCitizens) do
        if search == "" or
           string.find(string.lower(citizen.name or ""), search) or
           string.find(string.lower(citizen.cid or ""), search) or
           string.find(string.lower(citizen.origin or ""), search) or
           string.find(string.lower(citizen.purpose or ""), search) then
            table.insert(self.filteredCitizens, citizen)
        end
    end
    
    self:PopulateList(self.filteredCitizens)
    self.statsLabel:SetText("/ НАЙДЕНО ЗАПИСЕЙ: " .. #self.filteredCitizens .. " ИЗ " .. #self.allCitizens)
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixVizorDatabase", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    LOYALTY SYSTEM
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    ix.gui.loyalty = self
    self:SetSize(ScrW() / 2.5, ScrH() / 1.8)
    self:Center()
    self:MakePopup()
    self:SetTitle("")
    
    self.infotext = self:Add("DLabel")
    self.infotext:Dock(TOP)
    self.infotext:SetContentAlignment(5)
    self.infotext:SetText("Click on an icon to receive it's item, or hover over it to get more information.")
    self.infotext:SetFont("ixSmallFont")
    self.infotext:SetExpensiveShadow(1)
    self.infotext:SetTall(30)

    self.infotext.Paint = function(this, w, h)
        surface.SetDrawColor(0, 0, 0, 75)
        surface.DrawRect(0, 0, w, h)
    end

    self.LoyaltyList = self:Add("DPanelList")
    self.LoyaltyList:Dock(FILL)
    self.LoyaltyList:SetSpacing(2)
    self.LoyaltyList:SetPadding(5)
    self.LoyaltyList:EnableHorizontal(true)
    self.LoyaltyList:EnableVerticalScrollbar(true)

    for k, v in pairs(STORED_LOYALTY) do
        if v.data.factions then
            for k2, v2 in pairs(v.data.factions) do
                if LocalPlayer():Team() == v2 then
                    self:AddItem(v["name"], v["model"], v["desc"], v["results"], v["id"], v["cooldown"], v["data"])
                end
            end
        else
            self:AddItem(v["name"], v["model"], v["desc"], v["results"], v["id"], v["cooldown"], v["data"])
        end
    end

    self.CIDList = self:Add("DComboBox")
    self.CIDList:Dock(BOTTOM)
    self.CIDList:SetText("Select the CID you want to use for this transaction.")
    self.CIDList:SetTall(35)

    for k, v in pairs(LocalPlayer():GetCharacter():GetInventory():GetItems()) do
        if v.uniqueID == "cid" then
            if v:GetData("citizen_name") and v:GetData("cid") then
                local str = v:GetData("citizen_name") .. " #" .. v:GetData("cid")
                self.CIDList:AddChoice(str, v)
            end
        end
    end

    ix.gui.cidlist = self.CIDList

    function self.CIDList:OnSelect(index, value, data)
        ix.gui.loyalty.cid = data:GetID()
    end
end

function PANEL:AddItem(name, icon, desc, results, id, cooldown, data)
    self.test = self.LoyaltyList:Add("ixLoyaltyItem")
    self.test:SetItem(name, icon, desc, results, id, cooldown)
    self.LoyaltyList:AddItem(self.test)

    if data and data.disables then
        for k, v in pairs(data.disables) do
            local icon = ix.gui.gui_icons[v]
            if icon then
                icon:Remove()
            end
        end
    end
end

function PANEL:Paint(w, h)
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.vizorWindows[self] then
        ix.vizorWindows[self] = nil
    end
    if table.IsEmpty(ix.vizorWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixLoyalty", PANEL, "DFrame")

local PANEL = {}

function PANEL:Init()
    self:SetSize(128, 128)
    self.Icon = self:Add("SpawnIcon")
    self.Icon:SetModel("models/player.mdl")
    self.Icon:SetSize(72, 72)
    self.Icon:Center()

    function self.Icon:DoClick()
        local parent = self:GetParent()
        local cid = ix.gui.loyalty.cid
        local ent = ix.gui.loyalty.ent
        netstream.Start("ixLoyaltyMachine", {parent.results, parent.id, parent.cooldown, ent, cid})
    end

    self.name = self:Add("DLabel")
    self.name:Dock(BOTTOM)
    self.name:SetText("Piece of Cloth")
    self.name:SetContentAlignment(5)
    self.name:SetTextColor(color_white)
    self.name:SetFont("ixSmallFont")
    self.name:SetExpensiveShadow(1, Color(0, 0, 0, 200))
    self.name:SetTall(25)

    self.name.Paint = function(this, w, h)
        surface.SetDrawColor(0, 0, 0, 75)
        surface.DrawRect(0, 0, w, h)
    end
end

ix.gui.gui_icons = {}
function PANEL:SetItem(name, icon, desc, results, id, cooldown)
    ix.gui.gui_icons[id] = self
    self.name:SetText(name)
    self.Icon:SetModel(icon)
    self.description = desc
    self.results = results
    self.id = id

    if cooldown then
        self.cooldown = cooldown
    end

    self.Icon:SetHelixTooltip(function(tooltip)
        local title = tooltip:AddRow("title")
        title:SetImportant()
        title:SetText(self.name:GetText())
        title:SetBackgroundColor(ix.config.Get("color"))
        title:SizeToContents()
        local description = tooltip:AddRow("description")
        description:SetText(self.description)
        description:SizeToContents()
    end)
end

vgui.Register("ixLoyaltyItem", PANEL, "DPanel")