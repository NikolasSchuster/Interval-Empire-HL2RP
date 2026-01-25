local PLUGIN = PLUGIN

PLUGIN.name = "Rostd Derma"
PLUGIN.description = "Extra Derma for my plugins."
PLUGIN.author = "Rostd"

if (SERVER) then
	util.AddNetworkString("ScreenFlashTriggerFF")
end

if (CLIENT) then
	net.Receive("ScreenFlashTriggerFF", function()
		local opacity = 40
		local blurOpacity = 0.8
		hook.Add("HUDPaint", "ScreenFlashTriggerFF", function()
			surface.SetDrawColor(200, 200, 200, opacity)
			surface.DrawRect(0, 0, ScrW(), ScrH())
		end)
	
		hook.Add("RenderScreenspaceEffects", "MotionBlurFF", function()
			DrawMotionBlur(0.1, blurOpacity, 0.01)
		end)
	
		timer.Create("ScreenFlashTriggerFF", 0.01, 200, function()
			opacity = opacity - 1
			if opacity <= 0 then
				hook.Remove("HUDPaint", "ScreenFlashTriggerFF")
			end
	
			blurOpacity = blurOpacity - 0.005
			if blurOpacity <= 0 then
				hook.Remove("RenderScreenspaceEffects", "MotionBlurFF")
			end
		end)
	end)
end