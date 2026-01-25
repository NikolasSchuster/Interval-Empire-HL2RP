hook.Add("CreateMenuButtons", "ixAttributes", function(tabs)
	tabs["Характеристики"] = function(container)
		local attributes = container:Add("DPanel")
		attributes:Dock(FILL)
		attributes:DockMargin(ScrW() * 0.25, ScrH() * 0.05, ScrW() * 0.25, ScrH() * 0.05)

		local scroll = attributes:Add("DScrollPanel")
		scroll:Dock(FILL)

		for k, v in SortedPairsByMemberValue(ix.attributes.list, "name") do
			local maximum = hook.Run("GetDefaultAttributePoints", LocalPlayer()) or 100
			local bar = scroll:Add("ixAttributeBar")
			bar:Dock(TOP)
			bar:SetTall(45)
			bar:DockMargin(0, 4, 0, 0)
			bar:SetText(L(v.name))
			bar:SetValue(LocalPlayer():GetCharacter():GetAttribute(k, 0))
			bar.label:SetFont("interval_ui.Medium")
			bar:SetMax(maximum)
			bar.OnChanged = function(this, difference)
			end
			bar.sub:Remove()
			bar.add:Remove()

			bar:SetText(L(v.name) .. " (" .. math.Round((LocalPlayer():GetCharacter():GetAttribute(k, 0) / maximum) * 100) .. "%)")

			local desc = scroll:Add("DLabel")
			desc:Dock(TOP)
			desc:SetText(L(v.description))
			desc:SetFont("interval_ui.Small")
			desc:SetTextColor(color_white)
			desc:SetTall(45)
			desc:SetContentAlignment(5)
			desc.Paint = function(this, w, h)
				draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 100))
			end
		end
	end
end)
