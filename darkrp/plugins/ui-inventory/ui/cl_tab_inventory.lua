resource.AddFile("resource/fonts/Cuprum-Regular.ttf")
resource.AddFile("resource/fonts/CAT-Arena.ttf")

-- Адаптивные размеры шрифтов
local function GetAdaptiveFontSize(baseSize, minSize, maxSize)
	local width, height = ScrW(), ScrH()
	local baseWidth, baseHeight = 1920, 1080
	local multiplier = math.min(width / baseWidth, height / baseHeight)
	multiplier = math.max(0.7, math.min(1.3, multiplier))
	local adaptiveSize = baseSize * multiplier
	return math.max(minSize, math.min(maxSize, adaptiveSize))
end

local function GetResolutionMultiplier()
	local width, height = ScrW(), ScrH()
	local baseWidth, baseHeight = 1920, 1080
	local multiplier = math.min(width / baseWidth, height / baseHeight)
	-- Улучшенная адаптация для не-FullHD экранов
	multiplier = math.max(0.4, math.min(1.8, multiplier))
	return multiplier
end

local function GetAdaptiveValue(baseValue, minValue, maxValue)
	local multiplier = GetResolutionMultiplier()
	local adaptiveValue = baseValue * multiplier
	return math.max(minValue, math.min(maxValue, adaptiveValue))
end

-- Улучшенная функция для адаптивных размеров
local function GetBetterAdaptiveValue(baseValue, minValue, maxValue)
	local width, height = ScrW(), ScrH()
	local baseWidth, baseHeight = 1920, 1080
	
	-- Более точная адаптация
	local widthRatio = width / baseWidth
	local heightRatio = height / baseHeight
	local ratio = math.min(widthRatio, heightRatio)
	
	-- Дополнительная корректировка для маленьких экранов
	if ratio < 0.8 then
		ratio = ratio * 0.9
	elseif ratio > 1.2 then
		ratio = ratio * 1.1
	end
	
	local adaptiveValue = baseValue * ratio
	return math.max(minValue, math.min(maxValue, adaptiveValue))
end

local function GetAdaptivePosition(baseX, baseY, width, height)
	local multiplier = GetResolutionMultiplier()
	local adaptiveX = baseX * multiplier
	local adaptiveY = baseY * multiplier
	return adaptiveX, adaptiveY
end

local function GetAdaptiveSize(baseWidth, baseHeight, minWidth, minHeight, maxWidth, maxHeight)
	local multiplier = GetResolutionMultiplier()
	local adaptiveWidth = GetAdaptiveValue(baseWidth, minWidth, maxWidth)
	local adaptiveHeight = GetAdaptiveValue(baseHeight, minHeight, maxHeight)
	return adaptiveWidth, adaptiveHeight
end

-- Улучшенная функция для универсального размера слотов
local function GetUniversalSlotSize()
    local width, height = ScrW(), ScrH()
    local baseWidth, baseHeight = 1920, 1080
    local baseSlotSize = 88
    
    local widthRatio = width / baseWidth
    local heightRatio = height / baseHeight
    local ratio = math.min(widthRatio, heightRatio)
    
    -- Улучшенная адаптация для разных разрешений
    if ratio < 0.8 then
        ratio = ratio * 0.95 -- Дополнительное уменьшение для маленьких экранов
    elseif ratio > 1.2 then
        ratio = ratio * 1.15 -- Дополнительное увеличение для больших экранов
    end
    
    local slotSize = math.floor(baseSlotSize * ratio)
    slotSize = math.Clamp(slotSize, 40, 140) -- Расширенный диапазон
    
    return slotSize
end

-- Функция для получения адаптивного размера equipment слотов
local function GetAdaptiveEquipmentSlotSize()
    local baseSize = 64 -- Базовый размер для equipment слотов
    local width, height = ScrW(), ScrH()
    local baseWidth, baseHeight = 1920, 1080
    
    local widthRatio = width / baseWidth
    local heightRatio = height / baseHeight
    local ratio = math.min(widthRatio, heightRatio)
    
    -- Улучшенная адаптация для equipment слотов
    if ratio < 0.8 then
        ratio = ratio * 0.85
    elseif ratio > 1.2 then
        ratio = ratio * 0.95 -- Уменьшаем множитель для больших экранов
    end
    
    local slotSize = math.floor(baseSize * ratio)
    slotSize = math.Clamp(slotSize, 40, 80) -- Уменьшаем максимальный размер
    
    return slotSize
end

-- Функция для применения универсального размера к панели инвентаря
function ApplyUniversalSlotSize(panel)
    if not IsValid(panel) then return end
    
    local slotSize = GetUniversalSlotSize()
    panel.iconSize = slotSize
    
    -- Обновляем размер панели если нужно
    if panel.SetIconSize then
        panel:SetIconSize(slotSize)
    end
    
    return slotSize
end

-- Функция для применения адаптивного размера к equipment слотам
function ApplyAdaptiveEquipmentSlotSize(panel)
    if not IsValid(panel) then return end
    
    local slotSize = GetAdaptiveEquipmentSlotSize()
    panel.iconSize = slotSize
    
    -- Обновляем размер панели если нужно
    if panel.SetIconSize then
        panel:SetIconSize(slotSize)
    end
    
    return slotSize
end

local padding = ScreenScale(17)

local function Scale(size)
	return ScrH() / 1080 * size
end

local function CreateFont(font, size, weight, extended, customFont, blur)
    surface.CreateFont(font, {
        font = customFont or "CAT-Arena",
        size = size,
        extended = extended or true,
        weight = weight or 100,
        blursize = blur and 4 or false
    })

	surface.CreateFont(font .. ".blur", {
        font = customFont or "CAT-Arena",
        size = size,
        extended = extended or true,
        weight = weight or 100,
        blursize = 8
    })
end

interval_ui = interval_ui or {}

function interval_ui.DrawMaterial(materialPath, x, y, w, h, extraColor)
    local mat

    if isstring(materialPath) then
        mat = ix.util.GetMaterial(materialPath, "smooth mips")
    else
        mat = materialPath
    end
    
    if not mat or mat:IsError() then return end

    surface.SetDrawColor(extraColor or color_white)
    surface.SetMaterial(mat)
    surface.DrawTexturedRect(x, y, w, h)
end

CreateFont("interval_ui.Large", GetAdaptiveFontSize(75, 50, 100))
CreateFont("interval_ui.Settings", GetAdaptiveFontSize(35, 25, 45))
CreateFont("interval_ui.Medium", GetAdaptiveFontSize(25, 18, 32))
CreateFont("interval_ui.Button", GetAdaptiveFontSize(35, 25, 45))
CreateFont("interval_ui.Button.blur", GetAdaptiveFontSize(35, 25, 45), nil, nil, nil, true)
CreateFont("interval_ui.Medium.blur", GetAdaptiveFontSize(25, 18, 32), nil, nil, nil, true)
CreateFont("interval_ui.Medium.bold", GetAdaptiveFontSize(25, 18, 32), 500)
CreateFont("interval_ui.Small", GetAdaptiveFontSize(18, 14, 24))
CreateFont("interval_ui.Tiny", GetAdaptiveFontSize(16, 12, 20))
CreateFont("interval_ui.Notice", GetAdaptiveFontSize(22, 16, 28))

CreateFont("interval_ui.ChatFont", GetAdaptiveFontSize(25, 18, 32), 500, true, "Roboto")
CreateFont("interval_ui.ChatFontItalics", GetAdaptiveFontSize(25, 18, 32), 800, true, "Roboto")

CreateFont("interval_ui.Title", GetAdaptiveFontSize(45, 30, 60), 800, true)
CreateFont("interval_ui.Huge", GetAdaptiveFontSize(60, 40, 80), 800, true)
CreateFont("interval_ui.SubTitle", GetAdaptiveFontSize(28, 20, 36), 300, true)

CreateFont("interval_ui.Handwrite.1", GetAdaptiveFontSize(38, 25, 50), 300, true, "Sriracha Cyrillic")

--------------------------------------------------------------------------
--------------------------------------------------------------------------
--------------------------------------------------------------------------

local PLUGIN = PLUGIN or ix.plugin.Get("ui-inventory")

local CRAFT
hook.Add("InitializedPlugins", "cobalt.invnetory.InitCraftPlugin", function()
	CRAFT = ix.plugin.Get('thing-crafting')

	ix.option.Add("invIconMode", ix.type.bool, false, {
		isHidden = true,
	})
end)

local gradient = surface.GetTextureID("vgui/gradient-l")
local gradientDown = surface.GetTextureID("vgui/gradient-d")
local gradientUp = surface.GetTextureID("vgui/gradient-u")

local PANEL = {}

local openSounds = {
	"actor/dress/mvt_short_8.mp3",
	"actor/dress/mvt_short_7.mp3",
	"actor/dress/mvt_short_6.mp3",
	"actor/dress/mvt_short_5.mp3"
}

local closeSounds = {
	"actor/dress/mvt_short_4.mp3",
	"actor/dress/mvt_short_3.mp3",
	"actor/dress/mvt_short_2.mp3",
	"actor/dress/mvt_short_1.mp3"
}

function PANEL:Init()
	gui.EnableScreenClicker(true)

	if (PLUGIN.cursorX and PLUGIN.cursorY) then
		input.SetCursorPos(PLUGIN.cursorX, PLUGIN.cursorY)
	end
	
	local scrW, scrH = ScrW(), ScrH()

	self.bag_panels, self.slots = {}, {}
	local character = LocalPlayer():GetCharacter()
	local inv_equipment = character:GetEquipInventory()

	self:SetPos(0, 0)
	self:SetSize(scrW, scrH)
	self:Center()
	self:DockPadding(GetBetterAdaptiveValue(padding, 8, 30), GetBetterAdaptiveValue(padding, 8, 30), GetBetterAdaptiveValue(padding, 8, 30), GetBetterAdaptiveValue(padding, 8, 30))

	local client = LocalPlayer()
	local character = client:GetCharacter()

	self.canvas = self:Add("DTileLayout")
	self.canvasLayout = self.canvas.PerformLayout
	self.canvas.PerformLayout = nil -- we'll layout after we add the panels instead of each time one is added
	self.canvas:SetBorder(2)
	self.canvas:SetSpaceX(6)
	self.canvas:SetSpaceY(0)
	self.canvas:Dock(FILL)
	self.canvas:TDLib():ClearPaint()
	
	-- INVENTORY

	self.mainsectionPanel = self.canvas:Add('Panel')
	self.mainsectionPanel:Dock(LEFT)

	local charInfo = self.mainsectionPanel:Add("DPanel")
	charInfo:Dock(TOP)
	charInfo:DockMargin(0, GetBetterAdaptiveValue(10, 4, 18), 0, GetBetterAdaptiveValue(5, 2, 10))
	charInfo:DockPadding(GetBetterAdaptiveValue(15, 8, 25), GetBetterAdaptiveValue(10, 6, 18), GetBetterAdaptiveValue(22, 12, 35), GetBetterAdaptiveValue(13, 8, 20))
	charInfo:SetTall(GetBetterAdaptiveValue(90, 50, 140))
	charInfo:DockMargin(GetBetterAdaptiveValue(Scale(25), 12, 40), GetBetterAdaptiveValue(10, 4, 18), GetBetterAdaptiveValue(Scale(25), 12, 40), 0)
	charInfo:TDLib():ClearPaint()
		:Background(Color(15, 15, 15, 150))
		:Outline(Color(5, 5, 5, 100))
	charInfo.Paint = function(this, w, h)
		draw.RoundedBox(0, 0, 0, w, h, Color(0, 0, 0, 200))
		ix.util.DrawText(LocalPlayer():GetCharacter():GetName(), w * 0.5, h * 0.4, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.Large")
	end
	charInfo:SetCursor("hand")
	charInfo.OnMousePressed = function(this, code)
		if code == MOUSE_LEFT then
			ix.command.Send("CharDesc", text)
		end
	end

	-- local equipPanel = quickSlots:Add("ixEquipment")
	-- equipPanel:Dock(FILL)
	-- equipPanel.ForQuickSlots = true
	-- equipPanel:SetCharacter(LocalPlayer():GetCharacter())

	self.mainsectionScroll = self.mainsectionPanel:Add('DScrollPanel')
	self.mainsectionScroll:Dock(FILL)
	self.mainsectionScroll:SetPaintBackground(false)

	local vbar = self.mainsectionScroll:GetVBar()
	vbar:SetWide(0)
	vbar.btnUp:SetWide(0)
	vbar.btnDown:SetWide(0)
	vbar.btnGrip:SetWide(0)

	self.money = self.mainsectionScroll:Add("DPanel")
	self.money:SetTall(GetBetterAdaptiveValue(80, 40, 120))
	self.money:Dock(TOP)
	self.money:DockMargin(GetBetterAdaptiveValue(Scale(25), 12, 40), GetBetterAdaptiveValue(10, 4, 18), GetBetterAdaptiveValue(Scale(25), 12, 40), 0)
	self.money.Paint = function(this, w, h)
		local size = w
		draw.RoundedBox(0, (w - size) / 2, 0, size, h, Color(0, 0, 0, 200))

		local iconSize = GetBetterAdaptiveValue(48, 28, 72)
		local iconWidth = GetBetterAdaptiveValue(48, 28, 72)
		local moneyText = LocalPlayer():GetCharacter():GetMoney()
		surface.SetFont("interval_ui.Title")
		local textWidth = surface.GetTextSize(moneyText)
		local totalWidth = iconWidth + textWidth + GetBetterAdaptiveValue(10, 4, 18) -- отступ между иконкой и текстом
		local startX = (w - totalWidth) / 2

		interval_ui.DrawMaterial("interval_ui/token.png", startX, h * 0.5 - iconSize * 0.5, iconWidth, iconSize, color_white)
		ix.util.DrawText(moneyText, startX + iconWidth + GetBetterAdaptiveValue(10, 4, 18), h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, "interval_ui.Title")
	end

	self.panel = self.mainsectionScroll:Add("helix.inventory")
	self.panel:SetPos(0, 0)
	ApplyUniversalSlotSize(self.panel)
	self.panel:Dock(TOP)
	self.panel:DockMargin(GetBetterAdaptiveValue(Scale(20), 8, 35), GetBetterAdaptiveValue(10, 4, 18), 0, 0)
	-- self.panel:Dock(FILL)
	self.panel.bNoBackgroundBlur = true
	self.panel.childPanels = {}
	self.panel.Paint = function(this, w, h)
		-- draw.RoundedBox(6, 4, 0, w - 12, 28, Color(17, 17, 17, 192))
		-- ix.util.DrawText("Инвентарь", 16, 12, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, "interval_ui.Notice")
	end
	-- local invSize = self.panel:GetIconSize() * 6
	local inventory = character:GetInventory()
	self.mainsectionPanel:SetWide(GetBetterAdaptiveValue(ScrW() * 0.3, ScrW() * 0.28, ScrW() * 0.38))
	self.panel.childPanels = {}
	self.panel:SetInventory(inventory)
	-- local gridW, gridH = self.panel.gridW, self.panel.gridH
	-- self.panel:SetGridSize(gridW, gridH - 2)
	ix.gui.inv1 = self.panel
	
	-- self.panel.Think = function(this)
	-- 	for slotID, item in inv_equipment:Iter() do
	-- 		if not item.isBag then continue end
	-- 		local invW, invH = item.invWidth, item.invHeight

	-- 		if item.invHeight == 1 then
	-- 			self.panel:SetGridSize(gridW, gridH - 1)
	-- 		elseif item.invHeight == 2 then
	-- 			self.panel:SetGridSize(gridW, gridH)
	-- 		end

			-- local index = item:GetData("id")
			-- local bagInventory = index and ix.item.inventories[index]

			-- if bagInventory then
			-- 	local panel = self.canvas:Add("helix.inventory")
			-- 	panel:SetInventory(bagInventory)
			-- 	bag_panels[#bag_panels + 1] = panel
			-- 	ix.gui["inv" .. index] = panel
			-- end

			-- for x = gridX, math.min(gridX + invW - 1, FAKE_INVENTORY_WIDTH) do
			-- 	if not slots[x] then continue end

			-- 	for y = gridY, math.min(gridY + invH - 1, FAKE_INVENTORY_HEIGHT) do
			-- 		if slots[x][y] then 
			-- 			slots[x][y]:SetVisible(false)
			-- 		end
			-- 	end
			-- end

			-- gridX = gridX + invW
			-- if gridX > 6 then
			-- 	gridX = 1
			-- 	gridY = gridY + invH
			-- end
		-- end
	-- end

	local FAKE_INVENTORY_WIDTH, FAKE_INVENTORY_HEIGHT = 6, 2
	local inv_backpack_panel = self.mainsectionScroll:Add("helix.inventory")
	-- inv_backpack_panel:SetDisabled(true)
	inv_backpack_panel:SetZPos(1)
	ApplyUniversalSlotSize(inv_backpack_panel)
	inv_backpack_panel:SetSize(inv_backpack_panel.iconSize, inv_backpack_panel.iconSize)
	inv_backpack_panel:SetGridSize(FAKE_INVENTORY_WIDTH, FAKE_INVENTORY_HEIGHT)
	inv_backpack_panel.RebuildSlots = function(t)
		local bag_panels = self.bag_panels

		for i = 1, #bag_panels do
			bag_panels[i]:Remove()
			bag_panels[i] = nil
		end
			
		local gridX, gridY = 1, 1
		local slots = t.slots

		for i, v in ipairs(slots) do
			for _, v2 in ipairs(v) do
				v2:SetVisible(true)
				v2.Paint = function(this, w, h)
					surface.SetDrawColor(14, 14, 14, 200)
					surface.DrawRect(1, 1, w - 2, h - 2)

					interval_ui.DrawMaterial("interval_ui/inv_disabled_icon_2.png", 0, 0, w, h, ColorAlpha(color_white, 10), "smooth mips")
				end
			end
		end

		for slotID, item in inv_equipment:Iter() do
			if not item.isBag then continue end

			local invW, invH = item.invWidth, item.invHeight
			local index = item:GetData("id")
			local bagInventory = index and ix.item.inventories[index]

			if bagInventory then
				local panel = self.mainsectionScroll:Add("helix.inventory")
				ApplyUniversalSlotSize(panel)
				panel:SetInventory(bagInventory)
				panel:SetZPos(10)
				-- panel:SetSize(inv_backpack_panel.iconSize, inv_backpack_panel.iconSize)

				bag_panels[#bag_panels + 1] = panel
				ix.gui["inv" .. index] = panel
			end

			for x = gridX, math.min(gridX + invW - 1, FAKE_INVENTORY_WIDTH) do
				if not slots[x] then continue end

				for y = gridY, math.min(gridY + invH - 1, FAKE_INVENTORY_HEIGHT) do
					if slots[x][y] then 
						slots[x][y]:SetVisible(false)
					end
				end
			end

			gridX = gridX + invW
			if gridX > 6 then
				gridX = 1
				gridY = gridY + invH
			end
		end

		if #bag_panels > 0 then
			local gridX, gridY = inv_backpack_panel:GetPos()

			for i = 1, #bag_panels do
				local bag_panel = bag_panels[i]

				if bag_panel:IsValid() then
					bag_panel:SetPos(gridX, gridY)
					gridX = gridX + (bag_panel.gridW * bag_panel.iconSize)
				end
			end
		end
	end

	local iW, iH = self.panel:GetSize()
	local iPosX, iPosY = self.panel:GetPos()
	inv_backpack_panel:SetPos(GetBetterAdaptiveValue(Scale(20), 8, 35), self.panel.gridH * GetUniversalSlotSize() - (GetUniversalSlotSize() - GetAdaptiveValue(10, 5, 15)) + (GetUniversalSlotSize() * 2) + GetAdaptiveValue(2, 2, 4))

	ix.gui.inv_backpack_panel = inv_backpack_panel

	if (inventory) then
		self.panel:SetInventory(inventory)
	end

	ix.gui.inv1 = self.panel

	-- DRAW CHARACTER MODEL

	self.charsection = self:Add('Panel')
	self.charsection:SetWide(GetBetterAdaptiveValue(ScrW() * 0.2, ScrW() * 0.18, ScrW() * 0.28))
	self.charsection:SetTall(GetBetterAdaptiveValue(ScrH() - 100, ScrH() - 70, ScrH() - 140))
	self.charsection:Center()

	self.charmodel = self.charsection:Add('Palomino.CreateCharacter.Model')
	self.charmodel:SetModel(LocalPlayer():GetModel())
	self.charmodel:Dock(FILL)
	self.charmodel:SetTall(self.mainsectionScroll:GetTall() - 1)
	self.charmodel:SetFOV(GetBetterAdaptiveValue(4.75, 4, 6))
	self.charmodel:SetWide(GetBetterAdaptiveValue(280, 180, 400))
	self.charmodel.sequence = "idle_all_01"
	
	function self.charmodel:LayoutEntity( eEntity )
		if not self.sequence then
			if self:GetParent()._bCreated then
				eEntity:SetSequence( eEntity:LookupSequence( "pose_standing_04" ) )
			else
				eEntity:SetSequence( eEntity:LookupSequence( Sequences[ self._nSequence ] ) )
			end
		else
			eEntity:SetSequence(eEntity:LookupSequence(self.sequence))
		end

		if not self.Entity:LookupBone( "ValveBiped.Bip01_Head1" ) then return end
		if not self.Entity:LookupBone( "ValveBiped.Bip01_Spine" ) then return end

		if not self.SpecialPos then
			local vHeadPos = self.Entity:GetBonePosition( self.Entity:LookupBone( "ValveBiped.Bip01_Head1" ) )
			local vSpinePos = self.Entity:GetBonePosition( self.Entity:LookupBone( "ValveBiped.Bip01_Spine" ) )
			self:SetLookAt( vSpinePos - Vector( 0, 0, 6 ) )
			self:SetCamPos( vSpinePos - Vector( -90 * 4, -2 * 4, 0 ) )
			self.Entity:SetEyeTarget( vHeadPos + Vector( 16, 1, 0 ) )
		else
			self:SetLookAt( self.SpecialPos.lookat )
			self:SetCamPos( self.SpecialPos.pos )
		end
	end

	self.charmodel.Think = function(this)
		if this:GetModel() ~= LocalPlayer():GetModel() then
			this:SetModel(LocalPlayer():GetModel())
		end
	end

	for _, v in pairs(LocalPlayer():GetBodyGroups()) do
		self.charmodel.Entity:SetBodygroup(v.id, LocalPlayer():GetBodygroup(v.id))
	end

	-- MODEL

	-- self.charmodel.Paint = function(this, w, h)
	-- 	local ent = client
	-- 	ent:SetAngles(Angle(0,0,0))
	-- 	local cam_ang = ent:EyeAngles() + Angle(0,180,0)
	-- 	cam_ang.p = 0
	-- 	local cam_pos = ent:LocalToWorld(ent:OBBCenter()) - cam_ang:Forward() * ent:BoundingRadius() * 95
	-- 	local mX, mY = self.charsection:GetPos()
	-- 	mX = mX + padding - 55
	-- 	mY = mY + padding - 95
	-- 	local cam_fov = 0.4
		
	-- 	local draw_localplayer = nil
	-- 	if draw_localplayer == nil then
	-- 		hook.Add("ShouldDrawLocalPlayer", "helix_draw_2d_entity", function()
	-- 			if draw_localplayer == true then
	-- 				return true
	-- 			end
	-- 		end)
	-- 	end
		
	-- 	-- surface.SetDrawColor(5, 5, 5, 150)
	-- 	-- surface.SetTexture(gradientUp)
	-- 	-- surface.DrawTexturedRect(0, 0, w, h)

	-- 	-- surface.SetDrawColor(ColorAlpha(ix.faction.Get(LocalPlayer():Team()).color, 15))
	-- 	-- surface.SetTexture(gradientDown)
	-- 	-- surface.DrawTexturedRect(0, 0, w, h)

	-- 	-- draw.RoundedBox(6, 1, 1, w - 1.5, h - 1.5, Color(0, 0, 0, 120))
		
	-- 	cam.Start2D()
	-- 		render.SuppressEngineLighting(true)
	-- 			pac.DrawEntity2D(client, mX + 8, mY + 8, w, h, cam_pos, cam_ang, cam_fov, 50, 4096)
	-- 		render.SuppressEngineLighting(false)
	-- 	cam.End2D()
	-- end

	self.charmodel.PaintOver = function(this, w, h)
		if client:IsRestricted() then
			draw.RoundedBox(4, 0, 0, w, h, Color(221, 98, 76, 31))

			draw.RoundedBox(4, 20, h * 0.25 - 19, w - 40, 40, Color(5, 5, 5, 150))
			ix.util.DrawText("Твои руки связаны", w * 0.5, h * 0.25, Color(255, 238, 219), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "ixSmallFont")
			return 
		end

		if client:GetLocalVar("daily.area", nil) and timer.Exists("daily.area") then
			draw.RoundedBox(4, 20, h * 0.25 - 40, w - 40, 80, Color(5, 5, 5, 200))
			ix.util.DrawText("До завершения задания", w * 0.5, h * 0.2315, Color(255, 238, 219), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "ixSmallFont")
			ix.util.DrawText(string.ToMinutesSeconds(math.floor(timer.TimeLeft("daily.area"))), w * 0.5, h * 0.265, Color(255, 238, 219), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "ixSmallFont")
		end
	end

	if EQUIPMENT_SLOTS_WIDE == 0 then
		for _, v in ipairs(ix.equipment.slots) do
			local slot_width = v.w * EQUIPMENT_SLOT_SIZE + (v.w - 1) * ix.equipment.SLOT_GAP
			local right_edge = math.abs(v.x) + slot_width
			if right_edge > EQUIPMENT_SLOTS_WIDE then
				EQUIPMENT_SLOTS_WIDE = right_edge
			end
		end
	end

	-- right panel

	local right_panel = self.canvas:Add("Panel")
	right_panel:Dock(RIGHT)
	right_panel:DockMargin(0, GetBetterAdaptiveValue(55, 35, 80), 0, 0)
	right_panel:SetWide(GetBetterAdaptiveValue(ScrW() * 0.285, ScrW() * 0.26, ScrW() * 0.34))
	right_panel.Paint = function(this, w, h)
		draw.RoundedBox(0, 1, 1, w - 1.5, h - 1.5, Color(0, 0, 0, 200))
	end

	-- local char_sidebar = self.canvas:Add("Panel")
	-- char_sidebar:Dock(RIGHT)
	-- char_sidebar:SetWide(100)
	-- char_sidebar:DockMargin(0, 0, 25, 0)
	-- char_sidebar.Paint = function(this, w, h)
	-- 	draw.RoundedBox(0, 1, 1, w - 1.5, h - 1.5, Color(0, 0, 0, 200))
	-- end

	-- right panel

	local canvas_equipments = right_panel:Add("Panel")
	self.inv_equipment = inv_equipment
	canvas_equipments.inventory = inv_equipment
	self.canvas_equipments = canvas_equipments
	self.canvas_equipments:Dock(FILL)
	self.canvas_equipments:DockMargin(GetBetterAdaptiveValue(20, 12, 30), GetBetterAdaptiveValue(20, 12, 30), GetBetterAdaptiveValue(20, 12, 30), GetBetterAdaptiveValue(20, 12, 30))

	for _, v in ipairs(ix.equipment.slots) do
		local id = v.id
		local slot = canvas_equipments:Add("helix.equipment_slot")
		slot.equip_slot_id = id
		slot.equip_slot = v.slot
		slot.icon = v.icon
		
		-- Применяем адаптивный размер к equipment слотам
		local adaptiveSlotSize = GetAdaptiveEquipmentSlotSize()
		slot.iconSizeW = adaptiveSlotSize
		slot.iconSizeH = adaptiveSlotSize
		
		-- Адаптивные позиции слотов
		local adaptiveX = GetBetterAdaptiveValue(v.x, v.x * 0.8, v.x * 1.1)
		local adaptiveY = GetBetterAdaptiveValue(v.y, v.y * 0.8, v.y * 1.1)
		
		-- Адаптивные размеры сетки
		local adaptiveW = GetBetterAdaptiveValue(v.w, v.w * 0.9, v.w * 1.05)
		local adaptiveH = GetBetterAdaptiveValue(v.h, v.h * 0.9, v.h * 1.05)
		
		-- Сохраняем оригинальные координаты и размеры для обновления
		slot.originalX = v.x
		slot.originalY = v.y
		slot.originalW = v.w
		slot.originalH = v.h
		
		slot:SetGridSize( adaptiveW, adaptiveH, inv_equipment.id )
		slot:SetPos( adaptiveX, adaptiveY )

		if inv_equipment and inv_equipment.slots[id] then
			local item = inv_equipment.slots[id]

			slot:AddIcon( item, inv_equipment.id )
			slot:SetHelixTooltip(function(tooltip)
				ix.hud.PopulateItemTooltip(tooltip, item)
			end)

			slot.itemID = item.id
		end

		self.slots[id] = slot
	end

	-- bars

	local canvas_bars = right_panel:Add("Panel")
	canvas_bars:Dock(BOTTOM)
	canvas_bars:SetTall(GetBetterAdaptiveValue(ScrH() * 0.3, ScrH() * 0.22, ScrH() * 0.38))
	self.canvas_bars = canvas_bars

	do
		local client = LocalPlayer()

		local bar = canvas_bars:Add("helix.bar")
		bar:SetData("Здоровье", client:GetMaxHealth(), "health")
		bar:Dock(BOTTOM)
		bar:DockMargin(GetBetterAdaptiveValue(8, 4, 12), GetBetterAdaptiveValue(4, 2, 6), GetBetterAdaptiveValue(8, 4, 12), 0)
		bar:SetTall(ScreenScale(15))

		bar = canvas_bars:Add("helix.bar")
		bar:SetData("Броня", client:GetMaxArmor(), "armor")
		bar:Dock(BOTTOM)
		bar:DockMargin(GetBetterAdaptiveValue(8, 4, 12), GetBetterAdaptiveValue(4, 2, 6), GetBetterAdaptiveValue(8, 4, 12), 0)
		bar:SetTall(ScreenScale(15))

		bar = canvas_bars:Add("helix.bar")
		bar:SetData("Голод", 100, "hunger")
		bar:Dock(BOTTOM)
		bar:DockMargin(GetBetterAdaptiveValue(8, 4, 12), GetBetterAdaptiveValue(4, 2, 6), GetBetterAdaptiveValue(8, 4, 12), 0)
		bar:SetTall(ScreenScale(15))

		bar = canvas_bars:Add("helix.bar")
		bar:SetData("Жажда", 100, "thirst")
		bar:Dock(BOTTOM)
		bar:DockMargin(GetBetterAdaptiveValue(8, 4, 12), GetBetterAdaptiveValue(4, 2, 6), GetBetterAdaptiveValue(8, 4, 12), 0)
		bar:SetTall(ScreenScale(15))

		bar = canvas_bars:Add("helix.bar")
		bar:SetData("Вес", nil, "weight")
		bar:Dock(BOTTOM)
		bar:DockMargin(GetBetterAdaptiveValue(8, 4, 12), GetBetterAdaptiveValue(4, 2, 6), GetBetterAdaptiveValue(8, 4, 12), 0)
		bar:SetTall(ScreenScale(15))
	end

	-- EQUIPMENT SECTION

	self.clothing = self.canvas:Add('DPanel')
	self.clothing:Dock(LEFT)
	self.clothing:SetVisible(false)
	self.clothing:DockMargin(GetBetterAdaptiveValue(10, 4, 18), 0, 0, 0)
	self.clothing:SetWide(GetBetterAdaptiveValue(120, 70, 180))
	self.clothing.Paint = function(this, w, h)
		draw.RoundedBox(6, 1, 1, w - 1.5, h - 1.5, Color(0, 0, 0, 120))
	end

	------------ sidebar start ------------

	self.sidebar = self.canvas:Add("Panel")
	self.sidebar:Dock(LEFT)
	self.sidebar:SetVisible(false)
	self.sidebar:DockMargin(GetBetterAdaptiveValue(8, 3, 15), 0, 0, 0)
	self.sidebar:SetWide(GetBetterAdaptiveValue(60, 35, 90))
	self.sidebar:DockPadding(GetBetterAdaptiveValue(2, 1, 4), GetBetterAdaptiveValue(2, 1, 4), GetBetterAdaptiveValue(2, 1, 4), 0)

	self.sidebar_panel = self.canvas:Add("Panel")
	self.sidebar_panel:Dock(LEFT)
	self.sidebar_panel:DockMargin(GetBetterAdaptiveValue(8, 3, 15), 0, 0, 0)
	self.sidebar_panel:SetWide(0)
	self.sidebar_panel.WideAnimation = 0
	self.sidebar_panel.Paint = function(this, w, h)
		draw.RoundedBoxEx(6, 0, 1, w, h, Color(0, 0, 0, 120), false, true, false, true)

		-- draw.RoundedBox(6, 0, 2, w, 60, Color(0, 0, 0, self.sidebar_panel.WideAnimation / 3.2))
		-- ix.util.DrawText(self.sidebar.category or "", w * 0.5 - 10, 30, ColorAlpha(color_white, self.sidebar_panel.WideAnimation), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, "interval_ui.SubTitle")

		for k, v in pairs(this:GetChildren() or {}) do
			v:SetAlpha(self.sidebar_panel.WideAnimation / 2)
		end
	end
	self.sidebar.Paint = function(this, w, h)
		if self.sidebar_panel.expanded then
			draw.RoundedBoxEx(6, 1, 1, w - 1.5, h - 1.5, Color(0, 0, 0, 120), true, false, true, false)
		else
			draw.RoundedBox(6, 1, 1, w - 1.5, h - 1.5, Color(0, 0, 0, 120))
		end
	end

	------------- sidebar end --------------

	-- local equipPanel = self.clothing:Add("ixEquipment")
	-- equipPanel:Dock(FILL)
	-- equipPanel:SetCharacter(LocalPlayer():GetCharacter())

	-- local shevron = self.clothing:Add("Panel")
	-- shevron:Dock(TOP)
	-- shevron:SetTall(self.clothing:GetWide())
	-- shevron.Paint = function(this, w, h)
	-- 	interval_ui.DrawMaterial(ix.faction.Get(LocalPlayer():Team()).icon_black, 10, 10, w - 20, h - 20)
	-- end

	local weapon = client:GetActiveWeapon()

	if (IsValid(weapon) and hook.Run("CanDrawAmmoHUD", weapon) != false and weapon.DrawAmmo != false) then
		local clip = weapon:Clip1()
		local clipMax = weapon:GetMaxClip1()
		local count = client:GetAmmoCount(weapon:GetPrimaryAmmoType())
		local secondary = client:GetAmmoCount(weapon:GetSecondaryAmmoType())
		local x, y = scrW - 80, scrH - 80

		if (secondary > 0) then
			ix.util.DrawBlurAt(x, y, 64, 64)

			surface.SetDrawColor(251, 166, 75, 5)
			surface.DrawRect(x, y, 64, 64)
			surface.SetDrawColor(251, 166, 75, 3)
			surface.DrawOutlinedRect(x, y, 64, 64)

			ix.util.DrawText(secondary, x + 32, y + 32, nil, 1, 1, "ixBigFont")
		end

		local fireMode = "Автоматический"
		if clip > 0 or count > 0 and weapon.GetFireModeName and weapon:GetFireModeName() ~= "" then
			fireMode = weapon:GetFireModeName()
		end

		if (weapon:GetClass() != "weapon_slam" and clip > 0 or count > 0) then
			local ammoText = (clip == -1 or clipMax == -1) and count or clip.."/"..count

			self.ammo = self.clothing:Add('DButton')
			self.ammo:Dock(BOTTOM)
			self.ammo:DockMargin(GetBetterAdaptiveValue(6, 3, 10), 0, GetBetterAdaptiveValue(6, 3, 10), GetBetterAdaptiveValue(6, 3, 10))
			self.ammo:SetTall(GetBetterAdaptiveValue(70, 45, 100))
			self.ammo:SetText("")
			self.ammo:TDLib():ClearPaint()
				:Gradient(Color(251, 166, 75), TOP, 1, 255)
				:Gradient(Color(184, 85, 85), BOTTOM, 1, 255)
				:Gradient(Color(194, 165, 84, 98), LEFT, 1, 255)
				:Gradient(Color(184, 85, 85, 98), RIGHT, 1, 255)
				:FadeHover(Color(184, 85, 85))
			self.ammo.PaintOver = function(this, w, h)
				ix.util.DrawText(weapon.PrintName, w * 0.5, h * 0.3, nil, 1, 1, "ixMonoMediumFont")
				ix.util.DrawText(ammoText, w * 0.5, h * 0.685, nil, 1, 1, "ixMonoMediumFont")
			end
			self.ammo:SetHelixTooltip(function(tooltip)
				local title = tooltip:AddRow("title")
				title:SetImportant()
				title:SetText(weapon.PrintName)
				title:SetBackgroundColor(Color(251, 166, 75))
				title:SizeToContents()
		
				local description = tooltip:AddRow("description")
				description:SetText(Format("Патроны: %s\nРежим стрельбы: %s\n\n*Клик ЛКМ* - включить отображение запаса патронов оружия вне инвентаря", ammoText, fireMode))
				description:SizeToContents()
			end)
			self.ammo.DoClick = function()
				local curOption = ix.option.Get("drawAmmoHUD", false)

				client:Notify("Режим отображения патронов вне инвентаря " .. (curOption == true and "выключен!" or "включен"))

				ix.option.Set("drawAmmoHUD", not curOption)
			end
		end
	end

	-- DRAG N DROP SECTION

	-- local dragsection = self.canvas:Add('DPanel')
	-- dragsection:Dock(FILL)
	-- dragsection:DockMargin(6, 0, 0, 0)
	-- dragsection:SetBackgroundColor(Color(251, 166, 75, 50))
	-- dragsection.Paint = function(this, w, h)
	-- 	if dragndrop:IsDragging() then
	-- 		surface.SetDrawColor(44, 44, 44, 140)
	-- 		surface.SetTexture(gradientUp)
	-- 		surface.DrawTexturedRect(0, 0, w, h)

	-- 		surface.SetDrawColor(53, 58, 53, 100)
	-- 		surface.SetTexture(gradientDown)
	-- 		surface.DrawTexturedRect(0, 0, w, h)

	-- 		surface.SetDrawColor(0, 0, 0, 170)
	-- 		surface.DrawRect(1, 1, w - 1.5, h - 1.5)

	-- 		draw.SimpleText('ВЫБРОСИТЬ ПРЕДМЕТ', 'interval_ui.SubTitle', w * 0.5, h * 0.5, Color(255, 255, 255, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
	-- 	end
	-- end

	-- local keyboardHelp = dragsection:Add("DPanel")
	-- keyboardHelp:Dock(TOP)
	-- keyboardHelp:DockMargin(4, 0, 4, 4)
	-- keyboardHelp:SetTall(100)
	-- keyboardHelp:TDLib():ClearPaint()
	-- 	:Background(Color(117, 80, 40, 227), 6)

	-- local keyboardTip = keyboardHelp:Add("DPanel")
	-- keyboardTip:Dock(TOP)
	-- keyboardTip:SetTall(35)
	-- keyboardTip:TDLib():ClearPaint()
	-- 	:Background(Color(138, 96, 52, 227))
	-- 	:Text("Раскладка клавиш сервера - наведись мышкой для дополнительной информации", "ixSmallFont", Color(231, 231, 231), TEXT_ALIGN_TOP, 12)

	-- for k, v in ipairs(shortcuts) do
	-- 	local shortcut = TDLib("DButton", keyboardHelp)
	-- 	shortcut:Dock(LEFT)
	-- 	shortcut:SetWide(v.wide or 60)
	-- 	shortcut:DockMargin(4, 4, 4, 4)
	-- 	shortcut:ClearPaint()
	-- 		:Background(Color(141, 97, 50), 6)
	-- 		:LinedCorners(Color(189, 132, 72), 15)
	-- 		:FadeHover(Color(189, 132, 72), 15)
	-- 		:Text(v.key, "ixMediumFont", Color(231, 231, 231), TEXT_ALIGN_CENTER)

	-- 	shortcut:SetHelixTooltip(function(tooltip)
	-- 		local title = tooltip:AddRow("title")
	-- 		title:SetImportant()
	-- 		title:SetText("Клавиша " .. v.key)
	-- 		title:SetBackgroundColor(Color(251, 166, 75))
	-- 		title:SizeToContents()
	
	-- 		local description = tooltip:AddRow("description")
	-- 		description:SetText(v.tip)
	-- 		description:SizeToContents()
	-- 		description:TDLib():ClearPaint()
	-- 			:Background(Color(87, 64, 41, 227))
	-- 	end)
	-- end

	-- local lastSideTipHeader = dragsection:Add("Panel")
	-- lastSideTipHeader:Dock(TOP)
	-- lastSideTipHeader:DockMargin(4, 4, 4, 4)
	-- lastSideTipHeader:SetTall(35)
	-- lastSideTipHeader:TDLib():ClearPaint()
	-- 	:Background(Color(138, 96, 52, 227), 4)
	-- 	:Text("Последние уведомления", "ixSmallFont", Color(231, 231, 231), TEXT_ALIGN_LEFT, 12)

	-- local lastSideTip = dragsection:Add("cobalt.sidetips")
	-- lastSideTip:Dock(TOP)
	-- lastSideTip:DockMargin(5, 5, 4, 4)
	-- lastSideTip:SetDrawOnTop(false)
	-- lastSideTip.type = 1
	-- lastSideTip.isLocal = true
	-- lastSideTip.text = nil
	-- lastSideTip.Think = function(this)
	-- 	if not cobalt.LastSideTip then
	-- 		this.text = nil
	-- 		return
	-- 	end
		
	-- 	this.type = cobalt.LastSideTip.type
	-- 	this.text = cobalt.LastSideTip.title
	-- 	this.note = cobalt.LastSideTip.note
	-- 	this.time = cobalt.LastSideTip.time
	-- end

	-- local things = dragsection:Add("DPanel")
	-- things:DockMargin(4, 0, 4, 4)
	-- things:SetTall(85)
	-- things.Paint = function(this, w, h)
	-- 	surface.SetDrawColor(Color(117, 80, 40, 227))
	-- 	surface.DrawRect(0, 0, w, h)
	-- end

	-- local thing = things:Add("DLabel")
	-- thing:SetMultiline(true)
	-- thing:SetWrap(true)
	-- thing:Dock(FILL)
	-- thing:DockMargin(15, 5, 15, 5)
	-- thing:SetContentAlignment(4)
	-- thing:SetFont("ixSmallFont")
	-- thing:SetText(table.Random(Schema.invThings))

	-- local thingUpdate = dragsection:Add("DButton")
	-- thingUpdate:DockMargin(4, 0, 4, 4)
	-- thingUpdate:SetTall(38)
	-- thingUpdate:SetFont("ixSmallFont")
	-- thingUpdate:SetText("Следующий совет")
	-- thingUpdate.DoClick = function(this)
	-- 	thing:SetText(table.Random(Schema.invThings))
	-- end
	-- thingUpdate.Paint = function(this, w, h)
	-- 	surface.SetDrawColor(Color(117, 80, 40, 227))
	-- 	surface.DrawRect(0, 0, w, h)
	-- end

	-- things:Dock(BOTTOM)
	-- thingUpdate:Dock(BOTTOM)

	local character = client:GetCharacter()
	local carry = character:GetData("carry", 0)
	local color = color_white
	-- local color = color_white
	local maxWeight = ix.config.Get("maxWeight", 30)

	local w, h = self.panel:GetSize()

	self.panel:SetTall(h + 25)

	w = w - 10

	-- local weight = self.panel:Add("DPanel")
	-- 	weight:SetPos(5, h - 4)
	-- 	weight:SetSize(w, 24)
	-- 	weight.Paint = function(self, w, h)
	-- 		surface.SetDrawColor(35, 35, 35, 85)
	-- 		surface.DrawRect(1, 1, w, h)

	-- 		surface.SetDrawColor(0, 0, 0, 250)
	-- 		surface.DrawOutlinedRect(0, 0, w, h)
	-- 	end
	-- 	local bar = weight:Add("DPanel")
	-- 		bar:SetSize(w, 24)
	-- 		bar.Paint = function(self)
	-- 			surface.SetDrawColor(color)
	-- 			surface.DrawRect(4, 4, math.min(((w - 8) / maxWeight) * carry, w - 8), 16)
	-- 		end
	-- 	local barO = weight:Add("DPanel")
	-- 		barO:SetSize(w, 24)
	-- 		barO.Paint = function(self)
	-- 			surface.SetDrawColor(Color(205, 50, 50))
	-- 			if (carry > maxWeight) then
	-- 				surface.DrawRect(4, 4, math.min(((w - 8) / maxWeight) * (carry - maxWeight), w - 8), 16)
	-- 			end
	-- 		end
	-- 	local barT = weight:Add("DLabel")
	-- 		barT:SetSize(w, 24)
	-- 		barT:SetContentAlignment(5)
	-- 		barT.Think = function()
	-- 			carry = character:GetData("carry", 0)
	-- 			if (ix.option.Get("imperial", false)) then
	-- 				barT:SetText(math.Round(carry * 2.20462, 2).." lbs / "..math.Round(maxWeight * 2.20462, 2).." lbs")
	-- 			else
	-- 				barT:SetText(math.Round(carry, 2).." kg / "..maxWeight.." kg")
	-- 			end
	-- 		end

	self.currentAlpha = 0
	self.currentBlur = 0
	self:MakePopup()
	self:OnOpened()

	self.canvas.PerformLayout = self.canvasLayout
	self.canvas:Layout()

	inv_backpack_panel:RebuildSlots()

	ix.gui.charinv = self
	ix.gui.equipment_inventory = self
end

function PANEL:OnOpened()
	self:SetAlpha(0)
	
	self:CreateAnimation(0.5, {
		target = {currentAlpha = 255},
		easing = "outQuint",

		Think = function(animation, panel)
			panel:SetAlpha(panel.currentAlpha)
		end
	})

	LocalPlayer():EmitSound(openSounds[math.random(1, 4)], 30)
end

function PANEL:UpdateAdaptiveSizes()
	-- Обновляем размеры панелей
	self.mainsectionPanel:SetWide(GetBetterAdaptiveValue(ScrW() * 0.3, ScrW() * 0.28, ScrW() * 0.38))
	self.charsection:SetWide(GetBetterAdaptiveValue(ScrW() * 0.2, ScrW() * 0.18, ScrW() * 0.28))
	self.charsection:SetTall(GetBetterAdaptiveValue(ScrH() - 100, ScrH() - 70, ScrH() - 140))
	self.charmodel:SetWide(GetBetterAdaptiveValue(280, 180, 400))
	self.charmodel:SetFOV(GetBetterAdaptiveValue(4.75, 4, 6))
	
	-- Обновляем размеры слотов
	ApplyUniversalSlotSize(self.panel)
	
	-- Обновляем размеры и позиции equipment слотов
	for _, slot in pairs(self.slots or {}) do
		if IsValid(slot) then
			local adaptiveSlotSize = GetAdaptiveEquipmentSlotSize()
			slot.iconSizeW = adaptiveSlotSize
			slot.iconSizeH = adaptiveSlotSize
			
			-- Обновляем позиции и размеры сетки слотов
			if slot.originalX and slot.originalY and slot.originalW and slot.originalH then
				local adaptiveX = GetBetterAdaptiveValue(slot.originalX, slot.originalX * 0.7, slot.originalX * 1.3)
				local adaptiveY = GetBetterAdaptiveValue(slot.originalY, slot.originalY * 0.7, slot.originalY * 1.3)
				local adaptiveW = GetBetterAdaptiveValue(slot.originalW, slot.originalW * 0.8, slot.originalW * 1.2)
				local adaptiveH = GetBetterAdaptiveValue(slot.originalH, slot.originalH * 0.8, slot.originalH * 1.2)
				
				slot:SetGridSize(adaptiveW, adaptiveH, inv_equipment.id)
				slot:SetPos(adaptiveX, adaptiveY)
			end
		end
	end
	
	-- Обновляем размеры правой панели
	local right_panel = self.canvas:GetChild(3) -- Предполагаем, что это правая панель
	if IsValid(right_panel) then
		right_panel:SetWide(GetBetterAdaptiveValue(ScrW() * 0.285, ScrW() * 0.26, ScrW() * 0.34))
	end
	
	-- Обновляем размеры bars
	if self.canvas_bars then
		for _, child in pairs(self.canvas_bars:GetChildren()) do
			if IsValid(child) and child.SetTall then
				child:SetTall(GetBetterAdaptiveValue(25, 18, 32))
				child:DockMargin(GetBetterAdaptiveValue(8, 4, 12), GetBetterAdaptiveValue(4, 2, 6), GetBetterAdaptiveValue(8, 4, 12), 0)
			end
		end
	end
	
	-- Принудительно обновляем layout
	self.canvas:InvalidateLayout(true)
end

local nextHungerSound = 0
hook.Add("Think", "ixHunger", function()
	local hunger = LocalPlayer():GetHungerVar(true)

    if hunger < 20 and CurTime() > (nextHungerSound or 0) then
        local pitch = math.random(90, 110)
        LocalPlayer():EmitSound("interval/hunger.wav", 40, pitch)
        nextHungerSound = CurTime() + math.random(45, 70)
    end
end)

function PANEL:Think()
	if (self.bClosing) then
		return
	end

	local bTabDown = input.IsKeyDown(KEY_TAB)

	if (bTabDown and (self.noAnchor or CurTime() + 0.4) < CurTime() and self.anchorMode) then
		self.anchorMode = false
		-- surface.PlaySound("buttons/lightswitch2.wav")
	end

	if ((not self.anchorMode and not bTabDown) or gui.IsGameUIVisible()) then
		self:Remove()
	end

	-- Проверяем изменение разрешения экрана
	if not self.lastScreenSize then
		self.lastScreenSize = {ScrW(), ScrH()}
	else
		local currentSize = {ScrW(), ScrH()}
		if self.lastScreenSize[1] ~= currentSize[1] or self.lastScreenSize[2] ~= currentSize[2] then
			self.lastScreenSize = currentSize
			self:UpdateAdaptiveSizes()
		end
	end

	if not LocalPlayer():Alive() then return end
    if not LocalPlayer():Health() then return end
    -- if not LocalPlayer():GetThirst() then return end
    -- if not LocalPlayer():GetHunger() then return end

	local hp = math.min(100, LocalPlayer():Health())

	PLUGIN.health = math.Approach(PLUGIN.health, hp, FrameTime() * 50)
    -- PLUGIN.hunger = math.Approach(PLUGIN.hunger, LocalPlayer():GetHunger(), FrameTime() * 50)
    -- PLUGIN.thirst = math.Approach(PLUGIN.thirst, LocalPlayer():GetThirst(), FrameTime() * 50)
    PLUGIN.stamina = math.Approach(PLUGIN.stamina, LocalPlayer():GetNetVar("stm", 100), FrameTime() * 50)

    -- Звук голода
    if not self.lastHungerSound then
        self.lastHungerSound = 0
    end

    if LocalPlayer():GetNetVar("gasmask") then
        for k, v in pairs(LocalPlayer():GetCharacter():GetInventory():GetItems()) do
            if (v.gasmask) then
                if v:GetData("equip") == true then
                    filterCharge = v:GetData("filter", 300)
                end
            end
        end

        if filterCharge then
            PLUGIN.filter = math.Approach(PLUGIN.filter, filterCharge, FrameTime() * 80)
        end
    end

    if LocalPlayer():GetNWBool('customFlashlight') then
        for k, v in pairs(LocalPlayer():GetCharacter():GetInventory():GetItems()) do
            if (v.flash) then
                if v:GetData("equip") == true then
                    flashCharge = v:GetData('Charge')
                end
            end
        end

        if flashCharge then
            PLUGIN.flash = math.Approach(PLUGIN.flash, flashCharge, FrameTime() * 80)
        end
    end
end

function PANEL:OnRemove()
	self.bClosing = true
	self:SetMouseInputEnabled(false)
	self:SetKeyboardInputEnabled(false)

	CloseDermaMenus()
	gui.EnableScreenClicker(false)

	PLUGIN.cursorX, PLUGIN.cursorY = input.GetCursorPos()

	ix.gui.equipment_inventory = nil

	-- self:CreateAnimation(1 * 0.3, {
	-- 	index = 2,
	-- 	target = {currentBlur = 0},
	-- 	easing = "outQuint"
	-- })

	-- self:CreateAnimation(1 * 0.3, {
	-- 	target = {currentAlpha = 0},
	-- 	easing = "outQuint",

	-- 	-- we don't animate the blur because blurring doesn't draw things
	-- 	-- with amount < 1 very well, resulting in jarring transition
	-- 	Think = function(animation, panel)
	-- 		panel:SetAlpha(panel.currentAlpha)
	-- 	end
	-- })

	if (IsValid(ix.gui.inv1) and ix.gui.inv1.childPanels) then
		for i = 1, #ix.gui.inv1.childPanels do
			local panel = ix.gui.inv1.childPanels[i]

			if (IsValid(panel)) then
				panel:SetMouseInputEnabled(false)
				panel:SetKeyboardInputEnabled(false)
			end
		end
	end

	LocalPlayer():EmitSound(closeSounds[math.random(1, 4)], 30)
end

function PANEL:Paint(w, h)
	alphaFraction = alphaFraction or 1

	ix.util.DrawBlur(self)

	local iSize = ScrW() * 0.6
	-- interval_ui.DrawMaterial("equipment_plugin_icons/bg2.png", (w - iSize) / 2, h - iSize, iSize, iSize, ColorAlpha(color_white, 255))

	-- surface.SetDrawColor(14, 14, 14, 245)
	-- surface.SetTexture(gradientDown)
	-- surface.DrawTexturedRect(0, 0, w, h)
	
	-- surface.SetDrawColor(Color(207, 117, 33))
	-- surface.SetTexture(gradientUp)
	-- surface.DrawTexturedRect(0, 0, w, h)

	-- surface.SetDrawColor(Color(207, 117, 33, 220))
	-- surface.SetMaterial(ix.util.GetMaterial("interval_ui/background.png"))
	-- surface.DrawTexturedRect(0, 0, w, h)

	-- surface.SetDrawColor(14, 14, 14, 245)
	-- surface.SetTexture(gradientDown)
	-- surface.DrawTexturedRect(0, 0, w, h)

	surface.SetDrawColor(0, 0, 0, 170)
	surface.DrawRect(0, 0, w, h)

	ix.util.DrawText(LocalPlayer():SteamID(), GetBetterAdaptiveValue(75, 45, 110), h - GetBetterAdaptiveValue(75, 45, 110), Color(255, 255, 255, 100), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER, "interval_ui.Medium")
	
	ix.util.DrawText(os.date("%H:%M:%S"), w - GetBetterAdaptiveValue(55, 35, 80), GetBetterAdaptiveValue(75, 45, 110) * 0.7, Color(255, 255, 255, 100), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER, "interval_ui.Medium")
end

vgui.Register("ixNewInventory", PANEL, "EditablePanel")

-- Очищаем старые данные при загрузке персонажа
hook.Add("PlayerLoadedCharacter", "AmmoSaveCleanup", function(client)
	timer.Simple(5, function()
		if (IsValid(client) and client:GetCharacter()) then
			CleanupOldAmmoData(client:GetCharacter())
		end
	end)
end)

-- Хук для обновления шрифтов при изменении разрешения
hook.Add("OnScreenSizeChanged", "UpdateInventoryFonts", function()
	-- Пересоздаем шрифты с новыми размерами
	CreateFont("interval_ui.Large", GetAdaptiveFontSize(75, 50, 100))
	CreateFont("interval_ui.Settings", GetAdaptiveFontSize(35, 25, 45))
	CreateFont("interval_ui.Medium", GetAdaptiveFontSize(25, 18, 32))
	CreateFont("interval_ui.Button", GetAdaptiveFontSize(35, 25, 45))
	CreateFont("interval_ui.Button.blur", GetAdaptiveFontSize(35, 25, 45), nil, nil, nil, true)
	CreateFont("interval_ui.Medium.blur", GetAdaptiveFontSize(25, 18, 32), nil, nil, nil, true)
	CreateFont("interval_ui.Medium.bold", GetAdaptiveFontSize(25, 18, 32), 500)
	CreateFont("interval_ui.Small", GetAdaptiveFontSize(18, 14, 24))
	CreateFont("interval_ui.Tiny", GetAdaptiveFontSize(16, 12, 20))
	CreateFont("interval_ui.Notice", GetAdaptiveFontSize(22, 16, 28))
	CreateFont("interval_ui.ChatFont", GetAdaptiveFontSize(25, 18, 32), 500, true, "Roboto")
	CreateFont("interval_ui.ChatFontItalics", GetAdaptiveFontSize(25, 18, 32), 800, true, "Roboto")
	CreateFont("interval_ui.Title", GetAdaptiveFontSize(45, 30, 60), 800, true)
	CreateFont("interval_ui.Huge", GetAdaptiveFontSize(60, 40, 80), 800, true)
	CreateFont("interval_ui.SubTitle", GetAdaptiveFontSize(28, 20, 36), 300, true)
	CreateFont("interval_ui.Handwrite.1", GetAdaptiveFontSize(38, 25, 50), 300, true, "Sriracha Cyrillic")
end)
