local PLUGIN = PLUGIN or ix.plugin.Get("ui-inventory")
local padding = ScreenScale(32)

-- create character panel
DEFINE_BASECLASS("ixCharMenuPanel")
local PANEL = {}

surface.CreateFont("ixMonoBack", {
	font = "Consolas",
	size = 90,
	extended = true,
	weight = 800
})

surface.CreateFont("ixMonoTab", {
	font = "Consolas",
	size = 40,
	extended = true,
	weight = 800
})

local gradientLeft = surface.GetTextureID("vgui/gradient-l")
local default_item_icon = ix.util.GetMaterial("interval_ui/test_icon.png", "smooth mips")

local padding = ScreenScale(32)
function PANEL:Init()
	local parent = self:GetParent()
	local halfWidth = parent:GetWide() * 0.5 - (padding * 2)
	local halfHeight = parent:GetTall() * 0.5 - (padding * 2)
	local modelFOV = (ScrW() > ScrH() * 1.8) and 100 or 78

	self:ResetPayload(true)
	self:SetPadding(0)

	self.factionButtons = {}
	self.repopulatePanels = {}
	self.GetStartPoints = 100

	-- faction selection subpanel
	self.factionPanel = self:AddSubpanel("faction", true)
	self.factionPanel:SetTitle(nil)
	self.factionPanel.OnSetActive = function()
		-- if we only have one faction, we are always selecting that one so we can skip to the description section
		if (#self.factionButtons == 1) then
			self:SetActiveSubpanel("description", 0)
			-- self:SetActiveSubpanel("attributes", 0)
		end
	end

	self.currentAlpha = 255

	local infoButtons = self.factionPanel:Add("Panel")
	infoButtons:Dock(BOTTOM)
	infoButtons:DockMargin(0, 0, 0, 100)
	infoButtons:SetTall(50)
	-- button list
	self.mainButtonList = self.factionPanel:Add("DPanel")
	self.mainButtonList:SetWide(ScrW())
	self.mainButtonList:DockMargin(padding * 2, padding * 2, padding * 2, padding * 1)
	self.mainButtonList:Dock(FILL)
	self.mainButtonList:SetZPos(10000)
	self.mainButtonList.Paint = function(this, w, h)
		-- ix.util.DrawBlur(this)

		-- local alpha = ix.gui.characterMenu.mainPanel.currentDimAmount / 255

		-- surface.SetDrawColor(ColorAlpha(color_black, 100 * alpha))
		-- surface.DrawRect(0, 0, w, h - 20)
	end


	
	-- self.topBar = self.mainButtonList:Add("ixCharMenuButtonList")
	-- self.topBar:SetTall(60)
	-- self.topBar:Dock(TOP)
	-- self.topBar.Paint = function(this, w, h)
	-- 	surface.SetDrawColor(Color(74, 165, 218))
	-- 	surface.DrawRect(0, 0, w, h)

	-- 	ix.util.DrawText(Schema.name, 20, h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, "ixBigFont")
	-- end

	local modelList = self.mainButtonList:Add("Panel")
	modelList:SetVisible(false)
	modelList:Dock(FILL)

	self.factionModel = modelList:Add("ixModelPanel")
	self.factionModel:Dock(FILL)
	self.factionModel:DockMargin(0, padding, 0, 0)
	self.factionModel:SetModel("models/error.mdl")
	self.factionModel:SetLookAt(Vector(0, 2, 59))
	self.factionModel:SetFOV(32)
	self.factionModel:SetVisible(false)
	self.factionModel.PaintModel = self.factionModel.Paint
	-- self.factionModel.Entity:ResetSequence(5)
	self.factionModel.PaintOver = function(this, w, h)

		-- local rectW, rectH = 600, 250
		-- local x = w / 2 - rectW / 2
		-- local y = h / 2 - rectH / 2

		-- surface.SetDrawColor(Color(20, 20, 20, 91))
		-- surface.DrawRect(x - 50, h - rectH + 25, rectW, rectH)

		-- surface.SetDrawColor(Color(5, 5, 5, 129))
		-- surface.DrawOutlinedRect(x - 50, h - rectH + 25, rectW, rectH, 6)

		-- ix.util.DrawText("FACTION", x + (rectW / 2) - 55, h - rectH + 120, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "ixMonoTab")

		-- if self.payload.faction then
		-- 	ix.util.DrawText(ix.faction.Get(self.payload.faction).name, x + (rectW / 2) - 55, h - rectH + 170, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "ixMonoTab")
		-- end

		-- ix.util.DrawBlur(this)

		-- local alpha = ix.gui.characterMenu.mainPanel.currentDimAmount / 255

		-- surface.SetDrawColor(ColorAlpha(color_black, 100 * alpha))
		-- surface.DrawRect(0, 0, w, h - 20)
	end

	self.factionButtonsPanel = self.mainButtonList:Add("DHorizontalScroller")
	self.factionButtonsPanel:SetTall(ScrH() - padding * 2 - 26)
	self.factionButtonsPanel:Dock(FILL)

	local factionBack = infoButtons:Add("ixMenuButton2")
	factionBack:SetFont("interval_ui.Medium")
	factionBack:SetContentAlignment(5)
	factionBack:SetText("НАЗАД В ГЛАВНОЕ МЕНЮ")
	factionBack:Dock(LEFT)
	factionBack:DockMargin(200, 0, 0, 0)
	factionBack:SizeToContents()
	factionBack.DoClick = function()
		self.progress:DecrementProgress()

		self:SetActiveSubpanel("faction", 0)
		self:SlideDown(0)

		parent.mainPanel:Undim()
	end

	local proceed = infoButtons:Add("ixMenuButton2")
	proceed:SetText("ПОДТВЕРДИТЬ ВЫБОР")
	proceed:SetFont("interval_ui.Medium")
	proceed:SetContentAlignment(6)
	proceed:DockMargin(0, 0, 230, 0)
	proceed:Dock(RIGHT)
	proceed:SizeToContents()
	proceed.DoClick = function()
		self.progress:IncrementProgress()

		self:Populate()
		self:SetActiveSubpanel("description")
	end

	---------------------------------------------------------------------------------------------------------------
	-- character customization subpanel
	self.description = self:AddSubpanel("description")
	self.description:SetTitle(nil)
	self.description.Paint = function(this,w,h)
		ix.util.DrawText("СОЗДАНИЕ ПЕРСОНАЖА", 70, 55, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Large")
		ix.util.DrawText("СОЗДАНИЕ ПЕРСОНАЖА", 70, 55, ix.config.Get("color"), TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Large.blur")
	end

	self.descriptionPanel = self.description:Add("DScrollPanel")
	self.descriptionPanel:SetWide(halfWidth + padding * 2)
	self.descriptionPanel:SetSize(halfWidth, halfHeight *.65)
	self.descriptionPanel:DockMargin(70, 135, 50, 110)
	self.descriptionPanel:Dock(LEFT)
	self.descriptionPanel.Paint = function(this,w,h)
		--draw.RoundedBox(0,0,0,w,h,Color(255,0,0))
	end

	local vBar = self.descriptionPanel:GetVBar()
	vBar:SetWide(0)
	
	local descriptionModelList = self.description:Add("Panel")
	descriptionModelList:Dock(FILL)
	descriptionModelList:SetSize(halfWidth, halfHeight)
	descriptionModelList.Paint = function(this,w,h)
	end

	self.descriptionModel = descriptionModelList:Add("Palomino.CreateCharacter.Model")
	self.descriptionModel:Dock(FILL)
	self.descriptionModel:DockMargin(0, 0, 150, 0)
	self.descriptionModel:SetWide(halfWidth)
	self.descriptionModel:SetModel(self.factionModel:GetModel())
	self.descriptionModel:SetFOV(modelFOV - 72)
--    function icon:LayoutEntity( Entity ) return end 
	self.descriptionModel.PaintModel = self.descriptionModel.Paint

	local descriptionBack = self.description:Add("ixMenuButton2")
	descriptionBack:SetText("return")
	descriptionBack:SetFont("interval_ui.Medium")
	descriptionBack:SetContentAlignment(4)
	descriptionBack:SizeToContents()
	descriptionBack:SetPos(20, ScrH() - 65)
	descriptionBack.DoClick = function()
		self.progress:DecrementProgress()

		if (#self.factionButtons == 1) then
			factionBack:DoClick()
		else
			self:SetActiveSubpanel("faction")
		end
	end

	local descriptionProceed = self.description:Add("ixMenuButton2")
	descriptionProceed:SetText("ПРОДОЛЖИТЬ")
	descriptionProceed:SetFont("interval_ui.Medium")
	descriptionProceed:SetContentAlignment(6)
	descriptionProceed:SetPos(ScrW() - 305, ScrH() - 70)
	descriptionProceed:SizeToContents()
	descriptionProceed.DoClick = function()
		-- if (self:VerifyProgression("description")) then
			-- self:SendPayload()
				
			-- self.progress:IncrementProgress()

			-- if IsValid(self.descriptionModelItemsChar) then
				-- self.descriptionModelItemsChar:Clear()
			-- end
		-- end


		self:SetActiveSubpanel("attributes")
		self.progress:IncrementProgress()
	end

	-- attributes subpanel
	self.attributes = self:AddSubpanel("attributes")
	self.attributes:SetTitle(nil)
	self.attributes.Paint = function(this,w,h)
		ix.util.DrawText("СОЗДАНИЕ ПЕРСОНАЖА", 70, 55, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Large")
		ix.util.DrawText("СОЗДАНИЕ ПЕРСОНАЖА", 70, 55, ix.config.Get("color"), TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.Large.blur")
	end

	self.attributesPanel = self.attributes:Add("DScrollPanel")
	self.attributesPanel:SetWide(halfWidth + padding * 2)
	self.attributesPanel:SetSize(halfWidth, halfHeight *.65)
	self.attributesPanel:DockMargin(70, 135, 50, 90)
	self.attributesPanel:Dock(LEFT)
	self.attributesPanel.Paint = function(this, w, h)
		-- if (!ix.option.Get("cheapBlur", false)) then
		-- 	surface.SetDrawColor(0, 0, 0, 150)
		-- 	surface.DrawTexturedRect(0, 0, w, h)
		-- 	ix.util.DrawBlur(this, 15, nil, 200)
		-- end

		surface.SetDrawColor(Color(5, 5, 5, 204))
		surface.DrawRect(0, 0, w, h)
	end
	self.attributesPanel.Paint = function(this, w, h)
		-- ix.util.DrawBlur(this)

		-- local alpha = ix.gui.characterMenu.mainPanel.currentDimAmount / 255

		-- surface.SetDrawColor(ColorAlpha(color_black, 100 * alpha))
		-- surface.DrawRect(0, 0, w, h - 20)
	end

	local vBar = self.attributesPanel:GetVBar()
	vBar:SetWide(0)

	local attributesModelList = self.attributes:Add("Panel")
	attributesModelList:Dock(FILL)
	attributesModelList:SetSize(halfWidth, halfHeight)

	self.attributesModel = attributesModelList:Add("ixModelPanel")
	self.attributesModel = attributesModelList:Add("Palomino.CreateCharacter.Model")
	self.attributesModel:Dock(FILL)
	self.attributesModel:DockMargin(0, 0, 50, 0)
	self.attributesModel:SetLookAt(Vector(0, 2, 36))
	self.attributesModel:SetFOV(6)
	self.attributesModel.sequence = "pose_standing_01"
	self.attributesModel.PaintModel = self.attributesModel.Paint
	self.attributesModel:SetModel(self.factionModel:GetModel())
	self.attributesModel.Entity:ResetSequence(1)
	self.attributesModel.PaintOver = function(this, w, h)
	end
	self.attributesModel.LayoutEntity = function(this, eEntity )
		if not this.sequence then
			if this:GetParent()._bCreated then
				eEntity:SetSequence( eEntity:LookupSequence( "pose_standing_04" ) )
			else
				eEntity:SetSequence( eEntity:LookupSequence( Sequences[ this._nSequence ] ) )
			end
		else
			eEntity:SetSequence(eEntity:LookupSequence(this.sequence))
		end
	
		if not this.Entity:LookupBone( "ValveBiped.Bip01_Head1" ) then return end
		if not this.Entity:LookupBone( "ValveBiped.Bip01_Spine" ) then return end

		local vHeadPos = this.Entity:GetBonePosition( this.Entity:LookupBone( "ValveBiped.Bip01_Head1" ) )
		local vSpinePos = this.Entity:GetBonePosition( this.Entity:LookupBone( "ValveBiped.Bip01_Spine" ) )
		this:SetLookAt( vSpinePos - Vector( 0, 0, -8 ) )
		this:SetCamPos( vSpinePos - Vector( -90 * 4, -50 * 4, 0 ) )
		this.Entity:SetEyeTarget( vHeadPos + Vector( 16, 1, 0 ) )
	end


	-- self.attributesModelHeight = self.attributesPanel:Add("Panel")
	-- self.attributesModelHeight:Dock(TOP)
	-- self.attributesModelHeight:SetTall(halfHeight * .17)
	-- self.attributesModelHeight.Paint = function(this,w,h)
	-- 	draw.DrawText("РОСТ ПЕРСОНАЖА", "ixMenuButtonLabelFont", w / 2, 0, Color(255, 255, 255), TEXT_ALIGN_CENTER)
	-- end

	-- local CharHeightNum = {
	-- 	"160",
	-- 	"165",
	-- 	"170",
	-- 	"175", -- STANDART https://ru.wikipedia.org/wiki/Рост_человека#Средний_рост_человека_в_России (fuck women, only men)
	-- 	"180",
	-- 	"185",
	-- 	"190",
	-- }

	-- self.attributesModelComboHeight = self.attributesModelHeight:Add("DComboBox")
	-- self.attributesModelComboHeight:Dock(BOTTOM)
	-- self.attributesModelComboHeight:SetTextColor(color_white)
	-- self.attributesModelComboHeight:SetValue( "175" )
	-- self.attributesModelComboHeight:SetTextColor( Color( 20, 20, 20) )
	-- self.attributesModelComboHeight.Paint = function(this,w,h)
	-- 	draw.RoundedBox(0,0,0,w,h, Color(20, 20, 20))
	-- 	draw.DrawText(this:GetSelected() or "175", "ixMenuButtonLabelFont", w / 2, -2, Color(255, 255, 255), TEXT_ALIGN_CENTER)
	-- end

	-- for _, v in ipairs(CharHeightNum) do
	-- 	self.attributesModelComboHeight:AddChoice(v)
	-- end

	-- self.attributesModelComboHeight.OnSelect = function( this, index, value )
	-- 	self.CHARHeightChoice = index
	-- end

	self.attributesModelItems = self.attributesPanel:Add("Panel")
	self.attributesModelItems:Dock(TOP)
	self.attributesModelItems:SetTall(halfHeight * 1.65)
	self.attributesModelItems.Paint = function(this, w, h)
		draw.DrawText("// НАЧАЛЬНЫЕ ПРЕДМЕТЫ", "interval_ui.Medium", 3, h * .01, Color(255, 255, 255), TEXT_ALIGN_LEFT)
		draw.DrawText("КОЛ-ВО ОЧКОВ: "..(self.GetStartPoints or 0), "interval_ui.Small", w - 10, 10, Color(255, 255, 255), TEXT_ALIGN_RIGHT)
	end

	self.attributesModelItemsFull = self.attributesModelItems:Add("DListView")
	self.attributesModelItemsFull:Dock(TOP)
	self.attributesModelItemsFull:SetMultiSelect( false )
	self.attributesModelItemsFull:AddColumn( "Название предмета" ).Header:SetTextColor(Color(25, 25, 25))
	self.attributesModelItemsFull:AddColumn( "Цена" ).Header:SetTextColor(Color(25, 25, 25))
	self.attributesModelItemsFull:SetDataHeight(45)
	self.attributesModelItemsFull:SetHeaderHeight(0)
	self.attributesModelItemsFull:SetTall(halfHeight * .7)
	self.attributesModelItemsFull:DockMargin(0, 50, 0, 10)

	self.attributesModelItemsFull.Paint = function(this,w,h)

		for _, FORFUCKSAKE in pairs(this:GetLines()) do -- я мать гарри ебал в рот, вы понимаете? Я блять весь КЛ сайд пересмотрел ради этой хуйни.
			FORFUCKSAKE:SetTall(45)
			for _, FUCKYOGARRY in pairs(FORFUCKSAKE.Columns) do
				FUCKYOGARRY.text = FUCKYOGARRY:GetText()
				FUCKYOGARRY:SetFont("interval_ui.Small")
				FUCKYOGARRY:SetTextInset(50, 0)
				FUCKYOGARRY:SetTextColor(Color(255, 255, 255))

				if not FORFUCKSAKE.created then
					FORFUCKSAKE.created = true
					-- FUCKYOGARRY.PaintOver = function(this,w,h)
					-- 	draw.RoundedBox(0, 5, 5, 35, 35, Color(46, 46, 46, 200))
					-- 	interval_ui.DrawMaterial(default_item_icon, 9, 8, 28, 28, color_white)
					-- end

					local dModelPanel = FUCKYOGARRY:Add("ixItemIcon")
					dModelPanel:SetModel(FORFUCKSAKE.item:GetModel())
					dModelPanel:SetSize(37, 37)
					dModelPanel:SetPos(6, 6)
				end
			end
		end

		draw.RoundedBox(0,0,0,w,h, Color(10,10,10))

		surface.SetDrawColor(Color(255, 255, 255))
		surface.DrawOutlinedRect(0, 0, w, h, 2)
	end


	for k,v in SortedPairs(PLUGIN.itemstochoice) do
		local item = ix.item.Get(v.ItemUID)
		if not item then continue end
		local line = self.attributesModelItemsFull:AddLine(item.name, v.price .. " очков" )
		line.item = item
	end

	self.attributesModelItemsFull.DoDoubleClick = function(pnl, ID, thisLine)
		for k, v in SortedPairs(PLUGIN.itemstochoice) do -- double check ok m8?
			if v.ItemUID == thisLine.item.uniqueID then
				if self.GetStartPoints >= v.price then
					local item = ix.item.Get(v.ItemUID)
					if item then
						local line = self.attributesModelItemsChar:AddLine(item.name, v.price .. " очков" )
						line.item = item
						self.GetStartPoints = self.GetStartPoints - v.price
					end
				end
			end
		end
	end

	self.attributesModelItemsChar = self.attributesModelItems:Add("DListView")
	self.attributesModelItemsChar:Dock(TOP)
	self.attributesModelItemsChar:SetMultiSelect( false )
	self.attributesModelItemsChar:SetDataHeight(45)
	self.attributesModelItemsChar:SetHeaderHeight(0)
	self.attributesModelItemsChar:AddColumn( "Название предмета" ).Header:SetTextColor(Color(25, 25, 25))
	self.attributesModelItemsChar:AddColumn( "Цена" ).Header:SetTextColor(Color(25, 25, 25))
	self.attributesModelItemsChar:SetTall(halfHeight * .7)

	self.attributesModelItemsChar.Paint = function(this,w,h)

		for _, FORFUCKSAKE in pairs(this:GetLines()) do -- я мать гарри ебал в рот, вы понимаете? Я блять весь КЛ сайд пересмотрел ради этой хуйни.
			FORFUCKSAKE:SetTall(45)
			for _, FUCKYOGARRY in pairs(FORFUCKSAKE.Columns) do
				FUCKYOGARRY.text = FUCKYOGARRY:GetText()
				FUCKYOGARRY:SetFont("interval_ui.Small")
				FUCKYOGARRY:SetTextInset(50, 0)
				FUCKYOGARRY:SetTextColor(Color(255, 255, 255))

				if not FORFUCKSAKE.created then
					FORFUCKSAKE.created = true

					local dModelPanel = FUCKYOGARRY:Add("ixItemIcon")
					dModelPanel:SetModel(FORFUCKSAKE.item:GetModel())
					dModelPanel:SetSize(37, 37)
					dModelPanel:SetPos(6, 6)
				end
			end
		end

		draw.RoundedBox(0,0,0,w,h, Color(10,10,10))

		surface.SetDrawColor(Color(255, 255, 255))
		surface.DrawOutlinedRect(0, 0, w, h, 2)
	end

	self.attributesModelItemsChar.DoDoubleClick = function(this, linenumber, lineinfo)
		for k, v in pairs(PLUGIN.itemstochoice) do
			local item = ix.item.Get(v.ItemUID)
			if not item then continue end
			if item.name == lineinfo:GetColumnText(1) then
				this:RemoveLine(linenumber)
				self.GetStartPoints = self.GetStartPoints + v.price
			end
		end
	end

	local attributesBack = self.attributes:Add("ixMenuButton2")
	attributesBack:SetText("return")
	attributesBack:SetFont("interval_ui.Medium")
	attributesBack:SetContentAlignment(4)
	attributesBack:SizeToContents()
	attributesBack:SetPos(20, ScrH() - 65)
	attributesBack.DoClick = function()
		self.progress:DecrementProgress()

		if (#self.factionButtons == 1) then
			factionBack:DoClick()
		else
			self:SetActiveSubpanel("faction")
		end
	end

	local create = self.attributes:Add("ixMenuButton2")
	create:SetText("СОЗДАТЬ ПЕРСОНАЖА")
	create:SetFont("interval_ui.Medium")
	create:SetContentAlignment(6)
	create:SetPos(ScrW() - 415, ScrH() - 70)
	create:SizeToContents()
	create.DoClick = function()
		if (self:VerifyProgression("description")) then
			-- Собираем выбранные предметы
			local selectedItems = {}
			if IsValid(self.attributesModelItemsChar) then
				for _, line in pairs(self.attributesModelItemsChar:GetLines()) do
					if line.item then
						table.insert(selectedItems, line.item.uniqueID)
					end
				end
			end
			
			-- Добавляем выбранные предметы в payload
			self.payload.selectedItems = selectedItems
			print("[CLIENT] Sending selectedItems: " .. util.TableToJSON(selectedItems))
			
			self:SendPayload()
				
			self.progress:IncrementProgress()

			if IsValid(self.descriptionModelItemsChar) then
				self.descriptionModelItemsChar:Clear()
			end
		end

		-- self:SetActiveSubpanel("attributes")
		-- self.progress:IncrementProgress()
	end

	-- creation progress panel
	self.progress = self:Add("ixSegmentedProgress")
	self.progress:SetBarColor(ix.config.Get("color"))
	self.progress:SetSize(parent:GetWide(), 0)
	self.progress:SizeToContents()
	self.progress:SetPos(0, parent:GetTall() - self.progress:GetTall())

	-- setup payload hooks
	self:AddPayloadHook("model", function(value)
		local faction = ix.faction.indices[self.payload.faction]

		if (faction) then
			local model = faction:GetModels(LocalPlayer())[value]

			-- assuming bodygroups
			if (istable(model)) then
				self.factionModel:SetModel(model[1], model[2] or 0, model[3])
				self.descriptionModel:SetModel(model[1], model[2] or 0, model[3])
				self.attributesModel:SetModel(model[1], model[2] or 0, model[3])
			else
				self.factionModel:SetModel(model)
				self.descriptionModel:SetModel(model)
				self.attributesModel:SetModel(model)
			end
		end
	end)

	-- setup character creation hooks
	net.Receive("ixCharacterAuthed", function()
		timer.Remove("ixCharacterCreateTimeout")
		self.awaitingResponse = false

		local id = net.ReadUInt(32)
		local indices = net.ReadUInt(6)
		local charList = {}

		for _ = 1, indices do
			charList[#charList + 1] = net.ReadUInt(32)
		end

		ix.characters = charList

		self:SlideDown(0)

		if (!IsValid(self) or !IsValid(parent)) then
			return
		end

		if (LocalPlayer():GetCharacter()) then
			parent.mainPanel:Undim()
			parent:ShowNotice(2, L("charCreated"))
		elseif (id) then
			self.bMenuShouldClose = true

			net.Start("ixCharacterChoose")
				net.WriteUInt(id, 32)
			net.SendToServer()
		else
			self:SlideDown(0)
		end
	end)

	net.Receive("ixCharacterAuthFailed", function()
		timer.Remove("ixCharacterCreateTimeout")
		self.awaitingResponse = false

		local fault = net.ReadString()
		local args = net.ReadTable()

		self:SlideDown(0)

		parent.mainPanel:Undim()
		parent:ShowNotice(3, L(fault, unpack(args)))
	end)
end

function PANEL:SendPayload()
	if (self.awaitingResponse or !self:VerifyProgression()) then
		return
	end

	self.awaitingResponse = true

	timer.Create("ixCharacterCreateTimeout", 10, 1, function()
		if (IsValid(self) and self.awaitingResponse) then
			local parent = self:GetParent()

			self.awaitingResponse = false
			self:SlideDown(0)

			parent.mainPanel:Undim()
			parent:ShowNotice(3, L("unknownError"))
		end
	end)

	self.payload:Prepare()

	net.Start("ixCharacterCreate")
	net.WriteUInt(table.Count(self.payload), 8)

	for k, v in pairs(self.payload) do
		net.WriteString(k)
		net.WriteType(v)
	end

	if self.payload.height then
		net.WriteString(self.payload.height)
	end

	net.SendToServer()
end

function PANEL:OnSlideUp()
	self:ResetPayload()
	self:Populate()
	self.progress:SetProgress(1)

	-- the faction subpanel will skip to next subpanel if there is only one faction to choose from,
	-- so we don't have to worry about it here
	self:SetActiveSubpanel("faction", 0)
	self.subpanelAnimationTime = 0
	-- self:SetActiveSubpanel("attributes", 0) 
end

function PANEL:OnSlideDown()
end

function PANEL:ResetPayload(bWithHooks)
	if (bWithHooks) then
		self.hooks = {}
	end

	self.payload = {
		["faction"] = table.Random(ix.faction.indices).index
	}

	-- TODO: eh..
	function self.payload.Set(payload, key, value)
		self:SetPayload(key, value)
	end

	function self.payload.AddHook(payload, key, callback)
		self:AddPayloadHook(key, callback)
	end

	function self.payload.Prepare(payload)
		self.payload.Set = nil
		self.payload.AddHook = nil
		self.payload.Prepare = nil
	end
end

function PANEL:SetPayload(key, value)
	self.payload[key] = value
	self:RunPayloadHook(key, value)
end

function PANEL:AddPayloadHook(key, callback)
	if (!self.hooks[key]) then
		self.hooks[key] = {}
	end

	self.hooks[key][#self.hooks[key] + 1] = callback
end

function PANEL:RunPayloadHook(key, value)
	local hooks = self.hooks[key] or {}

	for _, v in ipairs(hooks) do
		v(value)
	end
end

function PANEL:GetContainerPanel(name)
	-- TODO: yuck
	if (name == "description") then
		return self.descriptionPanel
	elseif (name == "attributes") then
		return self.attributesPanel
	end

	return self.descriptionPanel
end

function PANEL:AttachCleanup(panel)
	self.repopulatePanels[#self.repopulatePanels + 1] = panel
end

local mat_logo = ix.util.GetMaterial("scp-ui/logo.png", "smooth mips")
local default_banner_mat = ix.util.GetMaterial("interval_ui/test.png", "smooth mips")

function PANEL:Populate()
	if (!self.bInitialPopulate) then
		-- setup buttons for the faction panel
		-- TODO: make this a bit less janky
		local lastSelected

		for _, v in pairs(self.factionButtons) do
			if (v:GetSelected()) then
				lastSelected = v.faction
			end

			if (IsValid(v)) then
				v:Remove()
			end
		end

		self.factionButtons = {}

		for _, v in pairs(ix.faction.teams) do
			if not ix.faction.HasWhitelist(v.index) then
				continue
			end

			local button = self.factionButtonsPanel:Add("DButton")
			-- button:SetBackgroundColor(v.color or color_white)
			button:SetText("")
			button:Dock(LEFT)
			button:SetFont("interval_ui.Medium")
			button:DockMargin(8, 8, 8, 25)
			-- button:SetEnabled(ix.faction.HasWhitelist(v.index))
			button:SetWide(self.factionButtonsPanel:GetWide() * 0.25 - 15)
			-- button:SetButtonList(self.factionButtons)
			button.faction = v.index
			button.Paint = function(this, w, h)
				-- if (!ix.option.Get("cheapBlur", false)) then
				-- 	surface.SetDrawColor(0, 0, 0, 150)
				-- 	surface.DrawTexturedRect(0, 0, w, h)
				-- 	ix.util.DrawBlur(this, 15, nil, 200)
				-- end
				local alpha = ix.gui.characterMenu.mainPanel.currentDimAmount / 255

				local color = ix.faction.HasWhitelist(v.index) and ix.faction.Get(v.index).color or Color(44, 44, 44)

				ix.util.DrawBlur(this, 8)
		
				-- surface.SetDrawColor(ColorAlpha(color, 25 * alpha))
				-- surface.DrawRect(0, 0, w, h - 20)

				-- surface.SetDrawColor(ColorAlpha(color, 100 * alpha))
				-- surface.DrawOutlinedRect(0, 0, w, h - 20, self.payload.faction == v.index and 5 or 2)

				-- Draw logo
				surface.SetDrawColor(ColorAlpha(color_white, 255 * alpha))
				surface.SetMaterial(ix.faction.HasWhitelist(v.index) and ix.faction.Get(v.index).banner and ix.faction.Get(v.index).banner or default_banner_mat)
				surface.DrawTexturedRect((w) / 2 - (w * 0.9) / 2, 0, w * 0.9, h * 0.9)

				surface.SetDrawColor(ColorAlpha(color_black, self.payload.faction == v.index and 100 * alpha or 200 * alpha))
				surface.DrawRect((w) / 2 - (w * 0.9) / 2, 0, w * 0.9, h * 0.9)

				surface.SetDrawColor(ColorAlpha(ix.config.Get("color"), 200 * alpha))
				surface.DrawOutlinedRect((w) / 2 - (w * 0.9) / 2, 0, w * 0.9, h * 0.9, self.payload.faction == v.index and 2 or 0)

				ix.util.DrawText(v.name:utf8upper(), w * 0.5, h * 0.975, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Small")
			end
			button.PaintOver = function(this, w, h)
				-- ix.util.DrawText(v.name:utf8upper(), w * 0.5, 40, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "SCP.Medium")
			end
			button.DoClick = function(panel)
				local faction = ix.faction.indices[panel.faction]
				local models = faction:GetModels(LocalPlayer())

				self.payload:Set("faction", panel.faction)
				self.payload:Set("model", math.random(1, #models))
			end

			self.factionButtonsPanel:AddPanel(button)
			self.factionButtonsPanel.btnLeft.Paint = function()
			end
			self.factionButtonsPanel.btnRight.Paint = function()
			end

			-- local mdlPanel = button:Add("Palomino.CreateCharacter.Model")
			-- mdlPanel:Dock(FILL)
			-- mdlPanel:DockMargin(0, 0, 0, 25)
			-- mdlPanel:SetLookAt(Vector(0, 2, 36))
			-- mdlPanel:SetFOV(5)
			-- mdlPanel.sequence = "pose_standing_01"
			-- mdlPanel.PaintModel = mdlPanel.Paint
			-- mdlPanel:SetModel(v.models[1])
			-- mdlPanel.Entity:ResetSequence(1)
			-- mdlPanel.PaintOver = function(this, w, h)
			-- end
			
			-- if not ix.faction.HasWhitelist(v.index) then
			-- 	mdlPanel.overlayColor = Color(48, 45, 45)
			-- else
			-- 	mdlPanel.overlayColor = ColorAlpha(ix.faction.Get(v.index).overlayMenuColor or ix.faction.Get(v.index).color, 255)
			-- end

			local phantom = button:Add("DButton")
			phantom:Dock(FILL)
			phantom:SetText("")
			phantom:TDLib():ClearPaint()
			phantom:On("DoClick", function(this)
				if not button:IsEnabled() then return end
				button:DoClick()
			end)

			self.payload:Set("faction", v.index)
			button:DoClick()
			if ((lastSelected and lastSelected == v.index) or (!lastSelected and v.isDefault)) then
				button:DoClick()
				lastSelected = v.index
			end
		end
	end

	-- remove panels created for character vars
	for i = 1, #self.repopulatePanels do
		self.repopulatePanels[i]:Remove()
	end

	self.repopulatePanels = {}

	-- payload is empty because we attempted to send it - for whatever reason we're back here again so we need to repopulate
	if (!self.payload.faction) then
		for _, v in pairs(self.factionButtons) do
			if (v:GetSelected()) then
				v:SetSelected(true)
				break
			end
		end
	end

	self.factionButtonsPanel:SizeToContents()

	local zPos = 1
	local lbls = {}

	-- set up character vars
	for k, v in SortedPairsByMemberValue(ix.char.vars, "index") do
		if (!v.bNoDisplay and k != "__SortedIndex") then
			local container = self:GetContainerPanel(v.category or "description")
			-- local container = self:GetContainerPanel("description")

			if (v.ShouldDisplay and v:ShouldDisplay(container, self.payload) == false) then
				continue
			end

			if lbls[k] then
				continue 
			end

			local label
			local panel

			-- if the var has a custom way of displaying, we'll use that instead
			if (v.OnDisplay) then
				label = container:Add("DLabel")
				label:SetFont("interval_ui.Medium")
				label:SetText(v.customTitle or "// " .. L(k):utf8upper())
				label:SizeToContents()
				label:SetContentAlignment(4)
				label:DockMargin(8, 0, 15, 8)
				label:Dock(TOP)

				panel = v:OnDisplay(container, self.payload)

				if panel and IsValid(panel) then
					if panel.SetFont then
						panel:SetFont("interval_ui.Medium")
					end

					panel.lbl = label
				end
			elseif (isstring(v.default)) then
				local titleText = L(k):utf8upper()

				label = container:Add("DLabel")
				label:SetFont("interval_ui.Medium")
				label:SetText(v.customTitle or titleText)
				label:SizeToContents()
				label:SetContentAlignment(4)
				label:DockMargin(8, 8, 8, 8)
				label:Dock(TOP)

				DEFINE_BASECLASS("DTextEntry")
				panel = container:Add("ixTextEntry")
				panel:Dock(TOP)
				panel:DockMargin(8, 35, 8, 35)
				panel:SetFont("interval_ui.Medium")
				panel:SetTall(55)
				panel:SetPlaceholderText(v.name)
				panel:SetPlaceholderColor(color_white)
				panel:SetUpdateOnType(true)
				panel.lbl = label
				panel.OnValueChange = function(this, text)
					self.payload:Set(k, text)
				end
				panel.Paint = function(this, w, h)
					surface.SetDrawColor(ColorAlpha(color_black, 185))
					surface.DrawRect(0, 0, w, h)

					surface.SetDrawColor(ColorAlpha(color_white, 185))
					surface.DrawOutlinedRect(0, 0, w, h, 2)

					BaseClass.Paint(this, w, h)
				end

				lbls[k] = true
			end

			if (IsValid(panel)) then
			-- 	-- add label for entry
			-- 	local label = container:Add("DLabel")
			-- 	label:SetFont("interval_ui.Medium")
			-- 	label:SetText(L(k):utf8upper())
			-- 	label:SizeToContents()
			-- 	label:SetContentAlignment(5)
			-- 	label:DockMargin(8, 8, 8, 8)
			-- 	label:Dock(TOP)

			-- 	-- we need to set the docking order so the label is above the panel
				-- if k == "model" then
				-- else
				-- 	label:SetZPos(zPos - 1)
				-- end

				label:SetZPos(zPos - 1)	
				panel:SetZPos(zPos)

				if panel.lbl then
					self:AttachCleanup(panel.lbl)
				end

				self:AttachCleanup(panel)

				if (v.OnPostSetup) then
					v:OnPostSetup(panel, self.payload)
				end

				zPos = zPos + 2
			end
		end
	end

	if (!self.bInitialPopulate) then
		-- setup progress bar segments
		if (#self.factionButtons > 1) then
			self.progress:AddSegment("@faction")
		end

		self.progress:AddSegment("@description")

		if (#self.attributesPanel:GetChildren() > 1) then
			self.progress:AddSegment("@skills")
		end

		-- we don't need to show the progress bar if there's only one segment
		if (#self.progress:GetSegments() == 1) then
			self.progress:SetVisible(false)
		end
	end

	self.bInitialPopulate = true
end

function PANEL:VerifyProgression(name)
	for k, v in SortedPairsByMemberValue(ix.char.vars, "index") do
		if (name ~= nil and (v.category or "description") != name) then
			continue
		end

		local value = self.payload[k]

		if (!v.bNoDisplay or v.OnValidate) then
			if (v.OnValidate) then
				local result = {v:OnValidate(value, self.payload, LocalPlayer())}

				if (result[1] == false) then
					self:GetParent():ShowNotice(3, L(unpack(result, 2)))
					return false
				end
			end

			self.payload[k] = value
		end
	end

	return true
end

function PANEL:Paint(width, height)
	-- derma.SkinFunc("PaintCharacterCreateBackground", self, width, height)
	-- BaseClass.Paint(self, width, height)
end

vgui.Register("ixCharMenuNew2", PANEL, "ixCharMenuPanel")

if (IsValid(ix.gui.characterMenu)) then
	ix.gui.characterMenu:Remove()

	--TODO: REMOVE ME
	ix.gui.characterMenu = vgui.Create("ixCharMenu")
end
