local PLUGIN = PLUGIN
PLUGIN.name = "Better Armor"
PLUGIN.author = "Subleader and Alexgrist (Outfit base used) + Most modified by GeFake"

ix.util.Include("cl_plugin.lua")
ix.util.Include("sv_plugin.lua")

function PLUGIN:InitializedPlugins()
	for _, v in pairs(ix.item.list) do
		if not v.isArmor then continue end

		if CLIENT then
			function v:PaintOver(item, w, h)
				if (item:GetData("equip")) then
					surface.SetDrawColor(110, 255, 110, 100)
					surface.DrawRect(w - 14, h - 14, 8, 8)
		
					surface.SetDrawColor(100, 255, 120, 5)
					surface.SetTexture(surface.GetTextureID("vgui/gradient-u"))
					surface.DrawTexturedRect(0, 0, w, h)
		
					surface.SetDrawColor(100, 255, 120, 5)
					surface.SetTexture(surface.GetTextureID("vgui/gradient-d"))
					surface.DrawTexturedRect(0, 0, w, h)
				end

				local durability = item:GetData("Durability", 100)
				local durabilityPercent = math.Clamp(durability / 100, 0, 100)

				if (durabilityPercent > 0) then
					-- 2.55 = (255 / 100)
					local durabilityColor = Color(2.55 * (100 - durability), 2.55 * durability, 0, 255)

					surface.SetDrawColor(durabilityColor)
					surface.DrawRect(0, h - 2, w * durabilityPercent, 2)
				end
			end
		end
	end
end