local function replaceDropboxUrl(url)
    local newUrl = string.gsub(url, "dropbox.com", "dl.dropboxusercontent.com")
    return newUrl
end

local function ValidateURL(url, bool)
    if bool then
        return url:find("dl.dropboxusercontent.com")
    end

    return url:find("dropbox.com")
end

local guideText = [[
Чтобы использовать свой звук в кассете:

1. Зайди на сайт dropbox.com через любой браузер и загрузи на него файл с любой песней формата .mp3

2. Наведись на загруженный файл и найди кнопку 'Скопировать ссылку'

3. Вставь ссылку в поле ниже
]]

netstream.Hook("ixCassetteMenu", function(itemID)
    local frame = vgui.Create("DFrame")
    frame:SetSize(400, 500)
    frame:SetTitle("Настройка кассеты")
    frame:MakePopup()
    frame:Center()

    local textPanel = frame:Add("Panel")
    textPanel:Dock(TOP)
    textPanel:DockMargin(4, 4, 4, 4)
    textPanel:SetTall(210)
    textPanel:TDLib():ClearPaint():Background(Color(251, 166, 75, 100), 6)

    local label = textPanel:Add("DLabel")
    label:Dock(FILL)
    label:DockMargin(14, 12, 12, 12)
    label:SetText(guideText)
    label:SetFont("ixSmallFont")
    label:SetContentAlignment(7)
    label:SetWrap(true)
    label:TDLib():ClearPaint()

    local originalUrl = "https://dropbox.com/scl/fi/1z6m9cov6ibj2a5tmh89d/Valentin_Strykalo_-_92_47844601.mp3?rlkey=ru49nowqtr8e6psgh5lv5amdw&dl=0"
    local link = frame:Add("ixTextEntry")
    link:Dock(TOP)
    link:DockMargin(4, 4, 4, 4)
    link:SetFont("ixSmallFont")
    link:SetUpdateOnType(true)
    link:SetPlaceholderText("Ссылка на dropbox.com")
    link:SetPlaceholderColor(Color(190, 190, 190, 50))
    link:SetTall(35)
    link.backgroundColor = Color(251, 166, 75, 25)
    link.OnValueChange = function(this, text)
        timer.Simple(1, function()
            local isValid = ValidateURL(text)
            if isValid then
                local newURL = replaceDropboxUrl(text)
                link:SetText(newURL)
            else
                link:SetText("Неправильный URL")
            end
        end)
    end

    local guide = frame:Add("DButton")
    guide:Dock(BOTTOM)
    guide:DockMargin(4, 4, 4, 4)
    guide:SetText("Подтвердить")
    guide:SetTall(50)
    guide:SetFont("ixSmallFont")
    guide:TDLib():ClearPaint():Background(Color(62, 145, 69, 225), 6)
    guide.DoClick = function(this)
        if link:GetText() == "" or not ValidateURL(link:GetText(), true) then
            this:SetText("Неправильная ссылка!")
            this:TDLib():ClearPaint():Background(Color(145, 81, 62, 225), 6)

            timer.Simple(1, function()
                this:SetText("Подтвердить!")
                this:TDLib():ClearPaint():Background(Color(62, 145, 69, 225), 6)
            end)
            
            return 
        end

        frame:Remove()

        netstream.Start("ixCassetteRequest", link:GetText(), itemID)
    end
end)

netstream.Hook("ixCassetteValidation", function(itemID, trackURL)
    local name = "Записанный трек"

    local frame = vgui.Create("DFrame")
    frame:SetSize(400, 500)
    frame:SetTitle("Подтверждение кассеты")
    frame:MakePopup()
    frame:Center()

    local label = frame:Add("DLabel")
    label:Dock(FILL)
    label:DockMargin(14, 12, 12, 12)
    label:SetText("Название: " .. name .. "\n\n" .. "URL: " .. trackURL)
    label:SetFont("ixSmallFont")
    label:SetContentAlignment(7)
    label:SetWrap(true)
    label:SizeToContentsY()
    label:TDLib():ClearPaint()

    local g_station = nil
    local listen = frame:Add("DButton")
    listen:Dock(TOP)
    listen:DockMargin(4, 4, 4, 4)
    listen:SetText("Прослушать")
    listen:SetTall(50)
    listen:SetFont("ixSmallFont")
    listen.DoClick = function(this)
        if g_station and IsValid(g_station) then
            g_station:Stop()
            g_station = nil
            return            
        end

        sound.PlayURL(trackURL, "", function( station )
            if (IsValid(station)) then
                station:SetPos(LocalPlayer():GetPos())
                station:Play()
                -- Keep a reference to the audio object, so it doesn't get garbage collected which will stop the sound
                g_station = station
            else
                LocalPlayer():ChatPrint( "Invalid URL!" )
            end
        end)
    end
    listen.Think = function(this)
        if g_station and IsValid(g_station) then
            this:TDLib():ClearPaint():Background(Color(62, 145, 145, 225), 6)
            this:SetText("Остановить")
        else
            this:TDLib():ClearPaint():Background(Color(62, 145, 69, 225), 6)
            this:SetText("Прослушать")
        end
    end

    local agree = frame:Add("DButton")
    agree:Dock(BOTTOM)
    agree:DockMargin(4, 4, 4, 4)
    agree:SetText("Подтвердить")
    agree:SetTall(50)
    agree:SetFont("ixSmallFont")
    agree:TDLib():ClearPaint():Background(Color(62, 145, 69, 225), 6)
    agree.DoClick = function(this)
        if g_station and IsValid(g_station) then
            g_station:Stop()
            g_station = nil
        end

        if trackURL == "" or not ValidateURL(trackURL, true) then
            this:SetText("Неправильная ссылка!")
            this:TDLib():ClearPaint():Background(Color(145, 81, 62, 225), 6)

            timer.Simple(1, function()
                this:SetText("Подтвердить!")
                this:TDLib():ClearPaint():Background(Color(62, 145, 69, 225), 6)
            end)
            
            return 
        end

        frame:Remove()

        netstream.Start("ixCassetteValidate", itemID, trackURL, true)
    end

    local decline = frame:Add("DButton")
    decline:Dock(BOTTOM)
    decline:DockMargin(4, 4, 4, 4)
    decline:SetText("Отклонить")
    decline:SetTall(50)
    decline:SetFont("ixSmallFont")
    decline:TDLib():ClearPaint():Background(Color(145, 81, 62, 225), 6)
    decline.DoClick = function(this)
        if g_station and IsValid(g_station) then
            g_station:Stop()
            g_station = nil
        end

        frame:Remove()
        netstream.Start("ixCassetteValidate", itemID, trackURL, false)
    end
end)