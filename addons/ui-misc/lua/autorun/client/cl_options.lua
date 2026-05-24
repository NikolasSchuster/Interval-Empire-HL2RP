local TRIGGER_KEYS = {
    [KEY_1] = 1,
    [KEY_2] = 2,
    [KEY_3] = 3,
    [KEY_4] = 4,
    [KEY_5] = 5,
    [KEY_6] = 6,
    [KEY_7] = 7,
    [KEY_8] = 8,
    [KEY_9] = 9,
}

function sie.menu(options)
    if IsValid(ix.gui.options_menu) then
        ix.gui.options_menu:Remove()
    end

    local frame = vgui.Create("EditablePanel")
    frame:SetSize(275, 300)
    frame:Center()
    frame:MakePopup()
    frame:SetAlpha(0)
    frame.options = {}
    frame.Think = function(this)
        if input.IsKeyDown(KEY_SPACE) then
            this:Remove()
        end
    end
    frame:TDLib():ClearPaint()
        :Blur()
        :Background(Color(0, 0, 0, 100))

    local option = TDLib("DButton", frame)
    option:Dock(TOP)
    option:DockMargin(0, 0, 0, 0)
    option:SetTall(35)
    option:SetContentAlignment(4)
    option:SetTextInset(15, 0)
    option:SetFont("sie.Medium")
    option:SetText("")
    option:ClearPaint()
        :Background(ColorAlpha(Color(68, 59, 39), 100), 6)
        :FadeHover(Color(107, 92, 42))
    option.PaintOver = function(this, w, h)
        ix.util.DrawText("[ПРОБЕЛ]", w * 0.5, h * 0.5 - 3, ColorAlpha(color_white, 15), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "sie.SubTitle")
        ix.util.DrawText("х", w - 20, h * 0.5 - 4, ColorAlpha(color_white, 15), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "sie.SubTitle")
    end
    option.DoClick = function()
        frame:Remove()
    end

    for k, v in ipairs(options) do
        local option = TDLib("DButton", frame)
        option:Dock(TOP)
        option:DockMargin(0, 4, 0, 0)
        option:SetTall(50)
        option:SetContentAlignment(4)
        option:SetTextInset(15, 0)
        option:SetFont("sie.Medium")
        option:SetText("")
	    option:SetupTransition("HoldButton", 6, function(this)
            for k2, v2 in pairs(TRIGGER_KEYS) do
                if input.IsKeyDown(k2) then
                    if v2 == k then
                        return true
                    end
                end
            end
        end)
        option:ClearPaint()
            :Background(ColorAlpha(sie.color("accent"), 100), 6)
            :FadeHover(sie.color("accent"))
        option.PaintOver = function(this, w, h)
            draw.RoundedBox(6, 0, 0, this.HoldButton * w, h, sie.color("warning", 50))

            local fraction = this.FadeHover

            if this.HoldButton > 0 then
                fraction = this.HoldButton
            end

            if v.icon then
                sie.DrawMaterial(v.icon, 15, 15, 20, 20, ColorAlpha(color_white, 55 + (fraction * 100)))
                ix.util.DrawText(v.name, 45, h * 0.5, ColorAlpha(color_white, 55 + (fraction * 100)), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, "sie.Medium")
            else
                ix.util.DrawText(v.name, 20, h * 0.5, ColorAlpha(color_white, 55 + (fraction * 100)), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, "sie.Medium")
            end

            draw.RoundedBox(6, w - 40, 13, 24, 24, Color(78, 78, 78))
            draw.RoundedBox(6, w - 39, 14, 24 - 2, 24 - 2, Color(24, 24, 24))
            ix.util.DrawText(k, w - 28.5, h * 0.5 - 1, ColorAlpha(color_white, 25), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "sie.SubTitle")

            if this.HoldButton >= 0.999 then
                for k2, v2 in pairs(TRIGGER_KEYS) do
                    if input.IsKeyDown(k2) then
                        if v2 == k then
                            v.OnRun(LocalPlayer())
                            frame:Remove()
                        end
                    end
                end
            end
        end
        option.DoClick = function()
            frame:Remove()

            if v.OnRun then
                v.OnRun(LocalPlayer())
            end
        end
        -- option.Think = function()
            -- for k2, v2 in pairs(TRIGGER_KEYS) do
            --     if input.IsKeyDown(k2) then
            --         if v2 == k then
            --             frame:Remove()
            --         end
            --     end
            -- end
        -- end

        table.insert(frame.options, option)
    end

    frame:SetTall(#frame.options * 50 + 4 + 40)
    frame:Center()
    frame:AlphaTo(255, 0.35)

    ix.gui.options_menu = frame
end

netstream.Hook("sie.menu", function(options)
    sie.menu(options)
end)

local nextMenuOpen = 0

hook.Add("PlayerButtonDown", "sie.CloseOptionsMenu", function(client, button)
    if button ~= KEY_F2 then return end
    if IsValid(ix.gui.options_menu) then return end
    if nextMenuOpen >= CurTime() then return end

    -- sie.menu({
    --     [1] = {
    --         name = "Передать деньги",
    --         icon = "elysium/icons/ruble.png"
    --     }
    -- })

    local MENU = sie_radial
    MENU:ClearOptions()
    MENU:CreateRadialMenu(true)

    MENU:AddOption({
        name = "Передать деньги",
        icon = "interval_ui/icons/money.png",
        url = "fire",
        callback = function()
            Derma_StringRequest("Передать деньги", "Введите сумму для передачи", "", function(text)
                if text and text ~= "" then
                    ix.command.Send("GiveMoney", text)
                end
            end)
        end
    })

    MENU:AddOption({
        name = "Вызвать администратора",
        icon = "interval_ui/icons/admin.png",
        callback = function()
            Derma_StringRequest("Вызвать администратора", "Введите причину вызова администратора", "", function(text)
                if text and text ~= "" then
                    RunConsoleCommand("say", "@ " .. text)
                end
            end)
        end
    })

    MENU:AddOption({
        name = "Сменить описание",
        icon = "interval_ui/icons/desc.png",
        callback = function()
        end
    })

    local function Recognize(level)
		net.Start("ixRecognize")
			net.WriteUInt(level, 2)
		net.SendToServer()
	end

    MENU:AddOption({
        name = "Представиться",
        icon = "interval_ui/icons/ok.png",
        newmenu = true,
        callback = function()
            MENU:ClearOptions()
            MENU:CreateRadialMenu()

            MENU:AddOption({
                name = "В радиусе шепота",
                icon = "interval_ui/icons/ok.png",
                callback = function()
				    Recognize(1)
                end
            })

            MENU:AddOption({
                name = "В радиусе крика",
                icon = "interval_ui/icons/ok.png",
                callback = function()
				    Recognize(3)
                end
            })

            MENU:AddOption({
                name = "В радиусе разговора",
                icon = "interval_ui/icons/ok.png",
                callback = function()
				    Recognize(2)
                end
            })

            MENU:AddOption({
                name = "Человеку напротив",
                icon = "interval_ui/icons/ok.png",
                callback = function()
				    Recognize(0)
                end
            })
        end
    })

    nextMenuOpen = CurTime() + 0.5
end)