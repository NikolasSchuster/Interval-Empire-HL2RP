surface.CreateFont( "ButtonText", {
	font = "Arial", --  Use the font-name which is shown to you by your operating system Font Viewer, not the file name
	extended = false,
	size = 32,
	weight = 500,
	blursize = 0,
	scanlines = 0,
	antialias = true,
	underline = false,
	italic = false,
	strikeout = false,
	symbol = false,
	rotary = false,
	shadow = false,
	additive = false,
	outline = false,
} )

surface.CreateFont("roboCount", {
    font = "Roboto",
    size = ScreenScale(5),
    weight = 200
})

surface.CreateFont("roboTiny", {
    font = "Roboto",
    size = ScreenScale(6),
    weight = 200
})

local cmbScan = Material("cmbscanlines.png", "smooth")

local PLUGIN = PLUGIN
local PANEL = {}
local finished = false

function PANEL:Init()
	self:SetSize(ScrW() * 0.3, ScrH() * 0.6)
	self:Center()
	self:SetTitle("Рабочая консоль союза v1.0.7")
	self:SetDraggable(true)
	self:ShowCloseButton(true)
    self:MakePopup()
end

function PANEL:OnRemove()
    if(!finished) then
        net.Start("finishPAConsole")
        net.SendToServer()
    end
end

function PANEL:PaintOver(w, h)
    surface.SetDrawColor( 130, 130, 130, 4 ) 
    surface.DrawRect(0, 0, w, h)
    surface.SetDrawColor(255, 255, 255, 35)
    if(cmbScan:IsError()) then return end
    surface.SetMaterial(cmbScan)
    surface.DrawTexturedRect( 0, 0, w, h )
end


function PANEL:Populate(class)
    finished = false
    local chatClass = class
    local contentPanel = vgui.Create( "DScrollPanel", self )
    contentPanel:Dock( FILL )

    local textInput = vgui.Create( "DTextEntry", contentPanel )
    textInput:Dock(TOP)
    textInput:DockMargin(10, 10, 10, 2)
    textInput:SetFont("roboTiny")
    textInput:SetSize( 250, 425 )
    
    textInput:SetMultiline(true)
    textInput:SetVerticalScrollbarEnabled(true)
    

    function textInput:Paint( w, h )
        surface.SetDrawColor( 0, 0, 0, 40 )
        surface.DrawRect( 0, 0, w, h )
        surface.SetDrawColor( 0, 0, 0, 255 )
        surface.DrawOutlinedRect( 0, 0, w, h )
        self:DrawTextEntryText( Color( 255, 255, 255 ), Color( 51, 153, 255, 30 ), Color( 255, 255, 255 ) )
        -- add placeholder text
    end


    
    local maxCharacterCount = ix.config.Get("maxMessages", 4) * 256
    local characterCount = 0
    local characterCountLabel = vgui.Create( "DLabel", contentPanel )
    characterCountLabel:Dock(TOP)
    characterCountLabel:DockMargin(10, 2, 10, 10)
    characterCountLabel:SetText("0/" .. tostring(maxCharacterCount))
    characterCountLabel:SetFont("roboCount")
    
    timer.Simple(0.05, function()
        textInput:RequestFocus()
    end)
    

    local announceButton = vgui.Create( "RDButton", self )
    announceButton:SetText( "Объявить" )
    announceButton:SetSize( 250, 50 )
    announceButton:SetFont("ixMenuButtonFont")
    announceButton:SetDrawColor(Color(20, 20, 20, 100))
    announceButton:DockMargin(10, 10, 10, 10)
    announceButton:Dock(BOTTOM)
    announceButton:SetEnabled(false)
    announceButton.DoClick = function()
        local text = textInput:GetValue()
        net.Start("paConsole")
        net.WriteString(text)
        net.WriteString(chatClass)
        net.SendToServer()

        finished = true
        net.Start("finishPAConsole")
        net.WriteString(text)
        net.SendToServer()

        self:Close()
        
    end

    textInput.OnChange = function()
        text = textInput:GetValue()
        characterCount = #text
        characterCountLabel:SetText(characterCount .. "/" .. tostring(maxCharacterCount))
        
        if(characterCount > 9 and characterCount <= maxCharacterCount) then
            announceButton:SetEnabled(true)
            characterCountLabel:SetColor(Color(255,255,255))
        else
            if(characterCount > maxCharacterCount) then characterCountLabel:SetColor(Color(210, 20, 20)) end
            announceButton:SetEnabled(false)
        end
    end
end


vgui.Register("createPSA", PANEL, "DFrame")