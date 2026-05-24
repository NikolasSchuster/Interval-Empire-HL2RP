hook.Add("HUDPaint", "SandboxModeNotice", function()
    if engine.ActiveGamemode() ~= "sandbox" then return end
    
    local scrW, scrH = ScrW(), ScrH()
    
    local text1 = "Текущий режим: Sandbox."
    local text2 = "Просто из за проблем с персонажем ты не побегаешь особо."
    
    surface.SetFont("Default")
    
    local text1W, text1H = surface.GetTextSize(text1)
    local text2W, text2H = surface.GetTextSize(text2)
    
    local maxWidth = math.max(text1W, text2W)
    
    local x = 20
    local y = scrH - 120
    
    surface.SetDrawColor(0, 0, 0, 150)
    surface.DrawRect(x - 5, y - 5, maxWidth + 10, text1H + text2H + 15)
    
    surface.SetDrawColor(255, 255, 255, 100)
    surface.DrawOutlinedRect(x - 5, y - 5, maxWidth + 10, text1H + text2H + 15)
    
    draw.SimpleText(text1, "Default", x, y, Color(255, 255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText(text2, "Default", x, y + text1H + 5, Color(255, 200, 100, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
end)

hook.Add("Initialize", "CreateSandboxFonts", function()
    surface.CreateFont("SandboxNotice", {
        font = "Arial",
        size = 16,
        weight = 500,
        antialias = true
    })
end)

hook.Add("HUDPaint", "SandboxModeNoticeStyled", function()
    if engine.ActiveGamemode() ~= "sandbox" then return end
    
    local scrW, scrH = ScrW(), ScrH()
    
    local text1 = "Текущий режим: Sandbox."
    local text2 = "Просто из за проблем с персонажем ты не побегаешь особо."
    
    local font = "SandboxNotice"
    if not pcall(surface.SetFont, font) then
        font = "Default"
    end
    
    surface.SetFont(font)
    local text1W, text1H = surface.GetTextSize(text1)
    local text2W, text2H = surface.GetTextSize(text2)
    local maxWidth = math.max(text1W, text2W)
    
    local x = 25
    local y = scrH - 130
    
    surface.SetDrawColor(30, 30, 40, 200)
    surface.DrawRect(x - 10, y - 8, maxWidth + 20, text1H + text2H + 20)
    
    surface.SetDrawColor(100, 150, 255, 255)
    surface.DrawRect(x - 10, y - 8, 3, text1H + text2H + 20)
    
    draw.SimpleText(text1, font, x, y, Color(255, 255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText(text2, font, x, y + text1H + 8, Color(255, 180, 80, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
end)

hook.Add("Initialize", "SandboxNoticeLoadMessage", function()
    if engine.ActiveGamemode() == "sandbox" then
        MsgC(Color(100, 150, 255), "[Sandbox Notice] ", Color(255, 255, 255), "HUD уведомление для Sandbox режима загружено!\n")
    end
end)