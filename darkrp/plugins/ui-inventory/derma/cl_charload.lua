local padding = ScreenScale(32)

local errorModel = "models/error.mdl"
local PANEL = {}

AccessorFunc(PANEL, "animationTime", "AnimationTime", FORCE_NUMBER)

local function SetCharacter(self, character)
	self.character = character

	if (character) then
		self:SetModel(character:GetModel())
		self:SetSkin(character:GetData("skin", 0))

		for i = 0, (self:GetNumBodyGroups() - 1) do
			self:SetBodygroup(i, 0)
		end

		local bodygroups = character:GetData("groups", nil)

		if (istable(bodygroups)) then
			for k, v in pairs(bodygroups) do
				self:SetBodygroup(k, v)
			end
		end
	else
		self:SetModel(errorModel)
	end
end

local function GetCharacter(self)
	return self.character
end

function PANEL:Init()
	self.activeCharacter = ClientsideModel(errorModel)
	self.activeCharacter:SetNoDraw(true)
	self.activeCharacter.SetCharacter = SetCharacter
	self.activeCharacter.GetCharacter = GetCharacter

	self.lastCharacter = ClientsideModel(errorModel)
	self.lastCharacter:SetNoDraw(true)
	self.lastCharacter.SetCharacter = SetCharacter
	self.lastCharacter.GetCharacter = GetCharacter

	self.animationTime = 0.5

	self.shadeY = 0
	self.shadeHeight = 0

	self.cameraPosition = Vector(75, 5, 50)
	self.cameraAngle = Angle(0, 180, 0)
	self.lastPaint = 0
end

function PANEL:ResetSequence(model, lastModel)
	local sequence = model:LookupSequence("idle_unarmed")

	if (sequence <= 0) then
		sequence = model:SelectWeightedSequence(ACT_IDLE)
	end

	if (sequence > 0) then
		model:ResetSequence(sequence)
	else
		local found = false

		for _, v in ipairs(model:GetSequenceList()) do
			if ((v:lower():find("idle") or v:lower():find("fly")) and v != "idlenoise") then
				model:ResetSequence(v)
				found = true

				break
			end
		end

		if (!found) then
			model:ResetSequence(4)
		end
	end

	model:SetIK(false)

	-- copy cycle if we can to avoid a jarring transition from resetting the sequence
	if (lastModel) then
		model:SetCycle(lastModel:GetCycle())
	end
end

function PANEL:RunAnimation(model)
	model:FrameAdvance((RealTime() - self.lastPaint) * 0.5)
end

function PANEL:LayoutEntity(model)
	model:SetIK(false)

	self:RunAnimation(model)
end

function PANEL:SetActiveCharacter(character)
	self.shadeY = self:GetTall()
	self.shadeHeight = self:GetTall()

	-- set character immediately if we're an error (something isn't selected yet)
	if (self.activeCharacter:GetModel() == errorModel) then
		self.activeCharacter:SetCharacter(character)
		self:ResetSequence(self.activeCharacter)

		return
	end

	-- if the animation is already playing, we update its parameters so we can avoid restarting
	local shade = self:GetTweenAnimation(1)
	local shadeHide = self:GetTweenAnimation(2)

	if (shade) then
		shade.newCharacter = character
		return
	elseif (shadeHide) then
		shadeHide.queuedCharacter = character
		return
	end

	self.lastCharacter:SetCharacter(self.activeCharacter:GetCharacter())
	self:ResetSequence(self.lastCharacter, self.activeCharacter)

	shade = self:CreateAnimation(self.animationTime * 0.5, {
		index = 1,
		target = {
			shadeY = 0,
			shadeHeight = self:GetTall()
		},
		easing = "linear",

		OnComplete = function(shadeAnimation, shadePanel)
			shadePanel.activeCharacter:SetCharacter(shadeAnimation.newCharacter)
			shadePanel:ResetSequence(shadePanel.activeCharacter)

			shadePanel:CreateAnimation(shadePanel.animationTime, {
				index = 2,
				target = {shadeHeight = 0},
				easing = "outQuint",

				OnComplete = function(animation, panel)
					if (animation.queuedCharacter) then
						panel:SetActiveCharacter(animation.queuedCharacter)
					else
						panel.lastCharacter:SetCharacter(nil)
					end
				end
			})
		end
	})

	shade.newCharacter = character
end

function PANEL:Paint(width, height)
	local x, y = self:LocalToScreen(0, 0)
	local bTransition = self.lastCharacter:GetModel() != errorModel
	local modelFOV = 45

	cam.Start3D(self.cameraPosition, self.cameraAngle, modelFOV, x, y, width, height)
		render.SuppressEngineLighting(true)
		render.SetLightingOrigin(self.activeCharacter:GetPos())

		-- setup lighting
		render.SetModelLighting(0, 1.5, 1.5, 1.5)

		for i = 1, 4 do
			render.SetModelLighting(i, 0.4, 0.4, 0.4)
		end

		render.SetModelLighting(5, 0.04, 0.04, 0.04)

		-- clip anything out of bounds
		local curparent = self
		local rightx = self:GetWide()
		local leftx = 0
		local topy = 0
		local bottomy = self:GetTall()
		local previous = curparent

		while (curparent:GetParent() != nil) do
			local lastX, lastY = previous:GetPos()
			curparent = curparent:GetParent()

			topy = math.Max(lastY, topy + lastY)
			leftx = math.Max(lastX, leftx + lastX)
			bottomy = math.Min(lastY + previous:GetTall(), bottomy + lastY)
			rightx = math.Min(lastX + previous:GetWide(), rightx + lastX)

			previous = curparent
		end

		ix.util.ResetStencilValues()
		render.SetStencilEnable(true)
			render.SetStencilWriteMask(30)
			render.SetStencilTestMask(30)
			render.SetStencilReferenceValue(31)

			render.SetStencilCompareFunction(STENCIL_ALWAYS)
			render.SetStencilPassOperation(STENCIL_REPLACE)
			render.SetStencilFailOperation(STENCIL_KEEP)
			render.SetStencilZFailOperation(STENCIL_KEEP)

			self:LayoutEntity(self.activeCharacter)

			if (bTransition) then
				-- only need to layout while it's used
				self:LayoutEntity(self.lastCharacter)

				render.SetScissorRect(leftx, topy, rightx, bottomy - (self:GetTall() - self.shadeHeight), true)
				self.lastCharacter:DrawModel()

				render.SetScissorRect(leftx, topy + self.shadeHeight, rightx, bottomy, true)
				self.activeCharacter:DrawModel()

				render.SetScissorRect(leftx, topy, rightx, bottomy, true)
			else
				self.activeCharacter:DrawModel()
			end

			render.SetStencilCompareFunction(STENCIL_EQUAL)
			render.SetStencilPassOperation(STENCIL_KEEP)

			cam.Start2D()
				-- derma.SkinFunc("PaintCharacterTransitionOverlay", self, 0, self.shadeY, width, self.shadeHeight)
			cam.End2D()
		render.SetStencilEnable(false)

		render.SetScissorRect(0, 0, 0, 0, false)
		render.SuppressEngineLighting(false)
	cam.End3D()

	self.lastPaint = RealTime()
end

function PANEL:OnRemove()
	self.lastCharacter:Remove()
	self.activeCharacter:Remove()
end

vgui.Register("ixCharMenuCarousel", PANEL, "Panel")

-- character load panel
PANEL = {}

AccessorFunc(PANEL, "animationTime", "AnimationTime", FORCE_NUMBER)
AccessorFunc(PANEL, "backgroundFraction", "BackgroundFraction", FORCE_NUMBER)

local gradientLeft = surface.GetTextureID("vgui/gradient-l")

function PANEL:Init()
	self:SetPadding(0)

	local parent = self:GetParent()
	local padding = self:GetPadding()
	local halfWidth = parent:GetWide() * 0.5 - (padding * 2)
	local halfHeight = parent:GetTall() * 0.5 - (padding * 2)
	local modelFOV = (ScrW() > ScrH() * 1.8) and 102 or 78

	self.animationTime = 1
	self.backgroundFraction = 1

	-- main panel
	self.panel = self:AddSubpanel("main")
	self.panel:SetTitle(nil)
	self.panel.OnSetActive = function()
		self:CreateAnimation(self.animationTime, {
			index = 2,
			target = {backgroundFraction = 1},
			easing = "outQuint",
		})
	end

	-- character button list
	local leftPadding = ScreenScale(32)
	local controlList = self.panel:Add("Panel")
	controlList:Dock(FILL)
	controlList:SetWide(ScrW())
	controlList:SetZPos(1000000)
	controlList:DockMargin(leftPadding * 2, leftPadding * 2, leftPadding * 2, leftPadding * 1.5)
	controlList.Paint = function(this, w, h)
		-- ix.util.DrawBlur(this)

		-- local alpha = ix.gui.characterMenu.mainPanel.currentDimAmount / 255

		-- surface.SetDrawColor(ColorAlpha(color_black, 100 * alpha))
		-- surface.DrawRect(0, 0, w, h - 20)
	end

	local infoButtons = controlList:Add("Panel")
	infoButtons:Dock(BOTTOM)
	infoButtons:SetTall(75)

	local back = self.panel:Add("ixMenuButton2")
	back:SetFont("interval_ui.Medium")
	back:SetContentAlignment(5)
	back:SetText("НАЗАД В ГЛАВНОЕ МЕНЮ")
	back:SetZPos(1000000)
	back:SizeToContents()
	back:Center()
	back.DoClick = function()
		self:SlideDown(0)
		parent.mainPanel:Undim()
	end

	local xPos, yPos = back:GetPos()
	back:SetPos(xPos, ScrH() - 100)

	self.charList = controlList:Add("DHorizontalScroller")
	self.charList:Dock(FILL)
	self.charList:SetOverlap(-10)

	self.characterList = controlList:Add("ixCharMenuButtonList")
	self.characterList.buttons = {}
	self.characterList:SetVisible(false)
	self.characterList:Dock(FILL)

	-- right-hand side with carousel and buttons
	local infoPanel = self.panel:Add("Panel")
	infoPanel:Dock(FILL)

	-- self.topBar = controlList:Add("ixCharMenuButtonList")
	-- self.topBar:SetTall(60)
	-- self.topBar:Dock(TOP)
	-- self.topBar.Paint = function(this, w, h)
	-- 	surface.SetDrawColor(Color(74, 165, 218))
	-- 	surface.DrawRect(0, 0, w, h)

	-- 	ix.util.DrawText(Schema.name, 20, h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, "ixBigFont")
	-- end

	-- local continueButton = controlList:Add("ixMenuButton2")
	-- continueButton:Dock(TOP)
	-- continueButton:SetText("Choose selected")
	-- continueButton:SetContentAlignment(4)
	-- continueButton:SetTextColor(Color(189, 241, 155))
	-- continueButton:SizeToContents()
	-- continueButton.DoClick = function()
	-- 	self:SlideDown(self.animationTime, function()
	-- 		net.Start("ixCharacterChoose")
	-- 			net.WriteUInt(self.character:GetID(), 32)
	-- 		net.SendToServer()
	-- 	end, true)
	-- end

	-- local deleteButton = controlList:Add("ixMenuButton2")
	-- deleteButton:Dock(TOP)
	-- deleteButton:SetText("Delete selected")
	-- deleteButton:SetTextColor(Color(173, 53, 53))
	-- deleteButton:SetContentAlignment(4)
	-- deleteButton:SizeToContents()
	-- deleteButton.DoClick = function()
	-- 	self:SetActiveSubpanel("delete")
	-- end

	self.carousel = infoPanel:Add("ixCharMenuCarousel")
	self.carousel:SetVisible(false)
	self.carousel:Dock(FILL)

	-- character deletion panel
	self.delete = self:AddSubpanel("delete")
	self.delete:SetTitle(nil)
	self.delete.OnSetActive = function()
		self.deleteModel:SetModel(self.character:GetModel())
		self:CreateAnimation(self.animationTime, {
			index = 2,
			target = {backgroundFraction = 0},
			easing = "outQuint"
		})
	end
	self.delete.Paint = function(this, w, h)
		surface.SetDrawColor(color_black)
		surface.DrawRect(0, 0, w, h)
	end

	local deleteInfo = self.delete:Add("Panel")
	deleteInfo:SetSize(parent:GetWide() * 0.5, parent:GetTall())
	deleteInfo:Dock(LEFT)

	local deleteReturn = deleteInfo:Add("ixMenuButton2")
	deleteReturn:Dock(BOTTOM)
	deleteReturn:SetText("no")
	deleteReturn:SizeToContents()
	deleteReturn.DoClick = function()
		self:SetActiveSubpanel("main")
	end

	local deleteConfirm = self.delete:Add("ixMenuButton2")
	deleteConfirm:Dock(BOTTOM)
	deleteConfirm:SetText("yes")
	deleteConfirm:SetContentAlignment(6)
	deleteConfirm:SizeToContents()
	deleteConfirm.DoClick = function()
		local id = self.character:GetID()

		parent:ShowNotice(1, L("deleteComplete", self.character:GetName()))
		self:Populate(id)
		self:SetActiveSubpanel("main")

		net.Start("ixCharacterDelete")
			net.WriteUInt(id, 32)
		net.SendToServer()
	end

	self.deleteModel = deleteInfo:Add("ixModelPanel")
	self.deleteModel:Dock(FILL)
	self.deleteModel:SetModel(errorModel)
	self.deleteModel:SetFOV(modelFOV)
	self.deleteModel.PaintModel = self.deleteModel.Paint

	local deleteNag = self.delete:Add("Panel")
	deleteNag:SetTall(parent:GetTall() * 0.5)
	deleteNag:Dock(BOTTOM)

	local deleteTitle = deleteNag:Add("DLabel")
	deleteTitle:SetFont("ixBigFont")
	deleteTitle:SetText(L("areYouSure"):utf8upper())
	deleteTitle:SetTextColor(ix.config.Get("color"))
	deleteTitle:SizeToContents()
	deleteTitle:Dock(TOP)

	local deleteText = deleteNag:Add("DLabel")
	deleteText:SetFont("ixMediumFont")
	deleteText:SetText(L("deleteConfirm"))
	deleteText:SetTextColor(color_white)
	deleteText:SetContentAlignment(7)
	deleteText:Dock(FILL)

	-- finalize setup
	self:SetActiveSubpanel("main", 0)
end

function PANEL:OnCharacterDeleted(character)
	if (self.bActive and #ix.characters == 0) then
		self:SlideDown(0)
	end
end

function PANEL:Populate(ignoreID)
	self.characterList:Clear()
	self.charList:Clear()
	self.characterList.buttons = {}

	local bSelected

	-- loop backwards to preserve order since we're docking to the bottom
	for i = 1, #ix.characters do
		local id = ix.characters[i]
		local character = ix.char.loaded[id]

		if (!character or character:GetID() == ignoreID) then
			continue
		end

		local index = character:GetFaction()
		local faction = ix.faction.indices[index]
		local color = faction and faction.color or color_white

		local button = self.characterList:Add("ixMenuSelectionButton2")
		button:SetBackgroundColor(color_black)
		button:SetText(character:GetName())
		button:SetButtonList(self.characterList.buttons)
		button.character = character
		button.OnSelected = function(panel)
			self:OnCharacterButtonSelected(panel)
		end
		button:Dock(LEFT)

		-- local button2 = self.charList:Add("DButton")
		-- button2:Dock(LEFT)

		local button2 = self.charList:Add("DButton")
		-- button2:SetBackgroundColor(v.color or color_white)
		button2:SetText("")
		button2:Dock(LEFT)
		button2:SetFont("interval_ui.Medium")
		button2:DockMargin(4, 4, 4, 4)
		button2:SetWide(ScrW() * 0.19)
		-- button:SetButtonList(self.factionButtons)
		button2.Paint = function(this, w, h)
			-- if (!ix.option.Get("cheapBlur", false)) then
			-- 	surface.SetDrawColor(0, 0, 0, 150)
			-- 	surface.DrawTexturedRect(0, 0, w, h)
			-- 	ix.util.DrawBlur(this, 15, nil, 200)
			-- end
			local alpha = ix.gui.characterMenu.mainPanel.currentDimAmount / 255

			local color = ix.faction.HasWhitelist(character:GetFaction()) and ix.faction.Get(character:GetFaction()).color or Color(44, 44, 44)

			ix.util.DrawBlur(this, 8)
	
			surface.SetDrawColor(ColorAlpha(color, 25 * alpha))
			surface.DrawRect(0, 0, w, h - 20)

			surface.SetDrawColor(ColorAlpha(color, 100 * alpha))
			surface.DrawOutlinedRect(0, 0, w, h - 20, 2)

			-- Draw logo
			if ix.faction.Get(character:GetFaction()).logo then
				surface.SetDrawColor(ColorAlpha(color_white, 5 * alpha))
				surface.SetMaterial(ix.faction.Get(character:GetFaction()).logo)
				surface.DrawTexturedRect(0, 140, w, 400 - 40)
			end

			-- ix.util.DrawText(v.name:utf8upper(), w * 0.5, h - 65, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "SCP.Medium")
		end
		button2.PaintOver = function(this, w, h)
			ix.util.DrawText(character:GetName(), w * 0.5, 40, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Medium")
			ix.util.DrawText(ix.faction.Get(character:GetFaction()) and ix.faction.Get(character:GetFaction()).name or "Undefined faction", w * 0.5, 75, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Small")
		end
		button2.DoClick = function(panel)
			local faction = ix.faction.indices[panel.faction]
			local models = faction:GetModels(LocalPlayer())
		end

		self.charList:AddPanel(button2)

		local mdlPanel = button2:Add("Palomino.CreateCharacter.Model")
		mdlPanel:Dock(FILL)
		mdlPanel:DockMargin(0, 0, 0, 25)
		mdlPanel:SetLookAt(Vector(0, 2, 36))
		mdlPanel:SetFOV(5)
		mdlPanel.sequence = "pose_standing_01"
		mdlPanel.PaintModel = mdlPanel.Paint

		if character:GetModel() then
			mdlPanel:SetModel(character:GetModel())
		else
			mdlPanel:SetModel(errorModel)
		end
		
		if mdlPanel.Entity and IsValid(mdlPanel.Entity) then
			mdlPanel.Entity:ResetSequence(1)
		end
		
		mdlPanel.PaintOver = function(this, w, h)
		end
		
		-- if not ix.faction.HasWhitelist(v.index) then
		-- 	mdlPanel.overlayColor = Color(48, 45, 45)
		-- else
		-- 	mdlPanel.overlayColor = ColorAlpha(ix.faction.Get(v.index).overlayMenuColor or ix.faction.Get(v.index).color, 255)
		-- end

		local phantom = mdlPanel:Add("DButton")
		phantom:Dock(FILL)
		phantom:SetText("")
		phantom:TDLib():ClearPaint()
			:On("DoClick", function(this)
				net.Start("ixCharacterChoose")
					net.WriteUInt(character:GetID(), 32)
				net.SendToServer()
			end)

		local banned = character:GetData("banned")
		if banned then
			local deleteButton = phantom:Add("ixMenuButton2")
			deleteButton:Dock(BOTTOM)
			deleteButton:SetText("Удалить")
			deleteButton:SetTextColor(Color(255, 51, 51))
			deleteButton:SetContentAlignment(5)
			deleteButton:SizeToContents()
			deleteButton.Paint = function(this, w, h)
				surface.SetDrawColor(Color(25, 25, 25))
				surface.DrawRect(0, 0, w, h)
			end
			deleteButton.DoClick = function()
				self.carousel:SetActiveCharacter(character)
				self.character = character

				self:SetActiveSubpanel("delete")
			end
		end

		-- select currently loaded character if available
		local localCharacter = LocalPlayer().GetCharacter and LocalPlayer():GetCharacter()

		if (localCharacter and character:GetID() == localCharacter:GetID()) then
			button2:SetSelected(true)
			self.characterList:ScrollToChild(button2)

			bSelected = true
		end
	end

	self.characterList:SizeToContents()
end

function PANEL:OnSlideUp()
	self.bActive = true
	self:Populate()
end

function PANEL:OnSlideDown()
	self.bActive = false
end

function PANEL:OnCharacterButtonSelected(panel)
	self.carousel:SetActiveCharacter(panel.character)
	self.character = panel.character
end

function PANEL:Paint(width, height)
	-- derma.SkinFunc("PaintCharacterLoadBackground", self, width, height)
end

vgui.Register("ixCharMenuLoadNew", PANEL, "ixCharMenuPanel")

if (IsValid(ix.gui.characterMenu)) then
	ix.gui.characterMenu:Remove()

	--TODO: REMOVE ME
	ix.gui.characterMenu = vgui.Create("ixCharMenu")
end