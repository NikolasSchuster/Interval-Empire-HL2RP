local PLUGIN = PLUGIN

hook.Add("ScoreboardShow", "interval.ScoreboardShow", function()
    if ix.gui.charinv then ix.gui.charinv:Remove() end
    -- if LocalPlayer():IsFallover() then return end
    local panel = vgui.Create('ixNewInventory')
    ix.gui.charinv = panel
end)

hook.Add("ScoreboardHide", "interval.ScoreboardHide", function()
    if ix.gui.charinv then ix.gui.charinv:Remove() end
    ix.gui.charinv = nil
end)

PLUGIN.health = 0
PLUGIN.hunger = 0
PLUGIN.thirst = 0
PLUGIN.filter = 0
PLUGIN.flash = 0
PLUGIN.stamina = 0

local filterCharge = 0
local flashCharge = 0

hook.Add("Think", "interval.Think", function()
    -- gui.EnableScreenClicker(input.IsKeyDown(KEY_F3))
end)

local staminaBreathe = false

hook.Add("PlayerTick", "interval.PlayerTick", function(ply)
	if not ply.NextStaminaBreathe or ply.NextStaminaBreathe <= CurTime() then
		local stamina = ply:GetNetVar("stm", 100)
		if stamina <= 10 then
			staminaBreathe = true
			timer.Simple(3.9, function()
				staminaBreathe = false
			end)
			ply.NextStaminaBreathe = CurTime() + 4
		end
	end
end)

if CLIENT then
    local staminabluralpha = 0
    local staminabluramount = 0
    local staminablurmaxamount = 1
    
    hook.Add("HUDPaint", "interval.HUDPaint", function()
        local frametime = RealFrameTime()
        
        if (staminaBreathe == true) then
            staminabluralpha = Lerp(frametime / 2, staminabluralpha, 255)
            staminabluramount = Lerp(frametime / 2, staminabluramount, staminablurmaxamount)
        else
            staminabluralpha = Lerp(frametime / 2, staminabluralpha, 0)
            staminabluramount = Lerp(frametime / 2, staminabluramount, 0)
        end
        
        ix.util.DrawBlurAt(0, 0, ScrW(), ScrH(), staminabluramount, 0.2, staminabluralpha)
    end)

    hook.Add("LoadFonts", "interval.LoadInvFonts", function(font, genericFont)
        surface.CreateFont("ixInventoryText", {
            font = "Roboto Th",
            size = math.max(ScreenScale(8), 16),
            extended = true,
            weight = 100
        })
    end)
end