--[[-------------------------------------------------------------------------
    ГРАЖДАНСКИЙ ТЕРМИНАЛ 
---------------------------------------------------------------------------]]

-- Стили и цвета (берём из глобальных, но определяем свои на всякий случай)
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

-- Вспомогательная функция отрисовки фона (скопирована из cl_panels.lua)
local function DrawVizorFrame(panel, w, h)
    ix.util.DrawBlur(panel, 10)
    draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 120))
    surface.SetDrawColor(color_white)
    surface.SetMaterial(panel.IsBlank and Material("interval_ui/terminal/bg3_blank.png") or Material("interval_ui/terminal/bg2.png"))
    surface.DrawTexturedRect(0, 0, w, h)
end

-- Глобальный список окон (можно использовать общий ix.vizorWindows или свой)
ix.citizenWindows = ix.citizenWindows or {}

local function CloseAllCitizenWindows()
    for k, v in pairs(ix.citizenWindows) do
        ix.citizenWindows[k] = nil
        if IsValid(v) then
            v:Remove()
        end
    end
end

local function RegisterCitizenWindow(panel)
    CloseAllCitizenWindows()
    ix.citizenWindows[panel] = panel
end

--[[-------------------------------------------------------------------------
    ПАНЕЛЬ ЗАГРУЗКИ (аналогична ixVizorLoading)
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterCitizenWindow(self)
    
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
                vgui.Create("ixCitizenMainMenu")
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
    if ix.citizenWindows[self] then
        ix.citizenWindows[self] = nil
    end
    if table.IsEmpty(ix.citizenWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixCitizenLoading", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ГЛАВНОЕ МЕНЮ ГРАЖДАНСКОГО ТЕРМИНАЛА
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterCitizenWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(false)
    self:MakePopup()
    self:SetKeyboardInputEnabled(false)
    
    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(40, 90, 40, 40)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("ГРАЖДАНСКИЙ ТЕРМИНАЛ")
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
    self.subtitle:SetText("ВСТАВЬТЕ ВАШУ CID КАРТУ В СЛОТ")
    self.subtitle:SetFont("interval_ui.Medium")
    self.subtitle:SetTextColor(VIZOR_COLORS.TEXT_DIM)
    self.subtitle:SetContentAlignment(4)
    self.subtitle:SizeToContents()
    self.subtitle:DockMargin(0, 0, 0, 50)
    
    -- Выпадающий список CID карт
    self.cidCombo = self.mainPanel:Add("DComboBox")
    self.cidCombo:Dock(TOP)
    self.cidCombo:SetTall(45)
    self.cidCombo:SetValue("ВЫБЕРИТЕ CID КАРТУ")
    self.cidCombo:DockMargin(20, 0, 20, 30)
    
    self.cidCombo.Paint = function(cmb, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 40)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    
    -- Заполняем список CID карт из инвентаря
    self:RefreshCIDList()
    
    -- Кнопка просмотра
    self.btnView = self:CreateMenuButton("| ПРОСМОТРЕТЬ ДАННЫЕ", function()
        self:ViewData()
    end)
    
    self.btnExit = self:CreateMenuButton("| ЗАВЕРШИТЬ РАБОТУ", function()
        self:Remove()
    end)
end

function PANEL:RefreshCIDList()
    self.cidCombo:Clear()
    local items = LocalPlayer():GetCharacter():GetInventory():GetItems()
    local hasAny = false
    for _, item in pairs(items) do
        if item.uniqueID == "cid" and not item:GetData("deleted", false) then
            local name = item:GetData("citizen_name", "Неизвестно") .. " #" .. item:GetData("cid", "00000")
            self.cidCombo:AddChoice(name, item)
            hasAny = true
        end
    end
    if not hasAny then
        self.cidCombo:AddChoice("НЕТ ДОСТУПНЫХ CID КАРТ", nil)
        self.cidCombo:SetDisabled(true)
        self.btnView:SetDisabled(true)
    else
        self.cidCombo:SetDisabled(false)
        self.btnView:SetDisabled(false)
    end
end

function PANEL:CreateMenuButton(text, onClick)
    local btn = self.mainPanel:Add("DButton")
    btn:Dock(TOP)
    btn:SetTall(80)
    btn:SetText("")
    btn.DoClick = onClick
    
    btn.Paint = function(b, w, h)
        draw.RoundedBox(0, 0, 0, w, h, ColorAlpha(VIZOR_COLORS.TEXT_DIM, 10))

        if b:IsHovered() and not b:GetDisabled() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 40)
            surface.DrawRect(0, 0, w, h)
            
            surface.SetDrawColor(VIZOR_COLORS.GLOW)
            surface.DrawRect(0, 0, w, 2)
            surface.DrawRect(0, h-2, w, 2)
        elseif b:GetDisabled() then
            surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 20)
            surface.DrawRect(0, 0, w, h)
        end
        
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        
        local displayText = (b:IsHovered() and not b:GetDisabled()) and "> " .. text .. " <" or text
        local color = b:GetDisabled() and VIZOR_COLORS.TEXT_DIM or (b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.TEXT)
        draw.SimpleText(displayText, "interval_ui.SubTitle", w/2, h/2, 
            color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    btn:DockMargin(0, 0, 0, 20)
    return btn
end

function PANEL:ViewData()
    local selected = self.cidCombo:GetSelected()
    if not selected or not selected.data then
        Derma_Message("ВЫБЕРИТЕ CID КАРТУ", "ОШИБКА", "OK")
        return
    end
    
    local item = selected.data
    netstream.Start("RequestCitizenData", item.id)
    
    -- Показываем загрузку
    self.loadingOverlay = self:Add("DPanel")
    self.loadingOverlay:Dock(FILL)
    self.loadingOverlay.Paint = function(_, w, h)
        draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 200))
        draw.SimpleText("ЗАГРУЗКА ДАННЫХ...", "interval_ui.Title", w/2, h/2, VIZOR_COLORS.TEXT, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.citizenWindows[self] then
        ix.citizenWindows[self] = nil
    end
    if table.IsEmpty(ix.citizenWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixCitizenMainMenu", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ПАНЕЛЬ ОТОБРАЖЕНИЯ ДАННЫХ ГРАЖДАНИНА
---------------------------------------------------------------------------]]
local PANEL = {}

function PANEL:Init()
    RegisterCitizenWindow(self)
    
    self:SetSize(ScrW() * 0.7, ScrH() * 0.75)
    self:Center()
    self:SetTitle("")
    self:ShowCloseButton(true)
    self:MakePopup()
    
    self.mainPanel = self:Add("DPanel")
    self.mainPanel:Dock(FILL)
    self.mainPanel:DockPadding(40, 90, 40, 40)
    self.mainPanel.Paint = function() end
    
    self.title = self.mainPanel:Add("DLabel")
    self.title:Dock(TOP)
    self.title:SetText("ВАШИ ДАННЫЕ")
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
    
    -- Карточка данных
    self.cardPanel = self.mainPanel:Add("DPanel")
    self.cardPanel:Dock(TOP)
    self.cardPanel:SetTall(350)
    self.cardPanel:DockMargin(0, 0, 0, 30)
    self.cardPanel.Paint = function(_, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER.r, VIZOR_COLORS.BORDER.g, VIZOR_COLORS.BORDER.b, 30)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
    end
    
    -- Создаём строки данных
    local fields = {
        {label = "ФИО:", key = "citizen_name"},
        {label = "CID номер:", key = "cid"},
        {label = "Дата регистрации:", key = "issue_date"},
        {label = "Кто зарегистрировал:", key = "officer"},
        {label = "Статус:", key = "status"},
        {label = "Очки лояльности:", key = "loyalty"},
        {label = "Очки нарушений:", key = "violations"},
    }
    
    self.labels = {}
    local y = 20
    for _, field in ipairs(fields) do
        local linePanel = self.cardPanel:Add("DPanel")
        linePanel:SetPos(20, y)
        linePanel:SetSize(self.cardPanel:GetWide() - 40, 30)
        linePanel.Paint = function() end
        
        local lbl = linePanel:Add("DLabel")
        lbl:Dock(LEFT)
        lbl:SetWide(200)
        lbl:SetText(field.label)
        lbl:SetFont("interval_ui.Medium")
        lbl:SetTextColor(VIZOR_COLORS.TEXT)
        lbl:SetContentAlignment(4)
        
        local val = linePanel:Add("DLabel")
        val:Dock(FILL)
        val:SetText("—")
        val:SetFont("interval_ui.Medium")
        val:SetTextColor(VIZOR_COLORS.HIGHLIGHT)
        val:SetContentAlignment(4)
        
        self.labels[field.key] = val
        y = y + 35
    end
    
    -- Кнопка назад
    self.btnBack = self.mainPanel:Add("DButton")
    self.btnBack:Dock(TOP)
    self.btnBack:SetTall(50)
    self.btnBack:SetText("")
    self.btnBack.DoClick = function()
        self:Remove()
        vgui.Create("ixCitizenMainMenu")
    end
    
    self.btnBack.Paint = function(b, w, h)
        if b:IsHovered() then
            surface.SetDrawColor(VIZOR_COLORS.GLOW.r, VIZOR_COLORS.GLOW.g, VIZOR_COLORS.GLOW.b, 40)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(VIZOR_COLORS.BORDER)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        draw.SimpleText("> НАЗАД <", "interval_ui.SubTitle", w/2, h/2, 
            b:IsHovered() and VIZOR_COLORS.HIGHLIGHT or VIZOR_COLORS.TEXT, 
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end

function PANEL:SetData(data)
    for key, val in pairs(self.labels) do
        local value = data[key]
        if key == "loyalty" or key == "violations" then
            value = tostring(value or 0)
        elseif key == "status" then
            if data.wanted then
                value = "В РОЗЫСКЕ: " .. (value or "Неизвестно")
            end
        elseif not value then
            value = "Неизвестно"
        end
        val:SetText(value)
    end
end

function PANEL:Paint(w, h)
    self.IsBlank = true
    DrawVizorFrame(self, w, h)
end

function PANEL:OnClose()
    if ix.citizenWindows[self] then
        ix.citizenWindows[self] = nil
    end
    if table.IsEmpty(ix.citizenWindows) then
        netstream.Start("CloseTerminalMenu")
    end
end

vgui.Register("ixCitizenDataView", PANEL, "DFrame")

--[[-------------------------------------------------------------------------
    ОБРАБОТЧИКИ NETSTREAM ДЛЯ ГРАЖДАНСКОГО ТЕРМИНАЛА
---------------------------------------------------------------------------]]
netstream.Hook("OpenCitizenTerminal", function()
    CloseAllCitizenWindows()
    vgui.Create("ixCitizenLoading")
end)

netstream.Hook("CloseCitizenTerminal", function()
    CloseAllCitizenWindows()
end)

netstream.Hook("CitizenDataResponse", function(data)
    -- Закрываем оверлей загрузки в главном меню, если он есть
    for _, v in pairs(ix.citizenWindows) do
        if IsValid(v) and v.loadingOverlay then
            v.loadingOverlay:Remove()
            v.loadingOverlay = nil
        end
    end
    
    if data.error then
        Derma_Message(data.error, "ОШИБКА", "OK")
        return
    end
    
    if data.success then
        local view = vgui.Create("ixCitizenDataView")
        view:SetData(data.success)
    end
end)