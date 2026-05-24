-- HL2/Combine-inspired theme (from squad menu)
local HL2_BG = Color(18, 18, 18, 245)
local HL2_PANEL = Color(28, 28, 28, 235)
local HL2_ACCENT = Color(120, 200, 255, 180)
local HL2_BORDER = Color(70, 70, 70, 255)
local HL2_TEXT = Color(220, 230, 240, 255)
local HL2_SUBTEXT = Color(170, 180, 190, 220)
local HL2_GOOD = Color(50, 150, 100)
local HL2_NEUTRAL = Color(50, 100, 150)
local HL2_BUTTON = Color(38, 38, 38, 230)
local HL2_BUTTON_HOVER = Color(60, 60, 60, 255)
local HL2_BUTTON_ACTIVE = Color(80, 80, 80, 255)

surface.CreateFont("HLW_Squads_Header", {
	font = "Roboto",
	size = 28,
	weight = 700,
	antialias = true
})

surface.CreateFont("HLW_Squads_Button", {
	font = "Roboto",
	size = 18,
	weight = 600,
	antialias = true
})

surface.CreateFont("HLW_Squads_Small", {
	font = "Roboto",
	size = 16,
	weight = 500,
	antialias = true
})

local PLUGIN = PLUGIN
local PANEL = {}

function PANEL:Init()
	if (IsValid(ix.gui.teams)) then
		ix.gui.teams:Remove()
	end

	ix.gui.teams = self

	self:Dock(FILL)

	self.teams = {}
	self.teamButtons = {}
	self.teamSubpanels = {}

	-- Sidebar (left)
	local sidebar = self:Add("DPanel")
	sidebar:Dock(LEFT)
	sidebar:SetWide(320)
	sidebar.Paint = function(_, w, h)
		draw.RoundedBox(0, 0, 0, w, h, HL2_PANEL)
		surface.SetDrawColor(HL2_BORDER)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		surface.SetDrawColor(HL2_ACCENT)
		surface.DrawRect(0, 0, w, 2)
	end

	-- Sidebar Header
	local header = sidebar:Add("DPanel")
	header:Dock(TOP)
	header:SetTall(68)
	header.Paint = function(_, w, h)
		draw.SimpleText(L("tabProtectionTeam") or "PROTECTION TEAMS", "HLW_Squads_Header", 16, h/2 - 6, HL2_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Manage teams, invite, and coordinate.", "HLW_Squads_Small", 16, h/2 + 14, HL2_SUBTEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	-- Actions bar (Create/Leave)
	local actionsBar = sidebar:Add("DPanel")
	actionsBar:Dock(BOTTOM)
	actionsBar:SetTall(56)
	actionsBar:DockMargin(8, 8, 8, 8)
	actionsBar.Paint = function(_, w, h)
		draw.RoundedBox(6, 0, 0, w, h, HL2_BUTTON)
		surface.SetDrawColor(HL2_BORDER)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
	end

	function actionsBar:UpdateHeight()
		local total = 6
		local count = 0
		for _, child in ipairs(self:GetChildren()) do
			if IsValid(child) and child:IsVisible() and child:GetClassName() == "DButton" then
				local _, t, _, b = child:GetDockMargin()
				total = total + (t or 0) + child:GetTall() + (b or 0)
				count = count + 1
			end
		end
		self:SetTall(math.max(56, total))
		self:InvalidateLayout(true)
	end

	self.actionsBar = actionsBar

	-- Join bar (appears when a team is selected and player has no team)
	local joinBar = sidebar:Add("DPanel")
	joinBar:Dock(BOTTOM)
	joinBar:SetTall(52)
	joinBar:DockMargin(8, 0, 8, 8)
	joinBar:SetVisible(false)
	joinBar.Paint = function(_, w, h)
		draw.RoundedBox(6, 0, 0, w, h, HL2_BUTTON)
		surface.SetDrawColor(HL2_BORDER)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
	end
	self.joinBar = joinBar

	-- Team list container
	local listContainer = sidebar:Add("DPanel")
	listContainer:Dock(FILL)
	listContainer.Paint = nil

	self.teamButtonPanel = listContainer:Add("DScrollPanel")
	self.teamButtonPanel:Dock(FILL)
	local vbar = self.teamButtonPanel:GetVBar()
	vbar:SetWide(8)
	vbar.Paint = function(_, w, h) surface.SetDrawColor(30,30,30,180) surface.DrawRect(0,0,w,h) end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	vbar.btnGrip.Paint = function(_, w, h) surface.SetDrawColor(HL2_ACCENT) surface.DrawRect(0,0,w,h) end

	-- Main canvas wrapper
	local canvasWrap = self:Add("DPanel")
	canvasWrap:Dock(FILL)
	canvasWrap:DockMargin(12, 0, 0, 0)
	canvasWrap.Paint = function(_, w, h)
		draw.RoundedBox(0, 0, 0, w, h, HL2_BG)
		surface.SetDrawColor(HL2_BORDER)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
		local t = RealTime()
		for y = 0, h, 6 do
			local a = 10 + 10 * math.abs(math.sin(t * 1.2 + y * 0.05))
			surface.SetDrawColor(80, 80, 80, a)
			surface.DrawRect(0, y, w, 2)
		end
	end

	-- Canvas header
	local canvasHeader = canvasWrap:Add("DPanel")
	canvasHeader:Dock(TOP)
	canvasHeader:SetTall(48)
	canvasHeader.Paint = function(_, w, h)
		draw.RoundedBox(0, 0, 0, w, h, HL2_PANEL)
		surface.SetDrawColor(HL2_ACCENT)
		surface.DrawRect(0, h-2, w, 2)
		draw.SimpleText("Team Details", "HLW_Squads_Button", 12, h/2, HL2_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	self.canvasPanel = canvasWrap:Add("EditablePanel")
	self.canvasPanel:Dock(FILL)
	self.canvasPanel:DockMargin(12, 12, 12, 12)
	self.canvasPanel.Paint = function(_, w, h)
		draw.RoundedBox(8, 0, 0, w, h, HL2_PANEL)
		surface.SetDrawColor(HL2_BORDER)
		surface.DrawOutlinedRect(0, 0, w, h, 1)
	end

	-- Populate teams via hook
	local teams = {}
	hook.Run("PopulateTeamMenu", teams)

	for k, v in pairs(teams) do
		self:AddTeam(k)
		self.teams[k] = v
	end

	-- Create / Leave button
	local function makeActionButton(parent, label, onclick, icon)
		local btn = parent:Add("DButton")
		btn:Dock(TOP)
		btn:DockMargin(6, 6, 6, 6)
		btn:SetTall(40)
		btn:SetText("")
		btn.Alpha = 0
		btn.labelKey = label
		btn.iconText = icon or ""
		btn.Paint = function(p, w, h)
			p.Alpha = Lerp(FrameTime() * 8, p.Alpha, p:IsHovered() and 255 or 180)
			draw.RoundedBox(6, 0, 0, w, h, p:IsDown() and HL2_BUTTON_ACTIVE or (p:IsHovered() and HL2_BUTTON_HOVER or HL2_BUTTON))
			surface.SetDrawColor(HL2_ACCENT.r, HL2_ACCENT.g, HL2_ACCENT.b, p.Alpha)
			surface.DrawRect(0, 0, 3, h)
			local text = (p.iconText or "") .. " " .. (L(p.labelKey) or p.labelKey or "")
			draw.SimpleText(text, "HLW_Squads_Button", 12, h/2, HL2_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
		btn.DoClick = onclick
		parent:UpdateHeight()
		return btn
	end

	local createButton = makeActionButton(actionsBar, "tabCreateTeam", function()
		ix.command.Send("PTCreate")
	end, "✚")
	self.createLeaveButton = createButton

	-- Join button inside joinBar
	self.joinButton = joinBar:Add("DButton")
	self.joinButton:Dock(FILL)
	self.joinButton:DockMargin(6, 6, 6, 6)
	self.joinButton:SetText("")
	self.joinButton:SetVisible(false)
	self.joinButton.Paint = function(p, w, h)
		local bg = p:IsDown() and HL2_BUTTON_ACTIVE or (p:IsHovered() and HL2_BUTTON_HOVER or HL2_BUTTON)
		draw.RoundedBox(6, 0, 0, w, h, bg)
		surface.SetDrawColor(HL2_ACCENT)
		surface.DrawRect(0, 0, 3, h)
		local label = L("tabJoinTeam") or "Join Team"
		draw.SimpleText("➕ " .. label, "HLW_Squads_Button", 12, h/2, HL2_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	-- Helper to refresh create/leave button based on player's team status
	function self:RefreshCreateLeave()
		local btn = self.createLeaveButton
		if not IsValid(btn) then return end
		local inTeam = LocalPlayer().curTeam ~= nil
		if inTeam then
			btn.labelKey = "tabLeaveTeam"
			btn.iconText = "⏏"
			btn.DoClick = function()
				ix.command.Send("PTLeave")
			end
		else
			btn.labelKey = "tabCreateTeam"
			btn.iconText = "✚"
			btn.DoClick = function()
				ix.command.Send("PTCreate")
			end
		end
		actionsBar:UpdateHeight()
	end

	-- Helper to update join button visibility based on selected team and player's team status
	function self:UpdateJoinButton()
		local index = self.selectedTeam
		if index == nil then
			if IsValid(self.joinButton) then self.joinButton:SetVisible(false) end
			if IsValid(self.joinBar) then self.joinBar:SetVisible(false) end
			return
		end

		local curTeam = LocalPlayer().curTeam
		local showJoin = (curTeam == nil) -- original logic: join only if not in any team
		local bar = self.joinBar
		if not IsValid(bar) then return end
		bar:SetVisible(showJoin)
		if not showJoin then
			bar:InvalidateLayout(true)
			return
		end
		bar:MoveToFront()

		local btn = self.joinButton
		if not IsValid(btn) then return end
		btn:SetVisible(true)

		btn.DoClick = function()
			ix.command.Send("PTJoin", index)
		end

		bar:InvalidateLayout(true)
	end

	-- Initial refresh
	self:RefreshCreateLeave()

	timer.Simple(0, function()
		if IsValid(self) and IsValid(actionsBar) then
			self:RefreshCreateLeave()
			actionsBar:UpdateHeight()
			self:UpdateJoinButton()
		end
	end)

	-- Hook to keep buttons updated when team state changes
	hook.Add("OnTeamStateChanged", self, function(event, ...)
		if not IsValid(self) then return end
		local first = select(1, ...)
		if not IsValid(first) or first == LocalPlayer() then
			if event == "leave" and first == LocalPlayer() then
				self.selectedTeam = nil
				for _, pnl in pairs(self.teamSubpanels) do
					if IsValid(pnl.AssociatedButton) then
						pnl.AssociatedButton.IsSelected = false
					end
				end
			end
			self:RefreshCreateLeave()
			self:UpdateJoinButton()
		end
	end)

	function self:OnRemove()
		hook.Remove("OnTeamStateChanged", self)
	end

	-- Select last or current team
	if (self.teams[ix.gui.lastTeamMenuTab] or LocalPlayer().curTeam) then
		local lastTab = self.teams[ix.gui.lastTeamMenuTab] and ix.gui.lastTeamMenuTab or LocalPlayer().curTeam
		self:OnCategorySelected(lastTab)
	end
end

function PANEL:AddTeam(name)
	local button = self.teamButtonPanel:Add("DButton")
	button:Dock(TOP)
	button:DockMargin(8, 4, 8, 6)
	button:SetTall(36)
	button:SetText("")
	button.IsSelected = false
	button.Paint = function(p, w, h)
		local bg = p:IsDown() and HL2_BUTTON_ACTIVE or (p:IsHovered() and HL2_BUTTON_HOVER or HL2_BUTTON)
		if p.IsSelected then bg = HL2_BUTTON_ACTIVE end
		draw.RoundedBox(6, 0, 0, w, h, bg)
		local a = p.IsSelected and 255 or (p:IsHovered() and 200 or 100)
		surface.SetDrawColor(HL2_ACCENT.r, HL2_ACCENT.g, HL2_ACCENT.b, a)
		surface.DrawRect(0, 0, 3, h)
		draw.SimpleText(name, "HLW_Squads_Button", 12, h/2, HL2_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end
	button.DoClick = function()
		self.selectedTeam = name
		if self.UpdateJoinButton then self:UpdateJoinButton() end
		self:OnCategorySelected(name)
		timer.Simple(0, function()
			if IsValid(self) and self.UpdateJoinButton then self:UpdateJoinButton() end
		end)
	end
	button.DoRightClick = function()
		if ((LocalPlayer().curTeam != name or !LocalPlayer().isTeamOwner) and !LocalPlayer():IsCombine()) then return end
		local reassignMenu = DermaMenu(button)
		reassignMenu:AddOption(L("TeamReassign"), function()
			Derma_StringRequest(L("cmdPTReassign"), L("cmdReassignPTDesc"), name, function(text) ix.command.Send("PTReassign", text, name) end)
		end)
		reassignMenu:Open()
		button.Menu = reassignMenu
	end

	local panel = self.canvasPanel:Add("DScrollPanel")
	panel:SetVisible(false)
	panel:Dock(FILL)
	local vbar = panel:GetVBar()
	vbar:SetWide(8)
	vbar.Paint = function(_, w, h) surface.SetDrawColor(30,30,30,180) surface.DrawRect(0,0,w,h) end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	vbar.btnGrip.Paint = function(_, w, h) surface.SetDrawColor(HL2_ACCENT) surface.DrawRect(0,0,w,h) end

	panel.DisableScrolling = function()
		panel:GetCanvas():SetVisible(false)
		panel:GetVBar():SetVisible(false)
		panel.OnChildAdded = function() end
	end

	self.teamSubpanels[name] = panel
	button.AssociatedPanel = panel
	panel.AssociatedButton = button

	self.teamButtons[name] = button
	return button
end

function PANEL:OnCategorySelected(name)
	local panel = self.teamSubpanels[name]

	if (!IsValid(panel)) then
		return
	end

	if (!panel.bPopulated) then
		self.teams[name](panel)
		panel.bPopulated = true
	end

	if (IsValid(self.activeTeam)) then
		self.activeTeam:SetVisible(false)
	end

	panel:SetVisible(true)

	self.activeTeam = panel

	for teamName, pnl in pairs(self.teamSubpanels) do
		if IsValid(pnl.AssociatedButton) then
			pnl.AssociatedButton.IsSelected = (teamName == name)
		end
	end
	ix.gui.lastTeamMenuTab = name

	self.selectedTeam = name
	self:OnTeamSelected(name)
end

function PANEL:OnTeamSelected(index)
	self.selectedTeam = index
	self:UpdateJoinButton()
end

vgui.Register("ixTeamMenu", PANEL, "EditablePanel")

hook.Add("CreateMenuButtons", "ixTeamMenu", function(tabs)
	if (!LocalPlayer():IsCombine()) then return end
	tabs["tabProtectionTeam"] = function(container)
		container:Add("ixTeamMenu")
	end
end)

hook.Add("PopulateTeamMenu", "ixTeamMenu", function(tabs)
	if (!PLUGIN.teams or table.IsEmpty(PLUGIN.teams)) then return end

	for k, v in pairs(PLUGIN.teams) do
		tabs[k] = function(container)
			container:DisableScrolling()

			local panel = container:Add("DScrollPanel")
			panel:Dock(FILL)

			local vbar = panel:GetVBar()
			vbar:SetWide(8)
			vbar.Paint = function(_, w, h) surface.SetDrawColor(30,30,30,180) surface.DrawRect(0,0,w,h) end
			vbar.btnUp.Paint = function() end
			vbar.btnDown.Paint = function() end
			vbar.btnGrip.Paint = function(_, w, h) surface.SetDrawColor(HL2_ACCENT) surface.DrawRect(0,0,w,h) end

			local memberList = {}
			for k2, v2 in pairs(v["members"]) do
				if (v2.isTeamOwner) then
					memberList[#memberList + 1] = {
						client = v2,
						owner = 1
					}
				else
					memberList[#memberList + 1] = {
						client = v2,
						owner = 99
					}
				end
			end

			for k2, v2 in SortedPairsByMemberValue(memberList, "owner", false) do
				local client = v2.client
				if !IsValid(client) then continue end
				local character = client:GetCharacter()
				if !character then continue end

				local name = character:GetName() or "Unknown"
				local class = ix.class.Get(character:GetClass())
				local icon = class and istable(class) and class.icon

				local row = panel:Add("DPanel")
				row:Dock(TOP)
				row:DockMargin(8, 6, 8, 0)
				row:SetTall(40)
				row.Paint = function(_, w, h)
					local c = v2.client.isTeamOwner and HL2_GOOD or HL2_NEUTRAL
					draw.RoundedBox(6, 0, 0, w, h, HL2_BUTTON)
					surface.SetDrawColor(c)
					surface.DrawRect(0, 0, 3, h)
					surface.SetDrawColor(HL2_BORDER)
					surface.DrawOutlinedRect(0, 0, w, h, 1)
				end

				if icon then
					local img = row:Add("DImage")
					img:SetMaterial(icon)
					img:SetSize(18, 18)
					img:SetPos(10, 11)
				end

				local btn = row:Add("DButton")
				btn:Dock(FILL)
				btn:DockMargin(icon and 40 or 12, 6, 8, 6)
				btn:SetText("")
				btn.Paint = function(_, w, h)
					draw.SimpleText(name, "HLW_Squads_Button", 6, h/2, HL2_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				end
				btn.DoRightClick = function()
					if (!LocalPlayer():IsCombine()) then
						if (!LocalPlayer().isTeamOwner or LocalPlayer().curTeam != k) then return end
					end

					local interactMenu = DermaMenu(btn)
					local member = interactMenu:AddOption(name)
					member:SetContentAlignment(5)
					member.Paint = function() end

					local spacer = interactMenu:AddSpacer()
					spacer.Paint = function(_, w, h)
						surface.SetDrawColor(Color(255,255,255,100))
						surface.DrawRect(0, 0, w, h)
					end

					interactMenu:AddOption(L("TeamTransferOwner"), function()
						ix.command.Send("PTLead", name)
					end):SetIcon("icon16/award_star_gold_1.png")

					interactMenu:AddOption(L("TeamKickMember"), function()
						ix.command.Send("PTKick", name)
					end):SetIcon("icon16/cross.png")

					interactMenu:Open()
					btn.Menu = interactMenu
				end
			end
		end
	end
end)