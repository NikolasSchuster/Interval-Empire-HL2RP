DEFINE_BASECLASS("DButton")

surface.CreateFont( "RD_Button", {
    font = "Roboto Th",
    size = ScreenScale(10),
    weight = 200,
    italic = false,
} )

local PANEL = {}


function PANEL:Init()
    self:SetText("My Custom Button")
    self.drawColor = Color(80, 145, 197)
    self.drawAlpha = 30
    self.outlineColor = Color(150, 150, 150, 255)

    self.clickSound = "UI/buttonclick.wav"

    self:SetColor(Color(255,255,255,255))
    self:SetFont("RD_Button")
end

function PANEL:Paint(w, h)
    BaseClass.Paint(self, w, h)

    local mainColorToUse = self.drawColor

    if (!self:IsEnabled()) then
        mainColorToUse = ix.util.DimColor(mainColorToUse, 0.5)
    end

    draw.RoundedBox( 0, 0, 0, w, h,  ColorAlpha(mainColorToUse, self.drawAlpha))
    if (self:IsHovered() and self:IsEnabled()) then
        surface.SetDrawColor(self.outlineColor)
    end
    surface.DrawOutlinedRect( 0, 0, w, h, 2 )

end

function PANEL:SetDrawColor(color)
    self.drawColor = color
end

function PANEL:GetDrawColor()
    return self.drawColor
end

function PANEL:SetDrawAlpha(alpha)
    self.drawAlpha = alpha
end

function PANEL:GetDrawAlpha()
    return self.drawAlpha
end

function PANEL:SetOutlineColor(color)
    self.outlineColor = color
end

function PANEL:GetOutlineColor()
    return self.outlineColor
end

function PANEL:SetClickSound(sound)
    self.clickSound = sound
end

function PANEL:GetClickSound()
    return self.clickSound
end

function PANEL:DoClick()
    surface.PlaySound(self.clickSound)
    self:OnClick()
end

function PANEL:OnClick()

end

function PANEL:Think()
    if(!self:IsEnabled()) then self:SetColor(ColorAlpha(self:GetFGColor(), 50)) else self:SetColor(ColorAlpha(self:GetFGColor(), 255)) end
end

function PANEL:OnCursorEntered()
    if(!self:IsEnabled()) then return end
    surface.PlaySound("UI/buttonrollover.wav")
end


vgui.Register("RDButton", PANEL, "DButton")