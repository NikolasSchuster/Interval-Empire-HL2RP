
local PLUGIN = PLUGIN or ix.plugin.Get("thing-ixcraft")

local gradientUp = surface.GetTextureID("vgui/gradient-u")
local gradientDown = surface.GetTextureID("vgui/gradient-d")

local color_green = Color(50,150,100)
local color_red = Color(150, 50, 50)

local PANEL = {}

function PANEL:Init()
	self:Dock(TOP)
	self:SetTall(55)

	self:SetText("")
end

function PANEL:SetRecipe(recipeTable)
	self.recipeTable = recipeTable

	self.icon = TDLib("ixItemIcon", self)
	self.icon:SetToolTip("")
	self.icon:SetSize(55, 55)
	self.icon:SetModel(recipeTable:GetModel(), recipeTable:GetSkin())
	self.icon:Refresh()
	self.icon:Dock(LEFT)
	self.icon:SetZPos(999)
	self.icon:InvalidateLayout(true)
	self.icon:On("Paint", function(this, w, h)
		if self.canCraft then
			surface.SetDrawColor(36, 56, 38, 150)
			surface.SetTexture(gradientUp)
			surface.DrawTexturedRect(0, 0, w, h)
		
			surface.SetDrawColor(68, 126, 90, 145)
			surface.SetTexture(gradientDown)
			surface.DrawTexturedRect(0, 0, w, h)

			surface.SetDrawColor(0, 0, 0, 170)
			surface.DrawRect(1, 1, w - 1.5, h - 1.5)
		end
	end)

	self.view = self.icon:Add("ixMenuButton")
	self.view:SetMouseInputEnabled(true)
	self.view:SetText("")
	self.view:Dock(FILL)
	self.view.Paint = function(this, w, h)
		surface.SetDrawColor(159, 194, 226, this.Hovered and 25 or 0)
		surface.DrawRect(0, 0, w, h)

		ix.util.DrawText("7", w * 0.5, h * 0.5, ColorAlpha(color_white, this.Hovered and 255 or 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "ixIconsMedium")	
	end
	self.view.DoClick = function(this)
		local menu = DermaMenu()

		local VIEW = ix.plugin.Get("thing-itemview")
		for k, v in pairs(self.recipeTable.results) do
			menu:AddOption(ix.item.Get(k).name, function()
				VIEW:OpenViewMenu(k)
			end):SetIcon(ix.item.Get(k).materialIcon or "icon16/bullet_blue.png")
		end

		menu:Open()
		menu:MakePopup()

		if IsValid(self.view.tooltip) then
			self.view.Hovered = false
			self.view.tooltip:Remove()
		end
	end
    self.view:SetHelixTooltip(function(tooltip)
        self.view.tooltip = tooltip
		local view = tooltip:AddRowAfter("name", "view")
        view:SetText("Осмотреть")
        view:SetBackgroundColor(derma.GetColor("Info", self))
        view:SizeToContents()
    end)

	self.name = self:Add("DLabel")
	self.name:Dock(FILL)
	self.name:DockMargin(12, 0, 0, 0)
	self.name:SetContentAlignment(4)
	self.name:SetTextColor(color_white)
	self.name:SetFont("interval_ui.Small")
	self.name:SetExpensiveShadow(1, Color(0, 0, 0, 200))
	self.name:SetText(recipeTable.GetName and recipeTable:GetName() or L(recipeTable.name))
end

function PANEL:Think()
	if not self.recipeTable then return end
	local bool = self.recipeTable:OnCanCraft(LocalPlayer())
	local color = bool and color_green or color_red
	self.canCraft = bool
	if self:GetBackgroundColor() ~= color then
		self:SetBackgroundColor(color)
	end
end

function PANEL:DoClick()
	if (self.nextUse or 0) < CurTime() then
		local workbench = ix.gui.crafting.entity
		local uniqueID = self.recipeTable.uniqueID
		local timerName = "ixCrafting" .. workbench:EntIndex() .. uniqueID
		workbench.queue = workbench.queue or {}

		if not timer.Exists(timerName) and ix.gui.crafting.queueIcons[uniqueID] then
			ix.gui.crafting:ShowNotice(3, "У тебя уже есть предметы в очереди на создание!")
			return
		end

		if self.recipeTable and IsValid(workbench) then
			local success, notify, reason = self.recipeTable:OnCanCraft(LocalPlayer())

			if success then
				local addedRecipe = ix.gui.crafting:AddRecipeToQueue(self.recipeTable)
				
				if addedRecipe then
					addedRecipe.index = uniqueID
				end

				if not workbench.queue[uniqueID] and table.Count(workbench.queue) >= 3 then
					ix.gui.crafting:ShowNotice(3, "Ты не можешь крафтить более 3 предметов в очереди одновременно!")
					return
				end

				if not workbench.queue[uniqueID] then
					workbench.queue[uniqueID] = {}
				end

				local curCount = workbench.queue[uniqueID] and workbench.queue[uniqueID].count or 0

				if curCount >= 5 then
					ix.gui.crafting:ShowNotice(3, "Ты не можешь крафтить более 5 одинаковых предметов одновременно!")
					return
				end

				workbench.queue[uniqueID] = {
					count = curCount + 1,
					complete = false,
					hidden = true,
				}

				ix.gui.crafting.lastTimerExistsTime = timer.TimeLeft(timerName)

				if timer.Exists(timerName) then
					timer.Adjust(timerName, self.recipeTable:GetCraftTime(LocalPlayer()) * (curCount + 1), 1, function()
					end)
				else
					timer.Create(timerName, self.recipeTable:GetCraftTime(LocalPlayer()), 1, function()
					end)
				end

				netstream.Start("ixCraft.AddToQueue", workbench, uniqueID)
			else
				if reason then
					ix.gui.crafting:ShowNotice(3, notify .. ": " .. reason)
				else
					ix.gui.crafting:ShowNotice(3, notify)
				end
			end
		end

		self.nextUse = CurTime() + 0.5
	end
end

function PANEL:PaintBackground(width, height)
	local alpha = self.currentBackgroundAlpha

	derma.SkinFunc("DrawImportantBackground", 0, 0, width, height, ColorAlpha(self.backgroundColor, alpha))
end

vgui.Register("ixCraftingRecipe", PANEL, "ixMenuButton")

PANEL = {}

function PANEL:Init()
	ix.gui.crafting = self

	self:Dock(FILL)
	self.queueIcons = {}

	self.categories = self:Add("DScrollPanel")
	self.categories:Dock(LEFT)
	self.categories:SetWide(350)
	self.categories.Paint = function(this, w, h)
		surface.SetDrawColor(0, 0, 0, 66)
		surface.DrawRect(0, 0, w, h)
	end
	self.categoryPanels = {}

	self.right = self:Add("DPanel")
	self.right:Dock(RIGHT)

	local size = ScreenScale(30) * ix.config.Get("inventoryWidth") + 25

	self.mainsection = self.right:Add('DScrollPanel')
	self.mainsection:Dock(FILL)
	self.right:SetWide(size)
	self.mainsection:SetPaintBackground(false)

	local chatbox = self:Add("DButton")
	chatbox:Dock(BOTTOM)
	chatbox:DockMargin(2, 4, 0, 2)
	chatbox:SetFont("interval_ui.Small")
	chatbox:SetText("Открыть чат для отыгровок крафта")
	chatbox:SetTall(35)
	chatbox:TDLib():ClearPaint()
		:Background(Color(24, 24, 24, 185), 6)
		:Outline(Color(109, 78, 42, 231), 1)
	chatbox.DoClick = function(this)
		local CHATBOX = ix.plugin.Get("chatbox")
		ix.gui.chat:SetActive(true)

		if not self.oldChatPos then
			local x, y = ix.gui.chat:GetPos()
			local width, height = ix.gui.chat:GetSize()
			self.oldChatPos = {x, y, width, height}
		end
	end

	self.left = self:Add("DPanel")
	self.left:Dock(FILL)

	local vbar = self.mainsection:GetVBar()
	vbar.btnGrip.Paint = function(this, w, h)
		local upButtonHeight = vbar.btnUp:GetTall()
		local downButtonHeight = vbar.btnDown:GetTall()

		surface.SetDrawColor(251, 166, 75, 25)
		surface.DrawRect(4, -upButtonHeight, w - 8, h + (upButtonHeight * 2) + (downButtonHeight * 2))
	end

	self.inventory = self.mainsection:Add("ixInventory")
	self.inventory:SetPos(0, 0)
	self.inventory:SetDraggable(false)
	self.inventory:SetSizable(false)
	self.inventory:SetTitle(nil)
	self.inventory:SetIconSize(ScreenScale(30))
	self.inventory:Dock(FILL)
	self.inventory.bNoBackgroundBlur = true
	self.inventory.childPanels = {}

	local inventory = LocalPlayer():GetCharacter():GetInventory()

	if (inventory) then
		self.inventory:SetInventory(inventory)
	end

	ix.gui.inv1 = self.inventory

	self.scroll = self.left:Add("DScrollPanel")
	self.scroll:DockMargin(0, 0, 0, 0)
	self.scroll:Dock(FILL)

	local vbar = self.scroll:GetVBar()
	vbar.btnGrip.Paint = function(this, w, h)
		local upButtonHeight = vbar.btnUp:GetTall()
		local downButtonHeight = vbar.btnDown:GetTall()

		surface.SetDrawColor(251, 166, 75, 25)
		surface.DrawRect(4, -upButtonHeight, w - 8, h + (upButtonHeight * 2) + (downButtonHeight * 2))
	end

	-- notice bar
	self.notice = self.left:Add("ixNoticeBar")
	self.notice.text:SetWrap(true)
	self.notice.text:DockMargin(34, 0, 34, 0)
	self.notice.length = 7.5
	self.notice:SetSize(self:GetParent():GetWide() / 2 - 60, 60)
	self.notice:SetPos(self.notice.padding * 2, -self.notice:GetTall() - self.notice.padding)
	self.notice.Paint = function(this, w, h)
		local color = derma.GetColor(this.types[this.type], this)
		color = ColorAlpha(color, 35)

		ix.util.DrawBlur(this, 3)

		surface.SetDrawColor(color)
		surface.DrawRect(0, 0, w, h)
	end
	self.notice:SetCursor("crosshair")
	self.notice.OnMousePressed = function(this)
		self:HideNotice()
	end
end

function PANEL:Refresh()
	self.search = self.left:Add("ixIconTextEntry")
	self.search:SetEnterAllowed(false)
	self.search:Dock(TOP)

	local leftMargin = self.search:GetDockMargin()
	self.search:DockMargin(leftMargin + 8, 0, 0, 0)

	self.queue = self.left:Add("DPanel")
	self.queue:SetTall(70)
	self.queue:Dock(BOTTOM)
	self.queue:DockMargin(0, 2, 2, 2)
	self.queue:TDLib():ClearPaint()
		:Background(Color(31, 31, 31))
		:Outline(Color(109, 78, 42, 231), 1)
	self.queue.PaintOver = function(this, w, h)
		ix.util.DrawText("k", w - 55, h * 0.15, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "ixIconsBig")
	end

	local leftMargin = self.queue:GetDockMargin()
	self.queue:DockMargin(leftMargin + 2, 0, 0, 0)

	-- local letscraft = self.queue:Add("ixMenuButton")
	-- letscraft:Dock(RIGHT)
	-- letscraft:SetText("Craft")
	-- letscraft:SetWide(130)
	-- letscraft:SetTextColor(color_white)
	-- letscraft:SetContentAlignment(5)
	-- letscraft.DoClick = function(this)

	-- end

	self.search.OnChange = function(this)
		local text = self.search:GetText():lower()

		if (self.selected) then
			self:LoadRecipes(self.selected.category, text:find("%S") and text or nil)
			self.scroll:InvalidateLayout()
		end
	end

	local first = true

	for k, v in pairs(PLUGIN.craft.recipes) do
		if (v:OnCanSee(LocalPlayer()) == false) then
			continue
		end

		if (!self.categoryPanels[L(v.category)]) then
			self.categoryPanels[L(v.category)] = v.category
		end
	end

	local categoryIcons = {}
	categoryIcons["Древесина"] = "D"
	categoryIcons["Мебель"] = "S"
	categoryIcons["Медицина"] = "A"
	categoryIcons["Еда и вода"] = "j" -- TODO: change for cat
	categoryIcons["Металлолом"] = "1"

	for category, realName in SortedPairs(self.categoryPanels) do
		-- if category == "Книга рецептов" and not LocalPlayer():GetCharacter():GetInventory():HasItem("recipe_book") then
		-- 	continue
		-- end
		
		local button = self.categories:Add("ixMenuButton")
		button:Dock(TOP)
		button:SetText("")
		button.text = category
		button:SetContentAlignment(6)
		button:SizeToContents()
		button.Paint = function(this, w, h)
			surface.SetDrawColor(self.selected == this and ix.config.Get("color") or color_transparent)
			surface.DrawRect(0, 0, w, h)
		end
		button.DoClick = function(this)
			if (self.selected != this) then
				self.selected = this
				self:LoadRecipes(realName)
				timer.Simple(0.01, function()
					self.scroll:InvalidateLayout()
				end)
			end
		end
		button.category = realName

		button.PaintOver = function(this, w, h)
			ix.util.DrawText(button.text, 55, h * 0.275, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "interval_ui.SubTitle")
			ix.util.DrawText(categoryIcons[category] or "7", 15, h * 0.27, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_LEFT, "ixIconsMedium")
		end

		if (first) then
			self.selected = button
			first = false
		end

		self.categoryPanels[realName] = button
	end

	if (self.selected) then
		self:LoadRecipes(self.selected.category)
	end
end

function PANEL:ShowNotice(type, text)
	text = text or "<Undefined message>"
	
	self.notice:SetSize(self:GetParent():GetWide() / 2 - 60, 60)
	
	if text:len() > 186 then
		self.notice:SetSize(self:GetParent():GetWide() / 2 - 60, 100)
	end
	
	if text:len() > 300 then
		self.notice:SetSize(self:GetParent():GetWide() / 2 - 60, 130)
	end

	self.notice:SetType(type)
	self.notice:SetText(text)
	self.notice:Show()
end

function PANEL:HideNotice()
	if (IsValid(self.notice) and !self.notice:GetHidden()) then
		self.notice:Slide("up", 0.5, true)
	end
end

function PANEL:AddRecipeToQueue(recipeTable)
	local workbench = ix.gui.crafting.entity
	local uniqueID = recipeTable.uniqueID
	workbench.queue = workbench.queue or {}

	if not self.queueIcons[uniqueID] then
		local icon = self.queue:Add("SpawnIcon")
		icon:InvalidateLayout(true)
		icon:Dock(LEFT)
		icon:SetSize(70, 70)
		icon:SetMouseInputEnabled(true)
		icon:SetModel(recipeTable:GetModel(), recipeTable:GetSkin())
		icon.PaintOver = function(this, w, h)		
			local workbench = ix.gui.crafting.entity
			local timerExists = timer.Exists("ixCrafting" .. workbench:EntIndex() .. this.index)

			if workbench.queue[this.index] and not timerExists then
				this:SetCursor("hand")
				draw.RoundedBox(0, 0, 0, w, h, Color(52, 141, 49, 79))
			end

			draw.RoundedBox(0, 0, 0, w, h, Color(48, 28, 104, 33))

			if timerExists then
				this:SetCursor("crosshair")
				draw.RoundedBox(0, 0, 0, w, h, Color(114, 109, 44, 166))
				ix.util.DrawText(math.floor(timer.TimeLeft("ixCrafting" .. workbench:EntIndex() .. this.index)), w * 0.5, h * 0.5, nil, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "ixMenuButtonFont")
			end

			if workbench.queue[uniqueID] then
				draw.SimpleText(workbench.queue[uniqueID].count, "interval_ui.Small", 10, 10, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end
		icon.DoClick = function(this)
			if (self.nextUseQueue or 0) < CurTime() then
				local workbench = ix.gui.crafting.entity
				workbench.queue = workbench.queue or {}

				self.nextUseQueue = CurTime() + 0.5

				if IsValid(workbench) then
					if workbench.queue[this.index] and not timer.Exists("ixCrafting" .. workbench:EntIndex() .. this.index) then
						netstream.Start("ixCraft.TakeFromQueue", workbench, this.index)
					
						local curCount = workbench.queue[this.index] and workbench.queue[this.index].count or 0
						workbench.queue[this.index].count = math.max(0, curCount - 1)

						if curCount == 1 then
							this:Remove()
							workbench.queue[this.index] = nil
						end
					else
						local timerName = "ixCrafting" .. workbench:EntIndex() .. this.index
						local curCount = workbench.queue[uniqueID] and workbench.queue[uniqueID].count or 0
						local recipeTable = PLUGIN.craft.recipes[uniqueID]
				
						if timer.Exists(timerName) then
							if curCount == 1 then
								if workbench.queue[this.index] then
									workbench.queue[this.index] = nil
								end
								
								timer.Remove(timerName)
								this:Remove()
							else
								workbench.queue[uniqueID] = {
									count = curCount - 1,
									complete = false
								}
				
								timer.Adjust(timerName, recipeTable:GetCraftTime(LocalPlayer()) * (curCount - 1), 1, function()
									if workbench.queue and not table.IsEmpty(workbench.queue) and workbench.queue[uniqueID] and workbench.queue[uniqueID].count then
										workbench.queue[uniqueID].completed = true
									end
								end)
							end
						end

						netstream.Start("ixCraft.RemoveFromQueue", workbench, this.index)
					end
				end
			end
		end
		icon.Think = function(this)
			local workbench = ix.gui.crafting.entity
			if not workbench.queue[this.index] then
				this:Remove()
			end
		end

		icon:SetHelixTooltip(function(tooltip)
			PLUGIN:PopulateRecipeTooltip(tooltip, recipeTable)
			tooltip.FixedSize = 600
		end)

		icon.OnRemove = function(this)
			self.queueIcons[this.index] = nil
		end

		self.queueIcons[uniqueID] = icon

		return icon
	end
end

function PANEL:LoadRecipes(category, search)
	category = category	or "Crafting"
	local recipes = PLUGIN.craft.recipes

	self.scroll:Clear()
	self.scroll:InvalidateLayout(true)

	for uniqueID, recipeTable in SortedPairsByMemberValue(recipes, "name") do
		if uniqueID:find("custom") then
			if not LocalPlayer():GetCharacter():GetInventory():HasItem("recipe_book") and not LocalPlayer():HasRecipe(uniqueID) then
				continue
			end
		end

		if (recipeTable:OnCanSee(LocalPlayer()) == false) then
			continue
		end

		if (recipeTable.category == category) then
			if (search and search != "" and !L(recipeTable.name):lower():find(search, 1, true)) then
				continue
			end

			local recipeButton = self.scroll:Add("ixCraftingRecipe")
			recipeButton.queue = self.queue
			recipeButton:SetRecipe(recipeTable)
			recipeButton:DockMargin(8, 2, 12, 0)
			recipeButton:SetHelixTooltip(function(tooltip)
				PLUGIN:PopulateRecipeTooltip(tooltip, recipeTable)
				tooltip.FixedSize = 600
			end)
		end
	end
end

function PANEL:OnRemove()
	local workbench = self.entity

	for index, _ in pairs(workbench.queue or {}) do
		local timerName = "ixCrafting" .. workbench:EntIndex() .. index
		if timer.Exists(timerName) then
			timer.Remove(timerName)
		end
	end

	netstream.Start("ixCraft.StopCraftEntity", workbench)

	local CHATBOX = ix.plugin.Get("chatbox")
	if self.oldChatPos then
		ix.gui.chat:SetPos(self.oldChatPos[1], self.oldChatPos[2])
		ix.option.Set("chatPosition", util.TableToJSON(self.oldChatPos))
		ix.gui.chat:SetActive(false)
	end

	ix.gui.crafting = nil
end

vgui.Register("ixCrafting", PANEL, "EditablePanel")


local PANEL = {}

AccessorFunc( PANEL, "m_strModel", "Model" )
AccessorFunc( PANEL, "m_pOrigin", "Origin" )
AccessorFunc( PANEL, "m_bCustomIcon", "CustomIcon" )

function PANEL:Init()
	local bg = self:Add( "DPanel" )
	bg:Dock( FILL )

	bg:SetPaintBackground(false)
	self.ModelPanel = bg:Add( "DAdjustableModelPanel" )
	self.ModelPanel:Dock( FILL )
	self.ModelPanel.FarZ = 32768

	local mat_wireframe = Material( "models/wireframe" )
	function self.ModelPanel.PostDrawModel( mdlpnl, ent )
		if ( self.ShowOrigin ) then
			render.DrawLine( vector_origin, Vector( 0, 0, 100 ), Color( 0, 0, 255 ) )
			render.DrawLine( vector_origin, Vector( 0, 100, 0 ), Color( 0, 255, 0 ) )
			render.DrawLine( vector_origin, Vector( 100, 0, 0 ), Color( 255, 0, 0 ) )
		end

		if ( self.ShowBBox ) then
			local mins, maxs = ent:GetRenderBounds()
			local scale = 1
			mat_wireframe:SetVector( "$color", Vector( 1, 1, 1 ) )
			render.SetMaterial( mat_wireframe )

			render.DrawBox( ent:GetPos(), ent:GetAngles(), mins * scale, maxs * scale )
		end

	end
	
    -- MODEL 
        
    self:Refresh()

end

function PANEL:SetDefaultLighting()

	self.ModelPanel:SetAmbientLight( Color( 255 * 0.3, 255 * 0.3, 255 * 0.3 ) )

	self.ModelPanel:SetDirectionalLight( BOX_FRONT, Color( 255 * 1.3, 255 * 1.3, 255 * 1.3 ) )
	self.ModelPanel:SetDirectionalLight( BOX_BACK, Color( 255 * 0.2, 255 * 0.2, 255 * 0.2 ) )
	self.ModelPanel:SetDirectionalLight( BOX_RIGHT, Color( 255 * 0.2, 255 * 0.2, 255 * 0.2 ) )
	self.ModelPanel:SetDirectionalLight( BOX_LEFT, Color( 255 * 0.2, 255 * 0.2, 255 * 0.2 ) )
	self.ModelPanel:SetDirectionalLight( BOX_TOP, Color( 255 * 2.3, 255 * 2.3, 255 * 2.3 ) )
	self.ModelPanel:SetDirectionalLight( BOX_BOTTOM, Color( 255 * 0.1, 255 * 0.1, 255 * 0.1 ) )

end

function PANEL:BestGuessLayout()

	local ent = self.ModelPanel:GetEntity()
	local pos = ent:GetPos()
	local ang = ent:GetAngles()

	local tab = PositionSpawnIcon( ent, pos, true )

	ent:SetAngles( ang )
	if ( tab ) then
		self.ModelPanel:SetCamPos( tab.origin )
		self.ModelPanel:SetFOV( tab.fov )
		self.ModelPanel:SetLookAng( tab.angles )
	end

end

function PANEL:FullFrontalLayout()

	local ent = self.ModelPanel:GetEntity()
	local pos = ent:GetPos()
	local campos = pos + Vector( -200, 0, 0 )

	self.ModelPanel:SetCamPos( campos )
	self.ModelPanel:SetFOV( 45 )
	self.ModelPanel:SetLookAng( ( campos * -1 ):Angle() )

end

function PANEL:AboveLayout()

	local ent = self.ModelPanel:GetEntity()
	local pos = ent:GetPos()
	local campos = pos + Vector( 0, 0, 200 )

	self.ModelPanel:SetCamPos( campos )
	self.ModelPanel:SetFOV( 45 )
	self.ModelPanel:SetLookAng( ( campos * -1 ):Angle() )

end

function PANEL:RightLayout()

	local ent = self.ModelPanel:GetEntity()
	local pos = ent:GetPos()
	local campos = pos + Vector( 0, 200, 0 )

	self.ModelPanel:SetCamPos( campos )
	self.ModelPanel:SetFOV( 45 )
	self.ModelPanel:SetLookAng( ( campos * -1 ):Angle() )

end

function PANEL:OriginLayout()

	local ent = self.ModelPanel:GetEntity()
	local pos = ent:GetPos()
	local campos = pos + vector_origin

	self.ModelPanel:SetCamPos( campos )
	self.ModelPanel:SetFOV( 45 )
	self.ModelPanel:SetLookAng( Angle( 0, -180, 0 ) )

end

function PANEL:UpdateEntity( ent )

	ent:SetEyeTarget( self.ModelPanel:GetCamPos() )

	if ( IsValid( self.TargetAnglePanel ) && !self.TargetAnglePanel:IsEditing() ) then
		self.TargetAnglePanel:SetText( tostring( ent:GetAngles() ) )
	end
	if ( IsValid( self.TargetCamAnglePanel ) && !self.TargetCamAnglePanel:IsEditing() ) then
		self.TargetCamAnglePanel:SetText( tostring( self.ModelPanel:GetLookAng() ) )
	end
	if ( IsValid( self.TargetCamPosPanel ) && !self.TargetCamPosPanel:IsEditing() ) then
		self.TargetCamPosPanel:SetText( tostring( self.ModelPanel:GetCamPos() ) )
	end

end

function PANEL:RenderIcon()

	local tab = {}
	tab.ent = self.ModelPanel:GetEntity()
	tab.cam_pos = self.ModelPanel:GetCamPos()
	tab.cam_ang = self.ModelPanel:GetLookAng()
	tab.cam_fov = self.ModelPanel:GetFOV()

	self.SpawnIcon:RebuildSpawnIconEx( tab )

end

function PANEL:SetIcon( icon )

	if ( !IsValid( icon ) ) then return end

	local model = icon:GetModelName()
	self:SetOrigin( icon )

	self.SpawnIcon:SetSize( icon:GetSize() )
	self.SpawnIcon:InvalidateLayout( true )

	local w, h = icon:GetSize()
	if ( w / h < 1 ) then
		self:SetSize( 700, 502 + 400 )
		self.LeftPanel:SetWide( 400 )
	elseif ( w / h > 1 ) then
		self:SetSize( 900, 502 - 100 )
		self.LeftPanel:SetWide( 600 )
	else
		self:SetSize( 700, 502 )
		self.LeftPanel:SetWide( 400 )
	end

	if ( !model or model == "" ) then

		self:SetModel( "error.mdl" )
		self.SpawnIcon:SetSpawnIcon( icon:GetIconName() )
		self:SetCustomIcon( true )

	else

		self:SetModel( model )
		self.SpawnIcon:SetModel( model, icon:GetSkinID(), icon:GetBodyGroup() )
		self:SetCustomIcon( false )

	end

end

function PANEL:Refresh()

	if ( !self:GetModel() ) then return end

	self.ModelPanel:SetModel( self:GetModel() )
	self.ModelPanel.LayoutEntity = function() self:UpdateEntity( self.ModelPanel:GetEntity() )  end

	local ent = self.ModelPanel:GetEntity()

	self:BestGuessLayout()
	self:SetDefaultLighting()

end

vgui.Register( "AdjItemicon", PANEL, "DPanel" )

hook.Remove("CreateMenuButtons", "ixCrafting", function(tabs)
	if (hook.Run("BuildCraftingMenu") != false) then
		tabs["crafting"] = function(container)
			container:Add("ixCrafting")
		end
	end
end)

net.Receive("ixCraftRefresh", function()
	local craftPanel = ix.gui.crafting

	if (IsValid(craftPanel)) then
		craftPanel.search:OnChange()
	end
end)
