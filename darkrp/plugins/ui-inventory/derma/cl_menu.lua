-- remove business

hook.Add("CanPlayerUseBusiness", "ixww3rp.CanUseBusiness", function()
	return false
end)

hook.Remove("CreateMenuButtons", "ixBusiness")
hook.Remove("CreateMenuButtons", "ixCharInfo")
hook.Remove("CreateMenuButtons", "ixInventory")

-- remove business

local animationTime = 1

DEFINE_BASECLASS("ixSubpanelParent")
local PANEL = {}

AccessorFunc(PANEL, "bCharacterOverview", "CharacterOverview", FORCE_BOOL)

function PANEL:Init()
	if (IsValid(ix.gui.menu)) then
		ix.gui.menu:Remove()
	end

	local color = Color(56, 207, 248, 100)

	ix.gui.menu = self

	self.bCharacterOverview = false
	self.bOverviewOut = false
	self.overviewFraction = 0

	self.noAnchor = CurTime() + 0.4
	self.anchorMode = true

	self.currentAlpha = 0
	self.currentBlur = 0

	self:SetSize(ScrW(), ScrH())
	self:SetPos(0, 0)

	self.buttons = self:Add("Panel")
	self.buttons:SetSize(self:GetWide(), 64)
	self.buttons:Dock(TOP)
	self.buttons:DockPadding(4, 4, 4, 4)
	self.buttons:SetPaintedManually(true)
	self.buttons.Paint = function(this, width, height)
		-- surface.SetDrawColor(Color(0, 0, 0, 175))
		-- surface.DrawRect(0, 0, width, height)

		draw.RoundedBox(6, width * 0.175 - 100, 0, 64, 64, ColorAlpha(color_white, 10))
		ix.util.DrawText("Q", width * 0.1912 - 100, 30, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Large")
		draw.RoundedBox(6, width - width * 0.175 + 100, 0, 64, 64, ColorAlpha(color_white, 10))
		ix.util.DrawText("E", width - width * 0.158 + 100, 30, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Large")
	end

	local close = self.buttons:Add("ixMenuButton")
	close.SetText = function(this, text, noTranslation)
		DButton.SetText(this, noTranslation and text or L(text))
	end
	close:SetText("G")
	close:SetFont("ixIconsMedium")
	close:SetContentAlignment(5)
	close:Dock(RIGHT)
	close:SetWide(50)
	close:DockMargin(12, 4, 4, 4)
    close:SetBackgroundColor(color)
    close:TDLib():ClearPaint()
        -- :Background(ColorAlpha(color_black, 100), 6)
        -- :FadeHover(color_black)
	close.DoClick = function()
		self:Remove()
	end

	local characters = self.buttons:Add("ixMenuButton")
	characters.SetText = function(this, text, noTranslation)
		DButton.SetText(this, noTranslation and text or L(text))
	end
	characters:SetText("s")
	characters:SetFont("ixIconsMedium")
	characters:SetContentAlignment(5)
	characters:Dock(LEFT)
    characters:SetWide(50)
	characters:DockMargin(4, 4, 1, 4)
	characters:SetBackgroundColor(color)
    characters:TDLib():ClearPaint()
        -- :Background(ColorAlpha(color_black, 100), 6)
        -- :FadeHover(color_black)
	characters.DoClick = function()
		self:Remove()
		local m = vgui.Create("ixCharMenu")
		m.bUsingCharacter = true
		m.mainPanel.returnButton:SetText("ВЕРНУТЬСЯ")
	end

	self.tabs = self.buttons:Add("Panel")
	self.tabs.buttons = {}
	self.tabs:Dock(LEFT)
	-- self.tabs.Paint = function(this, w, h)
		
	-- end
	self:DockPadding(15, 15, 15, 15)
	self:PopulateTabs()
	self.selectionButtons = {}

	local totalWidth = 0
	for k, v in pairs(self.tabs:GetChildren()) do
		totalWidth = totalWidth + v:GetWide()
	end

	local xPos = (ScrW() - totalWidth) / 2

	self.tabs:SetWide(totalWidth + 20)
	self.tabs:DockMargin(xPos - 55, 0, 0, 0)

	self:MakePopup()
	self:OnOpened()
end

function PANEL:OnOpened()
	self:SetAlpha(0)

	self:CreateAnimation(animationTime, {
		target = {currentAlpha = 255},
		easing = "outQuint",

		Think = function(animation, panel)
			panel:SetAlpha(panel.currentAlpha)
		end
	})
end

function PANEL:GetActiveTab()
	return (self:GetActiveSubpanel() or {}).subpanelName
end

function PANEL:TransitionSubpanel(id)
	local lastSubpanel = self:GetActiveSubpanel()

	-- don't transition to the same panel
	if (IsValid(lastSubpanel) and lastSubpanel.subpanelID == id) then
		return
	end

	local subpanel = self:GetSubpanel(id)

	if (IsValid(subpanel)) then
		if (!subpanel.bPopulated) then
			local info = subpanel.info
			subpanel.Paint = nil

			if (istable(info) and info.Create) then
				info:Create(subpanel)
			elseif (isfunction(info)) then
				info(subpanel)
			end

			hook.Run("MenuSubpanelCreated", subpanel.subpanelName, subpanel)
			subpanel.bPopulated = true
		end

		-- only play whoosh sound only when the menu was already open
		if (IsValid(lastSubpanel)) then
			LocalPlayer():EmitSound("Helix.Whoosh")
		end

		self:SetActiveSubpanel(id)
	end

	subpanel = self:GetActiveSubpanel()

	local info = subpanel.info
	local bHideBackground = istable(info) and (info.bHideBackground != nil and info.bHideBackground or false) or false

	if (bHideBackground) then
		self:HideBackground()
	else
		self:ShowBackground()
	end

	-- call hooks if we've changed subpanel
	if (IsValid(lastSubpanel) and istable(lastSubpanel.info) and lastSubpanel.info.OnDeselected) then
		lastSubpanel.info:OnDeselected(lastSubpanel)
	end

	if (IsValid(subpanel) and istable(subpanel.info) and subpanel.info.OnSelected) then
		subpanel.info:OnSelected(subpanel)
	end

	ix.gui.lastMenuTab = id
end

function PANEL:SetCharacterOverview(bValue, length)
	bValue = tobool(bValue)
	length = length or animationTime

	if (bValue) then
		if (!IsValid(self.projectedTexture)) then
			self.projectedTexture = ProjectedTexture()
		end

		local faction = ix.faction.indices[LocalPlayer():Team()]
		local color = faction and faction.color or color_white

		self.projectedTexture:SetEnableShadows(false)
		self.projectedTexture:SetNearZ(12)
		self.projectedTexture:SetFarZ(64)
		self.projectedTexture:SetFOV(90)
		self.projectedTexture:SetColor(color)
		self.projectedTexture:SetTexture("effects/flashlight/soft")

		self:CreateAnimation(length, {
			index = 3,
			target = {overviewFraction = 1},
			easing = "outQuint",
			bIgnoreConfig = true
		})

		self.bOverviewOut = false
		self.bCharacterOverview = true
	else
		self:CreateAnimation(length, {
			index = 3,
			target = {overviewFraction = 0},
			easing = "outQuint",
			bIgnoreConfig = true,

			OnComplete = function(animation, panel)
				panel.bCharacterOverview = false

				if (IsValid(panel.projectedTexture)) then
					panel.projectedTexture:Remove()
				end
			end
		})

		self.bOverviewOut = true
	end
end

function PANEL:GetOverviewInfo(origin, angles, fov)
	local originAngles = Angle(0, angles.yaw, angles.roll)
	local target = LocalPlayer():GetObserverTarget()
	local fraction = self.overviewFraction
	local bDrawPlayer = ((fraction > 0.2) or (!self.bOverviewOut and (fraction > 0.2))) and !IsValid(target)
	local forward = originAngles:Forward() * 58 - originAngles:Right() * 36
	forward.z = 0

	local newOrigin

	if (IsValid(target)) then
		newOrigin = target:GetPos() + forward
	else
		newOrigin = origin - LocalPlayer():OBBCenter() * 0.6 + forward
	end

	local newAngles = originAngles + Angle(0, 180, 0)
	newAngles.pitch = 5
	newAngles.roll = 0

	return LerpVector(fraction, origin, newOrigin), LerpAngle(fraction, angles, newAngles), Lerp(fraction, fov, 90), bDrawPlayer
end

function PANEL:HideBackground()
	self:CreateAnimation(animationTime, {
		index = 2,
		target = {currentBlur = 0},
		easing = "outQuint"
	})
end

function PANEL:ShowBackground()
	self:CreateAnimation(animationTime, {
		index = 2,
		target = {currentBlur = 1},
		easing = "outQuint"
	})
end

DEFINE_BASECLASS("DButton")
local btnHeight = 40
local buttonnew = Material("cellar/main/button_cellar.png")
local buttonnewhover = Material("cellar/main/button_cellar_hovered_blue.png")
local buttonnewtoggled = Material("cellar/main/cellar_button_toggled.png")
local icons = {
	Material("cellar/main/new.png"),
	Material("cellar/main/chars.png"),
	Material("cellar/main/info.png"),
	Material("cellar/main/content.png"),
	Material("cellar/main/exit.png"),
}

function PANEL:PopulateTabs()
	local default
	local tabs = {}

	hook.Run("CreateMenuButtons", tabs)

	local color = Color(56, 207, 248, 100)

	for name, info in SortedPairs(tabs) do
		local bTable = istable(info)
		-- local buttonColor = (bTable and info.buttonColor) or (color or Color(140, 140, 140, 255))
		local buttonColor = color
		local bDefault = (bTable and info.bDefault) or false

		-- setup subpanels without populating them so we can retain the order
		local subpanel = self:AddSubpanel(name, true)
		local id = subpanel.subpanelID
		subpanel.info = info
		subpanel:SetPaintedManually(true)
		subpanel:SetTitle(nil)
		subpanel:SetSize(ScrW() - self:GetPadding() * 2, ScrH() - self:GetPadding() * 2)

		-- this is called while the subpanel has not been populated
		subpanel.Paint = function(panel, width, height)
			derma.SkinFunc("PaintPlaceholderPanel", panel, width, height)
		end

		local button = self.tabs:Add("ixMenuSelectionButton")
		button.SetText = function(this, text, noTranslation)
			surface.SetFont("ixSmallFont")
			local text = noTranslation and text:utf8upper() or L(text):utf8upper()
			DButton.SetText(this, text)

			local w, h = surface.GetTextSize(text)
			this:SetSize(w + 64, h + 32)
		end

		local gradient = surface.GetTextureID("vgui/gradient-d")

		button:SetText(L(name))
		button:SetContentAlignment(5)
		button:Dock(LEFT)
		button:DockMargin(0, 4, 0, 4)
		button:SetButtonList(self.tabs.buttons)
		button:SetBackgroundColor(buttonColor)
		button:SetFont("interval_ui.Medium")
		button:SizeToContents()
		button.id = id
        button:TDLib():ClearPaint()
        button:TDLib():On("PaintOver", function(this, w, h)
			if ix.gui.lastMenuTab == id then
				local configColor = ix.config.Get("color")
				-- gradient overlay
				surface.SetDrawColor(ColorAlpha(configColor, 25))
				surface.SetTexture(gradient)
				surface.DrawTexturedRect(0, 0, w, h)

				draw.RoundedBox(0, 0, h - 4, w, 2, configColor)
			else
				draw.RoundedBox(0, 0, h - 4, w, 2, color_white)
			end
		end)
		
		button.OnSelected = function()
			self:TransitionSubpanel(id)
		end

		if (bTable and info.PopulateTabButton) then
			info:PopulateTabButton(button)
		end

		if (bDefault) then
			default = button
		end
	end

	if (ix.gui.lastMenuTab) then
		for i = 1, #self.tabs.buttons do
			local button = self.tabs.buttons[i]

			if (button.id == ix.gui.lastMenuTab) then
				default = button
				break
			end
		end
	end

	if (!IsValid(default) and #self.tabs.buttons > 0) then
		default = self.tabs.buttons[1]
	end

	if (IsValid(default)) then
		default:SetSelected(true)
		self:SetActiveSubpanel(default.id, 0)
	end

	self.buttons:MoveToFront()
end

function PANEL:OnKeyCodePressed(key)
	self.noAnchor = CurTime() + 0.5

	if (key == KEY_F1) then
		self:Remove()
	end
end

function PANEL:Think()
	if (IsValid(self.projectedTexture)) then
		local forward = LocalPlayer():GetForward()
		forward.z = 0

		local right = LocalPlayer():GetRight()
		right.z = 0

		self.projectedTexture:SetBrightness(self.overviewFraction * 4)
		self.projectedTexture:SetPos(LocalPlayer():GetPos() + right * 16 - forward * 8 + Vector(0, 0, 6))
		self.projectedTexture:SetAngles(forward:Angle() + Angle(-45, 60, 0))
		self.projectedTexture:Update()
	end

	if (self.bClosing) then
		return
	end

	local bTabDown = input.IsKeyDown(KEY_F1)

	if (bTabDown and (self.noAnchor or CurTime() + 0.4) < CurTime() and self.anchorMode) then
		self.anchorMode = false
		surface.PlaySound("buttons/lightswitch2.wav")
	end

	local bQDown = input.IsKeyDown(KEY_Q)
	local bEDown = input.IsKeyDown(KEY_E)

	if bQDown then
		if (self.nextSwitchByButton or 0) < CurTime() then
			local tabs = self.tabs.buttons
			local nextIndex = math.max(1, ix.gui.lastMenuTab - 1)

			if tabs[nextIndex] then
				tabs[nextIndex]:OnSelected()
			end
			
			self.nextSwitchByButton = CurTime() + 0.2
		end
	elseif bEDown then
		if (self.nextSwitchByButton or 0) < CurTime() then
			local tabs = self.tabs.buttons
			local nextIndex = math.min(#tabs, ix.gui.lastMenuTab + 1)

			if tabs[nextIndex] then
				tabs[nextIndex]:OnSelected()
			end
			
			self.nextSwitchByButton = CurTime() + 0.2
		end
	end

	if ((!self.anchorMode and !bTabDown) or gui.IsGameUIVisible()) then
		self:Remove()
	end
end

function PANEL:Paint(width, height)
	local vignette = ix.util.GetMaterial("helix/gui/vignette.png")
	-- Glowing
	if !self.paint_manual then
		
	end

	-- DrawBlurIndependent(self)
	-- surface.SetDrawColor(ColorAlpha(color_white, 190))
	-- surface.SetMaterial(background)
	-- surface.DrawTexturedRect(0, 0, width, height)

	-- surface.SetDrawColor(ColorAlpha(color_black, 170))
	-- surface.DrawRect(0, 0, width, height)

	-- surface.SetDrawColor(ColorAlpha(color_white, 90))
	-- surface.SetMaterial(television)
	-- surface.DrawTexturedRect(0, 0, width, height)


	-- surface.SetDrawColor(ColorAlpha(color_white, 240))
	-- surface.SetMaterial(staticborder)
	-- surface.DrawTexturedRect(0, 0, width, height)

	-- surface.SetDrawColor(ColorAlpha(color_black, 255))
	-- surface.SetMaterial(vignette)
	-- surface.DrawTexturedRect(0, 0, width, height)

	derma.SkinFunc("PaintMenuBackground", self, width, height, self.currentBlur)
	
	surface.SetDrawColor(Color(110, 67, 26, 220))
	surface.SetMaterial(ix.util.GetMaterial("interval_ui/background.png"))
	surface.DrawTexturedRect(0, 0, width, height)

	BaseClass.Paint(self, width, height)
	self:PaintSubpanels(width, height)
	self.buttons:PaintManual()

	if (IsValid(ix.gui.inv1) and ix.gui.inv1.childPanels) then
		for i = 1, #ix.gui.inv1.childPanels do
			local panel = ix.gui.inv1.childPanels[i]

			if (IsValid(panel)) then
				panel:PaintManual()
			end
		end
	end
end

function PANEL:Remove()
	self.bClosing = true
	self:SetMouseInputEnabled(false)
	self:SetKeyboardInputEnabled(false)
	self:SetCharacterOverview(false, animationTime * 0.5)

	-- remove input from opened child panels since they grab focus
	if (IsValid(ix.gui.inv1) and ix.gui.inv1.childPanels) then
		for i = 1, #ix.gui.inv1.childPanels do
			local panel = ix.gui.inv1.childPanels[i]

			if (IsValid(panel)) then
				panel:SetMouseInputEnabled(false)
				panel:SetKeyboardInputEnabled(false)
			end
		end
	end

	CloseDermaMenus()
	gui.EnableScreenClicker(false)

	self:CreateAnimation(animationTime * 0.5, {
		index = 2,
		target = {currentBlur = 0},
		easing = "outQuint"
	})

	self:CreateAnimation(animationTime * 0.5, {
		target = {currentAlpha = 0},
		easing = "outQuint",

		-- we don't animate the blur because blurring doesn't draw things
		-- with amount < 1 very well, resulting in jarring transition
		Think = function(animation, panel)
			panel:SetAlpha(panel.currentAlpha)
		end,

		OnComplete = function(animation, panel)
			if (IsValid(panel.projectedTexture)) then
				panel.projectedTexture:Remove()
			end

			BaseClass.Remove(panel)
		end
	})
end

vgui.Register("ixMenu", PANEL, "ixSubpanelParent")

if (IsValid(ix.gui.menu)) then
	ix.gui.menu:Remove()
end

ix.gui.lastMenuTab = nil

hook.Add("CreateMenuButtons", "ixSettings", function(tabs)
	tabs["settings"] = {
		PopulateTabButton = function(info, button)
			local menu = ix.gui.menu

			if (!IsValid(menu)) then
				return
			end

			DEFINE_BASECLASS("ixMenuButton")
			-- button:Dock(LEFT)
			-- button:SetContentAlignment(5)
			-- button:SetZPos(9999)
            -- button:TDLib():ClearPaint()
            --     :Background(ColorAlpha(color_black, 100), 6)
            --     :FadeHover(color_black)
		end,

		Create = function(info, container)
			container:SetTitle(L("settings"))

			local panel = container:Add("ixSettings")
			panel:SetSearchEnabled(true)

			for category, options in SortedPairs(ix.option.GetAllByCategories(true)) do
				category = L(category)
				panel:AddCategory(category)

				-- sort options by language phrase rather than the key
				table.sort(options, function(a, b)
					return L(a.phrase) < L(b.phrase)
				end)

				for _, data in pairs(options) do
					local key = data.key
					local row = panel:AddRow(data.type, category)
					local value = ix.util.SanitizeType(data.type, ix.option.Get(key))

					row:SetText(L(data.phrase))
					row:Populate(key, data)

					-- type-specific properties
					if (data.type == ix.type.number) then
						row:SetMin(data.min or 0)
						row:SetMax(data.max or 10)
						row:SetDecimals(data.decimals or 0)
					end

					row:SetValue(value, true)
					row:SetShowReset(value != data.default, key, data.default)
					row.OnValueChanged = function()
						local newValue = row:GetValue()

						row:SetShowReset(newValue != data.default, key, data.default)
						ix.option.Set(key, newValue)
					end

					row.OnResetClicked = function()
						row:SetShowReset(false)
						row:SetValue(data.default, true)

						ix.option.Set(key, data.default)
					end

					row:GetLabel():SetHelixTooltip(function(tooltip)
						local title = tooltip:AddRow("name")
						title:SetImportant()
						title:SetText(key)
						title:SizeToContents()
						title:SetMaxWidth(math.max(title:GetMaxWidth(), ScrW() * 0.5))

						local description = tooltip:AddRow("description")
						description:SetText(L(data.description))
						description:SizeToContents()
					end)
				end
			end

			panel:SizeToContents()
			container.panel = panel
		end,

		OnSelected = function(info, container)
			container.panel.searchEntry:RequestFocus()
		end
	}
end)

-- hook.Add("CreateMenuButtons", "ixInventory", function(tabs)
-- 	if (hook.Run("CanPlayerViewInventory") == false) then
-- 		return
-- 	end

-- 	tabs["ПЕРСОНАЖ"] = {
-- 		bDefault = true,
-- 		Create = function(info, container)
-- 			local canvas = container:Add("DPanel")
-- 			local canvasLayout = canvas.PerformLayout
-- 			canvas.PerformLayout = nil -- we'll layout after we add the panels instead of each time one is added
-- 			canvas:Dock(FILL)
-- 			canvas:DockMargin(ScrW() * 0.155, 0, ScrW() * 0.155, 0)
-- 			canvas:DockPadding(0, ScrH() * 0.2, 0, 0)
-- 			canvas.Paint = function(this, w, h)
-- 				local color = ix.faction.Get(LocalPlayer():Team()).color
-- 				local configColor = ix.config.Get("color")

-- 				local tW, tH = ix.util.DrawText(LocalPlayer():Name(), 10, 30, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Large")
-- 				ix.util.DrawText(ix.faction.Get(LocalPlayer():Team()).name, 10, 95, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Medium")
-- 				ix.util.DrawText(ix.currency.Get(LocalPlayer():GetCharacter():GetMoney()), 10, 140, configColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Medium")

-- 				local lines = ix.util.WrapText(LocalPlayer():GetCharacter():GetDescription(), w * 0.5, "interval_ui.Large")
			
-- 				local y = 45
-- 				for i = 1, #lines do
-- 					local line = lines[i]
-- 					local textWidth, textHeight = surface.GetTextSize(line)
			
-- 					surface.SetTextColor(color_white)
-- 					surface.SetTextPos(w * 0.5, y)
-- 					surface.DrawText(line)
			
-- 					y = y + textHeight
-- 				end
-- 			end

-- 			ix.gui.menuInventoryContainer = canvas

-- 			local panel = canvas:Add("ixInventory")
-- 			panel:SetPos(15, 200)
-- 			panel:SetDraggable(false)
-- 			panel:SetSizable(false)
-- 			panel:SetTitle(nil)
-- 			panel:SetVisible(false)
-- 			panel.bNoBackgroundBlur = true
-- 			panel.childPanels = {}

-- 			local modelPanel = canvas:Add("Palomino.CreateCharacter.Model")
-- 			modelPanel:SetPos(615, 20)
-- 			modelPanel:SetSize(500, ScrH())
-- 			modelPanel:SetModel(LocalPlayer():GetModel())
-- 			modelPanel:SetLookAt(Vector(0, 2, 30))
-- 			modelPanel:SetFOV(4)
-- 			modelPanel.sequence = ix.config.Get("MenuAnimation", "idle_all_01")
-- 			modelPanel.PaintModel = modelPanel.Paint
-- 			-- modelPanel.Entity:ResetSequence(5)
-- 			modelPanel.PaintOver = function(this, w, h)
-- 				if not ix.gui.menu then return end

-- 				if ix.gui.menu.bClosing then
-- 					this:SetAlpha(0)
-- 				end
-- 			end
-- 			modelPanel.OnMousePressed = function(this)
-- 				ix.command.Send("CharDesc")
-- 			end

-- 			local inventory = LocalPlayer():GetCharacter():GetInventory()

-- 			if (inventory) then
-- 				panel:SetInventory(inventory)
-- 			end

-- 			ix.gui.inv1 = panel

-- 			-- if (ix.option.Get("openBags", true)) then
-- 			-- 	for k, _ in inventory:Iter() do
-- 			-- 		if (!k.isBag) then
-- 			-- 			continue
-- 			-- 		end

-- 			-- 		k.functions.View.OnClick(k)
-- 			-- 	end
-- 			-- end

-- 			canvas.PerformLayout = canvasLayout
-- 		end
-- 	}

-- 	tabs["inv"] = nil
-- end)

hook.Add("PlayerButtonDown", "interval.OpenIxMenu", function(ply, button)
	if button ~= KEY_F1 then return end
	if (ply.nextMenuOpen or 0) >= CurTime() then return end
	if ply ~= LocalPlayer() then return end
	if IsValid(ix.gui.menu) then return end

	if (LocalPlayer():GetCharacter()) then
		vgui.Create("ixMenu")
	end

	ply.nextMenuOpen = CurTime() + 0.75
end)

local GM = GM or GAMEMODE

function GM:ScoreboardShow()
end
