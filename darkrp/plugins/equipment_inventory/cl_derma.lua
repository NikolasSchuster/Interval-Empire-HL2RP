local EQUIPMENT_SLOT_SIZE = ix.equipment.SLOT_SIZE
local EQUIPMENT_SLOTS_WIDE = 0
local FAKE_INVENTORY_WIDTH, FAKE_INVENTORY_HEIGHT = 6, 2

local BUTTONS = {
	"Инвентарь", "Герой", "Игроки", "Персонажи", "Настройки", "Помощь", "Конфигурация"
}

local BAR_ICONS = {
	["hunger"] = Material("equipment_plugin_icons/bar/food.png", "smooth mips"),
	["health"] = Material("equipment_plugin_icons/bar/pulse.png", "smooth mips"),
	["armor"] = Material("equipment_plugin_icons/bar/vest.png", "smooth mips"),
	["thirst"] = Material("equipment_plugin_icons/bar/water.png", "smooth mips"),
	["weight"] = Material("equipment_plugin_icons/bar/kg.png", "smooth mips")
}

hook.Remove( "PlayerButtonDown", "inventory_open", function( _, button )
	if button != KEY_I then return end

	if not IsFirstTimePredicted() then
		return
	end

	if (LocalPlayer().next_inv or 0) > CurTime() then return end
	LocalPlayer().next_inv = CurTime() + 0.3
	if IsValid(ix.gui.equipment_inventory) then ix.gui.equipment_inventory:Remove() return end
	ix.gui.equipment_inventory = vgui.Create("helix.equipment_inventory")
end)

local unused_function = function() end
local function RenderNewIcon(panel, itemTable)
	local model = string.lower(itemTable:GetModel())

	if ((itemTable.iconCam and !ICON_RENDER_QUEUE[model]) or itemTable.forceRender) then
		local iconCam = itemTable.iconCam
		iconCam = { cam_pos = iconCam.pos, cam_ang = iconCam.ang, cam_fov = iconCam.fov }
		ICON_RENDER_QUEUE[model] = true
		panel.Icon:RebuildSpawnIconEx( iconCam )
	end
end

local ExtraPaint = function(t, panelX, panelY)
	local itemTable = t.itemTable
	local exIcon = ikon:GetIcon(itemTable.uniqueID)

	if (exIcon) then
		surface.SetMaterial(exIcon)
		surface.SetDrawColor(255, 255, 255)
		surface.DrawTexturedRect(0, 0, panelX, panelY)
	else
		ikon:renderIcon( itemTable.uniqueID, itemTable.width, itemTable.height, itemTable:GetModel(), itemTable.iconCam )
	end
end

do
	local OnDropItem = function(t, bDragging, inventoryPanel, inventory, gridX, gridY)
		local item = t.itemTable


		if (!item or !bDragging) then
			return
		end

		local function InventoryAction(action, itemID, invID, data)
			net.Start("ixInventoryAction")
			net.WriteString(action) net.WriteUInt(itemID, 32) net.WriteUInt(invID, 32) net.WriteTable(data or {})
			net.SendToServer()
		end

		if (!IsValid(inventoryPanel)) then
			local inventoryID = t.inventoryID

			if (inventoryID) then
				InventoryAction("drop", item.id, inventoryID, {})
			end
		elseif (inventoryPanel:IsAllEmpty(gridX, gridY, item.width, item.height, t)) then
			local oldX, oldY = t.gridX, t.gridY

			if inventoryPanel.isEquipment then
				if inventoryPanel.equip_slot ~= item.equip_slot then return end

				net.Start("ixEquipmentInventoryEquip")
					net.WriteUInt(inventoryPanel.equip_slot_id, 8)
					net.WriteUInt(item.id, 32)
				net.SendToServer()
			elseif oldX != gridX or oldY != gridY or t.inventoryID != inventoryPanel.invID then
				t:Move(gridX, gridY, inventoryPanel)
			end
		elseif (inventoryPanel.combineItem) then
			local combineItem = inventoryPanel.combineItem
			local inventoryID = combineItem.invID

			if (inventoryID) then
				combineItem.player = LocalPlayer()
					if (combineItem.functions.combine.sound) then
						surface.PlaySound(combineItem.functions.combine.sound)
					end

					InventoryAction("combine", combineItem.id, inventoryID, {item.id})
				combineItem.player = nil
			end
		end
	end

	local invalid_color = Color(200, 0, 0)
	local combine_data = { 0 }

	vgui.Register("helix.inventory", {
		Init = function(self)
			self.btnClose:Remove()
			self.btnMaxim:Remove()
			self.btnMinim:Remove()
			self.lblTitle:Remove()
			self:DockPadding(0, 0, 0, 0)
		end,

		GetPadding = function() return 0 end,
		SetIcon = unused_function,
		Think = unused_function,
		Paint = unused_function,
		OnMousePressed = unused_function,
		OnMouseReleased = unused_function,
		PerformLayout = unused_function,

		SetDisabled = function(self, result)
			if result == true then
				self.OnTransfer = function() return false end
			end

			self.disabled = result
		end,

		PaintOver = function(self, w, h)
			if self.disabled then self.previewPanel = nil return end
			local panel = self.previewPanel

			if panel and panel:IsValid() then
				local droppable = dragndrop.GetDroppable()

				if droppable then
					local itemPanel = droppable[1]

					if itemPanel and itemPanel:IsValid() then
						self:PaintDragPreview(w, h, self.previewX, self.previewY, itemPanel)
					end
				end
			end

			self.previewPanel = nil
		end,

		PaintDragPreview = function(self, width, height, mouseX, mouseY, itemPanel)
			local item = itemPanel:GetItemTable()
			if not item then return end

			local iconSize = self.iconSize
			local dropX = math.ceil((mouseX - 4 - (itemPanel.gridW - 1) * 32) / iconSize)
			local dropY = math.ceil((mouseY - (itemPanel.gridH - 1) * 32) / iconSize)
			local hoveredPanel = vgui.GetHoveredPanel()

			if hoveredPanel and hoveredPanel:IsValid() and hoveredPanel != itemPanel and hoveredPanel.GetItemTable then
				local hoveredItem = hoveredPanel:GetItemTable()

				if hoveredItem then
					local info = hoveredItem.functions.combine
					combine_data[1] = item.id

					if (info and info.OnCanRun and info.OnCanRun(hoveredItem, combine_data) != false) then
						local color = derma.GetColor("Info", self, invalid_color)
						surface.SetDrawColor(color.r, color.g, color.b, 20)
						surface.DrawRect( hoveredPanel.x, hoveredPanel.y, hoveredPanel:GetWide(), hoveredPanel:GetTall() )
						self.combineItem = hoveredItem
						return
					end
				end
			end

			self.combineItem = nil
			local inventory = ix.item.inventories[self.invID]

			if inventory then
				local invWidth, invHeight = inventory:GetSize()

				if (dropX < 1 or dropY < 1 or dropX + itemPanel.gridW - 1 > invWidth or dropY + itemPanel.gridH - 1 > invHeight) then
					return
				end
			end

			local bEmpty = true

			for x = 0, itemPanel.gridW - 1 do
				for y = 0, itemPanel.gridH - 1 do
					bEmpty = self:IsEmpty(dropX + x, dropY + y, itemPanel)
					if not bEmpty then goto finish end
				end
			end

			::finish::
			local color = derma.GetColor(bEmpty and "Success" or "Error", self, invalid_color)
			surface.SetDrawColor( color.r, color.g, color.b, 20 )
			surface.DrawRect( (dropX - 1) * iconSize + 4, (dropY - 1) * iconSize, item.width * iconSize, item.height * iconSize )
		end,

		BuildSlots = function(self)
			local iconSize = self.iconSize
			local slots = self.slots
			if not slots then slots = {} end

			for i, v in ipairs(slots) do
				for _, v2 in ipairs(v) do v2:Remove() end
				slots[i] = nil
			end

			local main_color = color_white
			local function PaintSlot(t, w, h)
				if self.disabled then
					surface.SetDrawColor(25, 25, 25, 5)
					surface.DrawRect(1, 1, w - 2, h - 2)

					interval_ui.DrawMaterial("interval_ui/inv_disabled_icon_2.png", 0, 0, w, h, ColorAlpha(color_white, 5), "smooth mips")
				else
					surface.SetDrawColor(14, 14, 14, 200)
					surface.DrawRect(1, 1, w - 2, h - 2)
				end
			end

			for x = 1, self.gridW do
				slots[x] = {}

				for y = 1, self.gridH do
					local slot = self:Add("DPanel")
					slot:SetZPos(-999)
					slot.gridX = x
					slot.gridY = y
					slot:SetPos((x - 1) * iconSize + 4, (y - 1) * iconSize)
					slot:SetSize(iconSize, iconSize)
					slot.Paint = PaintSlot

					slots[x][y] = slot
				end
			end

			self.slots = slots
		end,

		SetInventory = function(self, inventory)
			local invWidth, invHeight = inventory:GetSize()
			self.invID = inventory:GetID()

			self:SetSize(self.iconSize, self.iconSize)
			self:SetGridSize(invWidth, invHeight)

			if self.disabled then return end
			if not inventory.slots then return end
			for x, items in pairs(inventory.slots) do
				for y, data in pairs(items) do
					if (!data.id) then continue end

					local item = ix.item.instances[data.id]

					if (item and !IsValid(self.panels[item.id])) then
						local icon = self:AddIcon(item:GetModel() or "models/props_junk/popcan01a.mdl", x, y, item.width, item.height, item:GetSkin())

						if (IsValid(icon)) then
							icon:SetHelixTooltip(function(tooltip)
								ix.hud.PopulateItemTooltip(tooltip, item)
							end)

							self.panels[item.id] = icon
						end
					end
				end
			end
		end,

		AddIcon = function(self, model, x, y, w, h, skin)
			local iconSize = self.iconSize

			w = w or 1
			h = h or 1

			if (self.slots[x] and self.slots[x][y]) then
				local panel = self:Add("ixItemIcon")
				panel:SetSize(w * iconSize, h * iconSize)
				panel:SetZPos(999)
				panel:InvalidateLayout(true)
				panel:SetModel(model, skin)
				panel:SetPos(self.slots[x][y]:GetPos())
				panel.gridX, panel.gridY, panel.gridW, panel.gridH = x, y, w, h
				panel.OnDrop = OnDropItem
				local oldPaint = panel.Paint
				panel.Paint = function(self, w, h)
					oldPaint(self, w, h)

					if self.itemTable.image then
						local mat = nil

						if isstring(self.itemTable.image) then
							mat = ix.util.GetMaterial(self.itemTable.image)
						else
							mat = self.itemTable.image
						end

						if mat and not mat:IsError() then
							interval_ui.DrawMaterial(mat, 0, 0, w, h, ColorAlpha(color_white, 255), "smooth mips")
							self.Icon:SetVisible(false)
						end
					else
						self.Icon:SetVisible(true)
					end
				end

				local inventory = ix.item.inventories[self.invID]

				if (!inventory) then
					return
				end

				local itemTable = inventory:GetItemAt(panel.gridX, panel.gridY)
				panel:SetInventoryID(inventory:GetID())
				panel:SetItemTable(itemTable)

				if (self.panels[itemTable:GetID()]) then
					self.panels[itemTable:GetID()]:Remove()
				end

				if (itemTable.exRender) then
					panel.Icon:SetVisible(false)
					panel.ExtraPaint = ExtraPaint
				else
					RenderNewIcon(panel, itemTable)
				end

				panel.slots = {}

				for i = 0, w - 1 do
					for i2 = 0, h - 1 do
						local slot = self.slots[x + i] and self.slots[x + i][y + i2]

						if (IsValid(slot)) then
							slot.item = panel
							panel.slots[#panel.slots + 1] = slot
						else
							for _, v in ipairs(panel.slots) do
								v.item = nil
							end

							panel:Remove()

							return
						end
					end
				end

				return panel
			end
		end
	}, "ixInventory")
end

surface.CreateFont("helix.barTitle", { font = "Roboto", size = ScreenScale(10), extended = true, weight = 100 })

vgui.Register("helix.bar", {
	Init = function(self)
		self:Dock(TOP) self:SetTall(48)
		self:DockMargin(0, 0, 0, 8)

		self.main_color = color_white
		self.max = 100
		self.title = "None"
	end,

	SetData = function(self, title, max, bar_identifier)
		self.title, self.max = title, max
		self.icon = BAR_ICONS[bar_identifier]

		if bar_identifier == "weight" then
			local client = LocalPlayer()

			if client.GetWeight then
				local maxWeight = ix.config.Get("maxWeight") + client:GetWeightAddition()
				self.get_value = function() return math.Clamp(client:GetNetVar("invWeight", 0) / maxWeight, 0, 1) end
				self.max = maxWeight
			else
				self.get_value = function() return 0.5 end
				self.max = 100
			end
		else
			for _, v in ipairs(ix.bar.list) do
				if v.identifier == bar_identifier then
					self.get_value = v.GetValue
					break
				end
			end
		end
	end,

	Paint = function(self, w, h)
		local color = self.main_color
		local icon = self.icon

		if icon then
			local iconSize = h * 0.6

			surface.SetDrawColor(color.r, color.g, color.b, 255)
			surface.SetMaterial( icon )
			surface.DrawTexturedRect( 18, (h - iconSize) / 2, iconSize, iconSize )
		end

		-- bar
		local value = self.get_value and self.get_value() or 0
		local wide, tall = w - h - 20, 25
		local x, y = h + 8, (h - tall) * 0.5

		surface.SetDrawColor(32, 32, 32, 150)
		surface.DrawRect(x + 10, y + 15, wide - 20, 10)

		surface.SetDrawColor(color.r, color.g, color.b, 250)
		surface.DrawRect(x + 10, y + 15, (wide - 20) * value, 10)

		-- bar text
		local showValue = value * self.max

		-- if math.Round(showValue) == 99 then
		-- 	showValue = 100
		-- end

		local value_text = string.format("%s: %d/%d", self.title, math.Round(showValue), self.max)
		surface.SetFont("interval_ui.Small")
		local tw, th = surface.GetTextSize(value_text)
		surface.SetTextColor(color.r, color.g, color.b)
		surface.SetTextPos((w - tw) * 0.5 + h * 0.5, 3)
		surface.DrawText(value_text)
	end,
}, "Panel")

do
		local OnDropItem = function(t, dropped, inventoryPanel, new_inventory, gridX, gridY)
		if not dropped then return end
		local item = t.itemTable

		if not IsValid(inventoryPanel) then
			net.Start("ixEquipmentInventoryDrop")
				net.WriteUInt(t.itemTable.id, 32)
			net.SendToServer()
		elseif not inventoryPanel.isEquipment and inventoryPanel:IsAllEmpty(gridX, gridY, item.width, item.height, t) and t.inventoryID != inventoryPanel.invID then
			if hook.Run("EquipmentInventory_MoveItem", item, ix.item.inventories[t.inventoryID], new_inventory) == false then return end

			net.Start("ixEquipmentInventoryMove")
				net.WriteUInt(item.id, 32)
				net.WriteUInt(inventoryPanel.invID, 32)
				net.WriteUInt(gridX, 6) net.WriteUInt(gridY, 6)
			net.SendToServer()
		end
	end

	local function InventoryAction(action, itemID, data)
		net.Start("ixEquipmentInventoryAction")
			net.WriteUInt(itemID, 32) net.WriteString(action) net.WriteTable(data or {})
		net.SendToServer()
	end

	local DoRightClick = function(t)
		local itemTable = t.itemTable
		local inventory = t.inventoryID

		if (itemTable and inventory) then
			itemTable.player = LocalPlayer()
			local menu = DermaMenu()

			for k, v in SortedPairs(itemTable.functions) do
				if (k == "drop" or k == "combine" or (v.OnCanRun and v.OnCanRun(itemTable) == false)) then
					continue
				end

				-- is Multi-Option Function
				if (v.isMulti) then
					local subMenu, subMenuOption = menu:AddSubMenu(L(v.name or k), function()
						itemTable.player = LocalPlayer()
							local send = true

							if (v.OnClick) then
								send = v.OnClick(itemTable)
							end

							if (v.sound) then
								surface.PlaySound(v.sound)
							end

							if (send != false) then
								InventoryAction(k, itemTable.id)
							end
						itemTable.player = nil
					end)
					subMenuOption:SetImage(v.icon or "icon16/brick.png")

					if (v.multiOptions) then
						local options = isfunction(v.multiOptions) and v.multiOptions(itemTable, LocalPlayer()) or v.multiOptions

						for _, sub in pairs(options) do
							subMenu:AddOption(L(sub.name or "subOption"), function()
								itemTable.player = LocalPlayer()
									local send = true

									if (sub.OnClick) then
										send = sub.OnClick(itemTable)
									end

									if (sub.sound) then
										surface.PlaySound(sub.sound)
									end

									if (send != false) then
										InventoryAction(k, itemTable.id, sub.data)
									end
								itemTable.player = nil
							end)
						end
					end
				else
					menu:AddOption(L(v.name or k), function()
						itemTable.player = LocalPlayer()
							local send = true

							if (v.OnClick) then
								send = v.OnClick(itemTable)
							end

							if (v.sound) then
								surface.PlaySound(v.sound)
							end

							if (send != false) then
								InventoryAction(k, itemTable.id)
							end
						itemTable.player = nil
					end):SetImage(v.icon or "icon16/brick.png")
				end
			end

			local info = itemTable.functions.drop

			-- if (info and info.OnCanRun and info.OnCanRun(itemTable) != false) then
			-- 	menu:AddOption(L(info.name or "drop"), function()
			-- 		itemTable.player = LocalPlayer()
			-- 			local send = true

			-- 			if (info.OnClick) then
			-- 				send = info.OnClick(itemTable)
			-- 			end

			-- 			if (info.sound) then
			-- 				surface.PlaySound(info.sound)
			-- 			end

			-- 			if (send != false) then
			-- 				InventoryAction("drop", itemTable.id)
			-- 			end
			-- 		itemTable.player = nil
			-- 	end):SetImage(info.icon or "icon16/brick.png")
			-- end

			menu:Open()
			itemTable.player = nil
		end
	end

	vgui.Register("helix.equipment_slot", {
		Init = function(self)
			self.isEmpty = true
			self.isEquipment = true

			self:SetSize(EQUIPMENT_SLOT_SIZE, EQUIPMENT_SLOT_SIZE)
			self:SetPos(0, 0)
			self:Receiver("ixInventoryItem", self.ReceiveDrop)
		end,

		Paint = function(self, w, h)
			surface.SetDrawColor(25, 25, 25, 225)
			surface.DrawRect(0, 0, w, h)
			
			local character = LocalPlayer():GetCharacter()
			local inv_equipment = character:GetEquipInventory()

			if self.isEmpty then
				local icon = self.icon
				if not icon then return end
				
				local iconSizeW = w * 0.7
				local iconSizeH = h * 0.7

				if self.iconSizeW then
					iconSizeW = self.iconSizeW
				end

				if self.iconSizeH then
					iconSizeH = self.iconSizeH
				end

				local color = color_white
				surface.SetDrawColor( color )
				surface.SetMaterial( icon )
				surface.DrawTexturedRect( (w - iconSizeW) / 2, (h - iconSizeH) / 2, iconSizeW, iconSizeH )
			else
				local color = color_white

				surface.SetDrawColor( color.r, color.g, color.b )
				surface.DrawOutlinedRect(0, 0, w, h, 2)
			end
		end,

		SetGridSize = function(self, w, h, invID)
			local addictiveW = w > 1 and ix.equipment.SLOT_GAP or 0
			self.gridW, self.gridH = w, h
			self.invID = invID
			self:SetSize((w * EQUIPMENT_SLOT_SIZE) + addictiveW, h * EQUIPMENT_SLOT_SIZE)
		end,

		PaintOver = function(self, w, h)
			local panel = self.previewPanel

			if panel and panel:IsValid() and self.isEmpty then
				if panel.itemTable.equip_slot ~= self.equip_slot then
					surface.SetDrawColor(255, 0, 0, 40)
				else
					surface.SetDrawColor(0, 255, 0, 40)
				end
				surface.DrawRect(0, 0, w, h)
				-- self:PaintDragPreview(w, h, self.previewX, self.previewY, panel)
			end

			self.previewPanel = nil
		end,

		PaintDragPreview = function(self, w, h, mouseX, mouseY, itemPanel) end,
		IsEmpty = function(self) return self.isEmpty end,
		IsAllEmpty = function(self) return self.isEmpty end,
		OnTransfer = function(self, _, _, _, _, oldParent)
			return false
		end,
		ReceiveDrop = function(self, panels, bDropped, menuIndex, x, y)
			local itemIcon = panels[1]

			if (!IsValid(itemIcon)) then
				self.previewPanel = nil
				return
			end

			if bDropped then
				local character = LocalPlayer():GetCharacter()
				local inv_equipment = character:GetEquipInventory()
				
				local dropX, dropY

				if not self.isEquipment then
					dropX = math.ceil((x - 4 - (panel.gridW - 1) * 32) / self.iconSize)
					dropY = math.ceil((y - (panel.gridH - 1) * 32) / self.iconSize)
				end

				itemIcon:OnDrop(true, self, dropX, dropY)
				self.previewPanel = nil

				self:AddIcon( itemIcon.itemTable, inv_equipment.id )
			else
				self.previewPanel = itemIcon
				self.previewX = x
				self.previewY = y
			end
		end,

		AddIcon = function(self, itemTable, invID)
			self.isEmpty = false

			local panel = self:Add("ixItemIcon")
			panel:SetSize(self:GetSize())
			panel:SetZPos(999)
			panel:InvalidateLayout(true)
			panel:SetModel(itemTable:GetModel(), itemTable:GetSkin())
			panel:SetPos(0, 0)
			panel.equip_slot = self.equip_slot
			panel.equip_slot_id = self.equip_slot_id
			panel.isEquipment = true
			panel.gridW, panel.gridH = itemTable.width, itemTable.height
			panel.DoRightClick = DoRightClick
			panel.Paint = unused_function

			panel:SetInventoryID(invID)
			panel:SetItemTable(itemTable)
			panel.OnDrop = OnDropItem

			if (itemTable.exRender) then
				panel.Icon:SetVisible(false)
				panel.ExtraPaint = ExtraPaint
			else
				RenderNewIcon(panel, itemTable)
			end

			self.item = panel
			return panel
		end
	}, "Panel")
end

vgui.Register("helix.equipment_inventory", {
	Init = function(self)
		if EQUIPMENT_SLOTS_WIDE == 0 then
			for _, v in ipairs(ix.equipment.slots) do
				local slot_width = v.w * EQUIPMENT_SLOT_SIZE + (v.w - 1) * ix.equipment.SLOT_GAP
				local right_edge = math.abs(v.x) + slot_width
				if right_edge > EQUIPMENT_SLOTS_WIDE then
					EQUIPMENT_SLOTS_WIDE = right_edge
				end
			end
		end

		self.bag_panels, self.slots = {}, {}
		self:SetSize(ScrW(), ScrH())
		self:MakePopup()
		self:SetFocusTopLevel(true)
		self:ParentToHUD()

		local character = LocalPlayer():GetCharacter()
		local inv_equipment = character:GetEquipInventory()
		self.inv_equipment = inv_equipment

		local inventory = character:GetInventory()
		local money_str = string.Comma( character:GetMoney(), " " )

		local canvas = self:Add("Panel")
		canvas:Dock(FILL)
		canvas.PerformLayout = function(t, w, h)
			local children = t:GetChildren()
			if #children < 3 then return end

			-- money_label
			local element, element2, element3 = children[1], children[2], children[3]
			local sw, sh = element2:GetSize()
			local tall = (draw.GetFontHeight("ixChatFont") + 8) * 9

			surface.SetFont(element.font)
			local tw, th = surface.GetTextSize(money_str)
			element:SetSize(sw - 10, th)

			local totalHeight = (th + sh + element3:GetTall() + tall) + #BUTTONS * 4
			local y = (h - totalHeight) * 0.5

			element:SetPos( 37, y )
			y = y + th + 8

			-- ixInventory main
			element2:SetPos(32, y)
			y = y + sh

			-- ixInventory backpack
			element3:SetPos(32, y)
			y = y + element3:GetTall() + 8

			local bag_panels = self.bag_panels

			if #bag_panels > 0 then
				local gridX, gridY = element3:GetPos()

				for i = 1, #bag_panels do
					local bag_panel = bag_panels[i]

					if bag_panel:IsValid() then
						bag_panel:SetPos(gridX, gridY)
						gridX = gridX + (bag_panel.gridW * bag_panel.iconSize)
					end
				end
			end

			-- buttons_canvas
			local buttons_canvas = self.buttons_canvas

			if buttons_canvas then
				buttons_canvas:SetSize(sw, tall)
				buttons_canvas:SetPos(32, y)
			end

			-- canvas_equipments
			local canvas_equipments = self.canvas_equipments

			if canvas_equipments then
				tall = h * 0.5 - 32
				totalHeight = (tall + tall) + 8 * 2
				y = (h - totalHeight) * 0.5

				canvas_equipments:SetSize( EQUIPMENT_SLOTS_WIDE, tall )
				canvas_equipments:SetPos( w - canvas_equipments:GetWide() - 32, y )

				-- canvas_bars
				local canvas_bars = self.canvas_bars
				if not canvas_bars then return end

				canvas_bars:SetSize(w * 0.35, tall)
				canvas_bars:SetPos( w - canvas_bars:GetWide() - 32, y + tall + 8 )

				-- player_model
				local player_model = self.player_model
				if not player_model then return end

				player_model:SetPos( 32 + sw + 8, 32 )
				player_model:SetSize( w - 32 - sw - 32 - canvas_bars:GetWide() - 16, h - 64 )
			end
		end

		local main_color = color_white
		local money_label = canvas:Add("Panel")
		money_label.font = "ixBigFont"
		money_label.Paint = function(t, w, h)
			surface.SetFont(t.font)
			local tw, th = surface.GetTextSize(money_str)

			-- local wide, tall = tw + 16, th + 8
			surface.SetDrawColor(25, 25, 25, 225)
			surface.DrawRect(0, 0, w, h)
			-- surface.DrawRect( (w - wide) * 0.5, (h - tall) * 0.5, wide, tall )

			surface.SetTextColor(main_color.r, main_color.g, main_color.b)
			surface.SetTextPos((w - tw) * 0.5, (h - th) * 0.5)
			surface.DrawText(money_str)
		end

		local inv_panel = canvas:Add("helix.inventory")
		inv_panel.childPanels = {}
		inv_panel:SetInventory(inventory)
		ix.gui.inv1 = inv_panel

		local inv_backpack_panel = canvas:Add("helix.inventory")
		inv_backpack_panel:SetDisabled(true)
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
				for _, v2 in ipairs(v) do v2:SetVisible(true) end
			end

			for slotID, item in inv_equipment:Iter() do
				if not item.isBag then continue end

				local invW, invH = item.invWidth, item.invHeight
				local index = item:GetData("id")
				local bagInventory = index and ix.item.inventories[index]

				if bagInventory then
					local panel = canvas:Add("helix.inventory")
					panel:SetInventory(bagInventory)
					bag_panels[#bag_panels + 1] = panel
					ix.gui["inv" .. index] = panel
				end

				for x = gridX, math.min(gridX + invW - 1, FAKE_INVENTORY_WIDTH) do
					if not slots[x] then continue end

					for y = gridY, math.min(gridY + invH - 1, FAKE_INVENTORY_HEIGHT) do
						if slots[x][y] then slots[x][y]:SetVisible(false) end
					end
				end

				gridX = gridX + invW
				if gridX > 6 then
					gridX = 1
					gridY = gridY + invH
				end
			end

			if bag_panels[1] ~= nil then canvas:InvalidateLayout(true) end
		end

		ix.gui.inv_backpack_panel = inv_backpack_panel

		local buttons_canvas = canvas:Add("Panel")
		self.buttons_canvas = buttons_canvas
		buttons_canvas.PerformLayout = function(t, w, h)
			local children = t:GetChildren()
			local len = #children
			local border = 8
			local x, y = border, 0
			local RowHeight = 0
			local MaxWidth = w - border
			local wide = (w * 0.5) - border - (border * 0.5)

			for i = 1, len do
				local panel = children[i]

				if x + wide > MaxWidth then
					x = border
					y = y + RowHeight + 8
					RowHeight = 0
				end

				panel:SetSize(wide, 32)

				if i == len and i % 2 == 1 then
					panel:SetPos(( w - wide ) * 0.5, y)
				else
					panel:SetPos(x, y)
					x = x + wide + 8
					RowHeight = math.max( RowHeight, 32 )
				end
			end
		end

		do
			local bg_button = ix.util.GetMaterial("equipment_plugin_icons/button_bg.png")
			local buttonPaint = function(t, w, h)
				surface.SetMaterial(bg_button) surface.SetDrawColor(255,255,255,255) surface.DrawTexturedRect(0, 0, w, h)
			end

			for k, v in ipairs(BUTTONS) do
				local button = buttons_canvas:Add("DButton")
				button:SetText(v)
				button:SetFont("ixMenuButtonFontSmall")
				button:SetTextColor(color_white)
				button.DoClick = function() end
				button.Paint = buttonPaint
			end
		end

		local canvas_equipments = canvas:Add("Panel")
		canvas_equipments.inventory = inv_equipment
		self.canvas_equipments = canvas_equipments

		for _, v in ipairs(ix.equipment.slots) do
			local id = v.id
			local slot = canvas_equipments:Add("helix.equipment_slot")
			slot.equip_slot_id = id
			slot.equip_slot = v.slot
			slot.icon = v.icon
			slot.iconSizeW = v.iconSizeW
			slot.iconSizeH = v.iconSizeH
			slot:SetGridSize( v.w, v.h, inv_equipment.id )
			slot:SetPos( v.x, v.y )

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

		local canvas_bars = canvas:Add("Panel")
		self.canvas_bars = canvas_bars

		-- Шкала
		do
			local client = LocalPlayer()

			local bar = canvas_bars:Add("helix.bar")
			bar:SetData("Здоровье", client:GetMaxHealth(), "health")

			bar = canvas_bars:Add("helix.bar")
			bar:SetData("Броня", client:GetMaxArmor(), "armor")

			bar = canvas_bars:Add("helix.bar")
			bar:SetData("Голод", 100, "hunger")

			bar = canvas_bars:Add("helix.bar")
			bar:SetData("Жажда", 100, "thirst")

			bar = canvas_bars:Add("helix.bar")
			bar:SetData("Вес", nil, "weight")
		end

		local player_model = canvas:Add("ixModelPanel")
		self.player_model = player_model
		-- player_model:SetFOV(64)
		player_model:SetAlpha(255)
		player_model.UpdateModel = function(t)
			local client = LocalPlayer()

			-- local character = client:GetCharacter()
			-- t:SetModel(character.model or client:GetModel(), character.vars.skin or character:GetData("skin", 0))
			t:SetModel(client:GetModel(), client:GetSkin())

			for i = 0, (client:GetNumBodyGroups() - 1) do
				t.Entity:SetBodygroup(i, client:GetBodygroup(i))
			end
		end
		player_model.FitFOV = function(t)
			local entity = t.Entity
			local mins, maxs = entity:GetRenderBounds()
			local height = math.abs(maxs.z) + math.abs(mins.z) + 8
			local distance = t:GetCamPos():Length()

			t:SetFOV(math.deg(2 * math.atan(height / (2 * distance))))
		end
		player_model:UpdateModel()
		player_model:FitFOV()

		inv_backpack_panel:RebuildSlots()
	end,

	Paint = function(self, w, h)
		derma.SkinFunc("PaintMenuBackground", self, w, h, 1)
	end,

	OnKeyCodePressed = function(self, key)
		if (key == KEY_I) then
			LocalPlayer().next_inv = CurTime() + 0.3
			self:Remove()
		end
	end
}, "EditablePanel")