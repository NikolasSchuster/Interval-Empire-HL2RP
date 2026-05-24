local matClose = Material("shenesis/accessory/close.png", "noclamp smooth")
local matList = Material("shenesis/accessory/list.png", "noclamp smooth")
local matPrevious = Material("shenesis/accessory/previous.png", "noclamp smooth")
local matStop = Material("shenesis/accessory/stop.png", "noclamp smooth")
local matSearch = Material("shenesis/accessory/search.png", "noclamp smooth")

local th, m, m5
local scale

local cacheL = {}
local cacheC = {}

local function L(s, ...)
	if (cacheL[s]) then
		return cacheL[s]
	end

	local tx = SH_ACC.Language[s] or s

	local a = {...}
	if (#a > 0) then
		return string.format(tx, ...)
	else
		cacheL[s] = tx
		return tx
	end
end
SH_ACC._L = L

local function C(s)
	if (cacheC[s]) then
		return cacheC[s]
	else
		local c = SH_ACC.Style[s]
		cacheC[s] = c

		return c
	end
end
SH_ACC._C = C

function SH_ACC:Label(t, f, c, p)
	local l = vgui.Create("DLabel", p)
	l:SetText(t)
	l:SetFont(f)
	l:SetColor(c)
	l:SizeToContents()

	return l
end

function SH_ACC:PaintScroll(panel)
	local styl = self.Style

	local scr = panel:GetVBar()
	scr.Paint = function(_, w, h)
		draw.RoundedBox(4, 0, 0, w, h, styl.bg)
	end

	scr.btnUp.Paint = function(_, w, h)
		draw.RoundedBox(4, 2, 0, w - 4, h - 2, styl.inbg)
	end
	scr.btnDown.Paint = function(_, w, h)
		draw.RoundedBox(4, 2, 2, w - 4, h - 2, styl.inbg)
	end

	scr.btnGrip.Paint = function(me, w, h)
		draw.RoundedBox(4, 2, 0, w - 4, h, styl.inbg)

		if (vgui.GetHoveredPanel() == me) then
			draw.RoundedBox(4, 2, 0, w - 4, h, styl.hover2)
		end

		if (me.Depressed) then
			draw.RoundedBox(4, 2, 0, w - 4, h, styl.hover2)
		end
	end
end

function SH_ACC:CreateAccIcon(acc, bg)
	local mdl = bg:Add("ixItemIcon")
	mdl:SetZPos(1)
	mdl:Dock(FILL)
	mdl:DockMargin(1, 1, 1, 1)
	mdl:InvalidateLayout(true)
	mdl:SetModel(acc.mdl, acc.skin)
	mdl:SetHelixTooltip(function(tooltip)
		local name = tooltip:AddRow("name")
		name:SetText(acc.name or "Нет названия")
		name:SizeToContents()

		local description = tooltip:AddRow("description")
		description:SetText(acc.description or "Нет описания")
		description:SizeToContents()
	end)

	return mdl
end

function SH_ACC:TextEntry(parent)
	local tent = vgui.Create("DTextEntry", parent)
	tent:SetTextColor(C"text")
	tent:SetCursorColor(C"text")
	tent:SetFont("ixSmallFont")
	tent:SetDrawLanguageID(false)
	tent.Paint = function(me, w, h)
		draw.RoundedBox(4, 0, 0, w, h, C"bg")

		if (me:HasFocus()) then
			draw.RoundedBox(4, 0, 0, w, h, C"hover")
		end
		me:DrawTextEntryText(me:GetTextColor(), me:GetHighlightColor(), me:GetCursorColor())
	end

	return tent
end

function SH_ACC:NumSlider(parent)
	local slider = vgui.Create("DNumSlider", parent)
	slider.TextArea:SetTextColor(C"text")
	slider.TextArea:SetFont("ixSmallFont")
	slider.TextArea:SetDrawLanguageID(false)
	slider.TextArea:SetCursorColor(C"text")
	slider.Label:SetVisible(false)
	slider.Slider.Paint = function(me, w, h)
		draw.RoundedBox(0, 0, h * 0.5 - 1, w, 2, C"bg")
	end
	slider.Slider.Knob.Paint = function(me, w, h)
		draw.RoundedBox(4, 0, 0, w, h, C"header")

		if (me.Hovered) then
			surface.SetDrawColor(C"hover")
			surface.DrawRect(0, 0, w, h)
		end

		if (me:IsDown()) then
			surface.SetDrawColor(C"hover")
			surface.DrawRect(0, 0, w, h)
		end
	end

	return slider
end

function SH_ACC:Menu()
	local styl = self.Style

	if (IsValid(_SH_ACC_MENU)) then
		_SH_ACC_MENU:Remove()
	end

	scale = math.Clamp(ScrH() / 1080, 0.7, 1)

	local th = 48 * scale
	local m = th * 0.25

	local cancel = vgui.Create("DPanel")
	cancel:SetDrawBackground(false)
	cancel:StretchToParent(0, 0, 0, 0)
	cancel:MoveToFront()
	cancel:MakePopup()

	local pnl = vgui.Create("DPanel")
	pnl:SetDrawBackground(false)
	pnl:SetSize(20, 1)
	pnl.AddOption = function(me, text, callback)
		surface.SetFont("ixSmallFont")
		local wi, he = surface.GetTextSize(text)
		wi = wi + m * 2
		he = he + m

		me:SetWide(math.max(wi, me:GetWide()))
		me:SetTall(pnl:GetTall() + he)

		local btn = vgui.Create("DButton", me)
		btn:SetText(text)
		btn:SetFont("ixSmallFont")
		btn:SetColor(styl.text)
		btn:Dock(TOP)
		btn:SetSize(wi, he)
		btn.Paint = function(me, w, h)
			surface.SetDrawColor(styl.menu)
			surface.DrawRect(0, 0, w, h)

			if (me.Hovered) then
				surface.SetDrawColor(styl.hover)
				surface.DrawRect(0, 0, w, h)
			end

			if (me:IsDown()) then
				surface.SetDrawColor(styl.hover)
				surface.DrawRect(0, 0, w, h)
			end
		end
		btn.DoClick = function(me)
			callback()
			pnl:Close()
		end
	end
	pnl.Open = function(me)
		me:SetPos(gui.MouseX(), gui.MouseY())
		me:MakePopup()
	end
	pnl.Close = function(me)
		if (me.m_bClosing) then
			return end

		me.m_bClosing = true
		me:AlphaTo(0, 0.1, 0, function()
			me:Remove()
		end)
	end
	_SH_ACC_MENU = pnl

	cancel.OnMouseReleased = function(me, mc)
		pnl:Close()
	end
	cancel.Think = function(me)
		if (!IsValid(pnl)) then
			me:Remove()
		end
	end

	return pnl
end

function SH_ACC:MakeFrame(title, isEditor)
	scale = math.Clamp(ScrH() / 1080, 0.7, 1)

	local th = 48 * scale
	local m = th * 0.25
	local m5 = m * 0.5

	local bg

	if isEditor and isEditor == true then
		bg = vgui.Create("DFrame")
		bg:SetSize(ScrW(), ScrH())
		bg:TDLib():ClearPaint()
	else
		bg = vgui.Create("DPanel")
		bg:SetSize(ScrW(), ScrH())
		-- self:SetTitle("")
		bg:MakePopup()
		bg:Center()
		bg:SetCursor("crosshair")
		bg:TDLib():ClearPaint()
			:Background(Color(39, 39, 39, 33), 1)
			:FadeHover(Color(46, 32, 32, 157))
			:Outline(Color(50, 51, 50, 161), 2)

		bg.OnMousePressed = function(this)
			this:Remove()
		end
	end


	local pnl = vgui.Create("EditablePanel", bg)
	pnl:SetPos(100, 100)
	pnl.Paint = function(me, w, h)
		if (me.m_fCreateTime) then
			Derma_DrawBackgroundBlur(me, me.m_fCreateTime)
		end

		draw.RoundedBox(4, 0, 0, w, h, C"bg")
	end
	pnl.Close = function(me)
		if (me.m_bClosing) then
			return end

		me.m_bClosing = true
		me:AlphaTo(0, 0.1, 0, function()
			me:Remove()

			if IsValid(bg) then
				bg:Remove()
			end
		end)

		me:OnClose()
	end
	pnl.OnClose = function()
	end

		th = 48 * scale
		m = th * 0.25
		m5 = m * 0.5

		local header = vgui.Create("DPanel", pnl)
		header:SetTall(th)
		header:Dock(TOP)
		header.Paint = function(me, w, h)
			draw.RoundedBoxEx(4, 0, 0, w, h, C"header", true, true, false, false)
		end

			local titlelbl = self:Label(title or "", "SH_ACC.Larger", C"text", header)
			titlelbl:Dock(FILL)
			titlelbl:DockMargin(m, 0, 0, 0)

			local close = vgui.Create("DButton", header)
			close:SetText("")
			close:SetWide(th)
			close:Dock(RIGHT)
			close.Paint = function(me, w, h)
				if (me.Hovered) then
					draw.RoundedBoxEx(4, 0, 0, w, h, C"close_hover", false, true, false, false)
				end

				if (me:IsDown()) then
					draw.RoundedBoxEx(4, 0, 0, w, h, C"hover", false, true, false, false)
				end

				surface.SetDrawColor(me:IsDown() and C"text_down" or C"text")
				surface.SetMaterial(matClose)
				surface.DrawTexturedRectRotated(w * 0.5, h * 0.5, 16 * scale, 16 * scale, 0)
			end
			close.DoClick = function(me)
				pnl:Close()
			end

	pnl.SetTitle = function(me, tx)
		titlelbl:SetText(tx)
	end

	return pnl
end

function SH_ACC:CreateFonts(sc)
	local font = self.Font
	local font_bold = self.FontBold

	local sizes = {
		[12] = "Small",
		[16] = "Medium",
		[20] = "Large",
		[24] = "Larger",
		[32] = "Largest",
	}

	for s, n in pairs (sizes) do
		surface.CreateFont("SH_ACC." .. n, {font = font, size = s * sc})
		surface.CreateFont("SH_ACC." .. n .. "B", {font = font_bold, size = s * sc})
	end
end

function SH_ACC:ShowAdjustMenu(acc, contents, ilist)
	if (IsValid(_SH_ACC_ADJUST_MENU)) then
		_SH_ACC_ADJUST_MENU:QuickSave()
		_SH_ACC_ADJUST_MENU:Remove()
	end

	local MySelf = LocalPlayer()
	local fact = MySelf:SH_GetAccessoryAdjustFactor()
	local mdl = acc.mdl

	scale = math.Clamp(ScrH() / 1080, 0.7, 1)
	local th = 48 * scale
	local m = th * 0.25
	local m5 = m * 0.5

	local w = ilist:GetWide()

	ilist:Dock(NODOCK)
	ilist:MoveTo(-(ilist:GetWide() + m * 2), ilist.y, 0.2)

	local apnl = vgui.Create("DScrollPanel", contents)
	apnl:SetSize(w, contents:GetTall() - m * 2)
	apnl:SetPos(w, m)
	apnl:MoveTo(m, apnl.y, 0.2, nil, nil, function()
		apnl:Dock(FILL)
	end)
	apnl.Close = function(me)
		if (me.m_bClosing) then
			return end

		me.m_bClosing = true

		-- Save immediately
		me:QuickSave()

		apnl:Dock(NODOCK)
		apnl:MoveTo(apnl:GetWide() + m * 2, apnl.y, 0.2)

		ilist:MoveTo(m, ilist.y, 0.2, nil, nil, function()
			ilist:Dock(FILL)
			apnl:Remove()
		end)
	end
	apnl.Think = function(me)
		if (me.m_fNetworkIn and CurTime() >= me.m_fNetworkIn) then
			MySelf:SH_BroadcastAdjustment(mdl)
			MySelf:SH_SaveAdjustments()
			me.m_fNetworkIn = nil
		end
	end
	apnl.QuickSave = function(me)
		if (me.m_fNetworkIn) then
			me.m_fNetworkIn = 0
			me:Think()
		end
	end
	_SH_ACC_ADJUST_MENU = apnl

		local top = vgui.Create("DPanel", apnl)
		top:SetDrawBackground(false)
		top:SetTall(32 * scale)
		top:Dock(TOP)
		top:DockMargin(0, 0, 0, 0)

			local btn = vgui.Create("DImageButton", top)
			btn:SetImage("shenesis/accessory/previous.png")
			btn:SetWide(top:GetTall())
			btn:Dock(LEFT)
			btn:DockMargin(-6 * scale, 0, 0, 0)
			btn.DoClick = function(me)
				apnl:Close()
			end
			btn.DoRightClick = btn.DoClick
			if (!self.DisableKeyShortcuts) then
				btn.Think = function(me)
					if (input.IsMouseDown(MOUSE_4)) then
						btn:DoClick()
					end
				end
			end

		local pnl = vgui.Create("DPanel", apnl)
		pnl:SetTall(64 * scale)
		pnl:Dock(TOP)
		pnl:DockMargin(0, m5, 0, 0)
		pnl:DockPadding(m5, m5, m5, m5)
		pnl.Paint = function(me, w, h)
			draw.RoundedBox(4, 0, 0, w, h, C"inbg")
		end

			local lbl = self:Label(L"adjust" .. " - " .. acc.name, "SH_ACC.LargerB", C"text", pnl)
			lbl:Dock(TOP)

			local lbl = self:Label(L"adjust_desc", "ixSmallFont", C"text", pnl)
			lbl:SetAutoStretchVertical(true)
			lbl:SetWrap(true)
			lbl:Dock(TOP)

		timer.Simple(0.1, function()
			if (!IsValid(pnl)) then
				return end

			pnl:SizeToChildren(true, true)
		end)

		local nosave = false
		local adjustments = {}
		local function AddAdjustMenu(tx, ad, fc, de)
			tx = L(tx)
			fc = fc or 1
			de = de or 0

			local adj = vgui.Create("DPanel", apnl)
			adj:SetTall(64 * scale)
			adj:Dock(TOP)
			adj:DockMargin(0, m5, 0, 0)
			adj:DockPadding(m5, m5, m5, m5)
			adj.Paint = pnl.Paint

			for _, c in ipairs ({"x", "y", "z"}) do
				local id = ad .. c

				local lbl = self:Label(tx .. " " .. c:upper(), "ixSmallFont", C"text", adj)
				lbl:Dock(TOP)

				local slider = self:NumSlider(adj)
				slider:Dock(TOP)
				slider:SetMinMax(de + -fact * fc, de + fact * fc)
				slider.m_fDefault = de
				table.insert(adjustments, slider)

				if (MySelf.SH_AccessoryAdjust and MySelf.SH_AccessoryAdjust[mdl]) then
					slider:SetValue(MySelf.SH_AccessoryAdjust[mdl][id] or de)
				else
					slider:SetValue(de)
				end

				slider.OnValueChanged = function(me, val)
					val = math.Clamp(val, -fact, fact)

					if (!MySelf.SH_AccessoryAdjust) then
						MySelf.SH_AccessoryAdjust = {}
					end

					if (!MySelf.SH_AccessoryAdjust[mdl]) then
						MySelf.SH_AccessoryAdjust[mdl] = {
							[id] = val,
						}
					else
						MySelf.SH_AccessoryAdjust[mdl][id] = val
					end

					MySelf.SH_AccessoryAdjust[mdl][ad] = nil

					if (nosave) then
						return end

					apnl.m_fNetworkIn = CurTime() + 0.5
				end
			end

			timer.Simple(0, function()
				if (!IsValid(adj)) then
					return end

				adj:SizeToChildren(true, true)
			end)
		end

		local function ShowAdjustElements()
			AddAdjustMenu("translate", "p", self.IndividiualAdjustFactor.translate)
			AddAdjustMenu("rotate", "a", self.IndividiualAdjustFactor.rotate)
			AddAdjustMenu("scale", "s", self.IndividiualAdjustFactor.scale, 1)
		end

		ShowAdjustElements()

		local reset = vgui.Create("DButton", apnl)
		reset:SetText(L"reset_adjustments")
		reset:SetColor(C"text")
		reset:SetFont("ixSmallFont")
		reset:SetTall(draw.GetFontHeight(reset:GetFont()) + m5)
		reset:Dock(TOP)
		reset:DockMargin(0, m5, 0, 0)
		reset.Paint = function(me, w, h)
			draw.RoundedBox(4, 0, 0, w, h, C"inbg")

			if (me.Hovered) then
				surface.SetDrawColor(C"hover")
				surface.DrawRect(0, 0, w, h)
			end

			if (me:IsDown()) then
				surface.SetDrawColor(C"hover")
				surface.DrawRect(0, 0, w, h)
			end
		end
		reset.DoClick = function(me)
			MySelf:SH_ResetAdjustments(mdl)

			nosave = true
			for _, v in ipairs (adjustments) do
				v:SetValue(v.m_fDefault)
			end
			nosave = false
		end
end

function SH_ACC:ShowConfirmMenu(title, text, callback)
	if (IsValid(_SH_ACC_CONFIRM)) then
		_SH_ACC_CONFIRM:Remove()
	end

	scale = math.Clamp(ScrH() / 1080, 0.7, 1)
	local wi, he = 300 * scale, 160 * scale
	
	local th = 48 * scale
	local m = th * 0.25
	local m5 = m * 0.5

	local cancel = vgui.Create("DPanel")
	cancel:SetDrawBackground(false)
	cancel:StretchToParent(0, 0, 0, 0)
	cancel:MoveToFront()
	cancel:MakePopup()

	local pnl = SH_ACC:MakeFrame(L(title))
	pnl:SetSize(wi, he)
	pnl:Center()
	pnl:MakePopup()
	pnl.m_fCreateTime = SysTime()
	_SH_ACC_CONFIRM = pnl

	cancel.OnMouseReleased = function(me, mc)
		if (mc == MOUSE_LEFT) then
			pnl:Close()
		end
	end
	cancel.Think = function(me)
		if (!IsValid(pnl)) then
			me:Remove()
		end
	end

		local th = 48 * scale
		local m = th * 0.25

		local body = vgui.Create("DPanel", pnl)
		body:SetDrawBackground(false)
		body:Dock(FILL)
		body:DockPadding(m, 0, m, m)

			local tx
			if (istable(text)) then
				tx = L(unpack(text))
			else
				tx = L(text)
			end

			local tx = self:Label(tx, "ixSmallFont", C"text", body)
			tx:SetContentAlignment(5)
			tx:Dock(FILL)

			local btns = vgui.Create("DPanel", body)
			btns:SetDrawBackground(false)
			btns:Dock(BOTTOM)

				local yes = vgui.Create("DButton", btns)
				yes:SetText(L"yes")
				yes:SetColor(C"text")
				yes:SetFont("ixSmallFont")
				yes:Dock(FILL)
				yes.Paint = function(me, w, h)
					draw.RoundedBox(4, 0, 0, w, h, C"inbg")

					if (me.Hovered) then
						surface.SetDrawColor(C"hover")
						surface.DrawRect(0, 0, w, h)
					end

					if (me:IsDown()) then
						surface.SetDrawColor(C"hover")
						surface.DrawRect(0, 0, w, h)
					end
				end
				yes.DoClick = function()
					pnl:Close()
					callback()
				end

				local no = vgui.Create("DButton", btns)
				no:SetText(L"no")
				no:SetColor(C"text")
				no:SetFont("ixSmallFont")
				no:Dock(RIGHT)
				no:DockMargin(m, 0, 0, 0)
				no.Paint = yes.Paint
				no.DoClick = function()
					pnl:Close()
				end

	pnl.OnFocusChanged = function(me, gained)
		if (!gained) then
			timer.Simple(0, function()
				if (!IsValid(me) or vgui.GetKeyboardFocus() == entry) then
					return end

				me:Close()
			end)
		end
	end

	pnl:SetWide(math.max(tx:GetWide() + m * 2, pnl:GetWide()))
	pnl:CenterHorizontal()

	no:SetWide(pnl:GetWide() * 0.5 - m * 1.5)

	pnl:SetAlpha(0)
	pnl:AlphaTo(255, 0.1)
end

local mdlcam_pos = CreateClientConVar("sh_acc_campos", "50 50 50", true, false)
local mdlcam_lookat = CreateClientConVar("sh_acc_lookat", "0 0 40", true, false)
local mdlcam_fov = CreateClientConVar("sh_acc_fov", "30", true, false)
local mdlcam_ang = CreateClientConVar("sh_acc_angle", "0", true, false)

function SH_ACC:ChangeEquipment(id, eq)
	net.Start("SH_ACC_CHANGE")
		net.WriteString(id)
		net.WriteBool(eq)
	net.SendToServer()

	surface.PlaySound("shenesis/generic_cloth_movement" .. math.random(1, 16) .. ".ogg")
end

function SH_ACC:ShowBuyMenu()
	if (IsValid(_SH_ACC_BUYMENU)) then
		_SH_ACC_BUYMENU:Remove()
	end

	local curcat
	local previewing

	local MySelf = LocalPlayer()
	scale = math.Clamp(ScrH() / 1080, 0.7, 1)
	self:CreateFonts(scale)

	local wi, he = ScrW() * 0.8, ScrH() * 0.9
	
	-- Определяем переменные для отступов
	local th = 48 * scale
	local m = th * 0.25
	local m5 = m * 0.5

	local title = "Косметические предметы"
	local swep = MySelf:SH_HasAccessoryChanger()
	if (!MySelf:SH_NearAccessoryVendor() and swep) then
		title = swep:GetPrintName()
	end

	-- Создаем фоновую панель в стиле Elections
	local bg = vgui.Create("DPanel")
	bg:SetSize(ScrW(), ScrH())
	bg:MakePopup()
	bg:Center()
	bg:SetCursor("crosshair")
	bg:TDLib():ClearPaint()
		:Background(Color(39, 39, 39, 33), 1)
		:FadeHover(Color(46, 32, 32, 157))
		:Outline(Color(50, 51, 50, 161), 2)

	local frame = vgui.Create("EditablePanel")
	frame:SetSize(wi, he)
	frame:Center()
	frame:MakePopup()
	frame:TDLib():ClearPaint()
		:Blur()
		:Background(Color(15, 15, 15, 180), 8)
	
	-- Закрываем фоновую панель при закрытии основного окна
	frame.OnRemove = function()
		if IsValid(bg) then
			bg:Remove()
		end
	end

	bg.OnMousePressed = function(this)
		this:Remove()
		frame:Remove()
	end

	frame.OnClose = function(me)
		if (previewing) then
			if (!MySelf:SH_HasAccessoryEquipped(previewing[1])) then
				MySelf:SH_RemoveAccessory(previewing[1])
			end
			previewing = nil
		end

		if (IsValid(_SH_ACC_MENU)) then
			_SH_ACC_MENU:Remove()
		end
		if (IsValid(_SH_ACC_CONFIRM)) then
			_SH_ACC_CONFIRM:Remove()
		end
		if (IsValid(_SH_ACC_ADJUST_MENU)) then
			_SH_ACC_ADJUST_MENU:QuickSave()
			_SH_ACC_ADJUST_MENU:Remove()
		end
	end
	frame.m_bEscaping = false
	frame.Think = function(me)
		if (input.IsKeyDown(KEY_ESCAPE)) then
			if (frame.m_bEscaping) then
				return end

			frame.m_bEscaping = true

			gui.HideGameUI()
			timer.Simple(0, function()
				gui.HideGameUI()
			end)

			local focus = vgui.GetKeyboardFocus()
			if (IsValid(focus) and focus:GetName() == "DTextEntry") then
				focus:KillFocus()
				TextEntryLoseFocus()
				return
			end

			me:Remove()
		else
			frame.m_bEscaping = false
		end
	end
	_SH_ACC_BUYMENU = frame

	-- Заголовок в стиле Elections
	local header = frame:Add("DPanel")
	header:Dock(TOP)
	header:SetTall(56)
	header:TDLib():ClearPaint()
		:Text(title, "cobalt.SubTitle", color_white, TEXT_ALIGN_CENTER, 0)

	local body = frame:Add("Panel")
	body:DockMargin(50, 25, 50, 50)
	body:Dock(FILL)

	local contents = vgui.Create("DPanel", body)
	contents:SetDrawBackground(false)
	contents:SetWide(wi - 100)
	contents:Dock(FILL)
	contents:DockPadding(20, 20, 20, 20)
	contents.m_iBorder = 20
	frame.m_Contents = contents

	-- Контейнер для карточек аксессуаров в стиле Elections
	local cardsContainer = contents:Add("DScrollPanel")
	cardsContainer:SetTall(555)
	cardsContainer:Dock(FILL)
	
	local cardsLayout = cardsContainer:Add("DIconLayout")
	cardsLayout:Dock(TOP)
	cardsLayout:SetSpaceX(15)
	cardsLayout:SetSpaceY(15)
	cardsLayout:DockMargin(15, 20, 10, 0)
	
	-- Стилизация контейнера карточек
	cardsContainer:TDLib():ClearPaint()
		:Background(Color(25, 25, 25, 200), 6)

	local ilist = cardsLayout
	ilist.Think = function()
		local hover = vgui.GetHoveredPanel()
		if (IsValid(hover) and hover.m_Accessory and !frame.m_bClosing) then
			if (!MySelf:SH_HasAccessoryEquipped(hover.m_Accessory.id)) then
				if (previewing and !MySelf:SH_HasAccessoryEquipped(previewing[1])) then
					MySelf:SH_RemoveAccessory(previewing[1])
				end

				previewing = {hover.m_Accessory.id, hover.m_Accessory.slots}
				local cs = MySelf:SH_AddAccessory(previewing[1], true)
				if (IsValid(cs)) then
					_SH_ACC_BUYMENU.m_PreviewModel = cs
				end
			end
		else
			if (previewing) then
				if (MySelf:SH_HasAccessoryEquipped(previewing[1])) then
					previewing = nil
				else
					MySelf:SH_RemoveAccessory(previewing[1])
					previewing = nil
				end
			end
		end

		_SH_ACC_BUYMENU.m_Previewing = previewing
	end

	local function AddAccessoryPanel(acc, title, slot)
		-- Создаем карточку аксессуара в стиле Elections
		local card = cardsLayout:Add("DButton")
		card:SetText("")
		card:SetSize(280, 200)
		card.charid = acc and acc.id or nil
		card.m_Accessory = acc
		card.isSelected = acc and MySelf:SH_HasAccessoryEquipped(acc.id) or false
		
		-- Стилизация карточки с пульсацией для выбранных
		local pulseTime = 0
		
		-- card.Think = function(this)
		-- 	if this.isSelected then
		-- 		pulseTime = pulseTime + FrameTime() * 2
		-- 	end
		-- end
		
		card:TDLib():ClearPaint()
			:Background(card.isSelected and Color(23, 26, 31, 150) or Color(35, 35, 35, 200), 8)
			:FadeHover(Color(45, 45, 45, 255))
			:Outline(Color(60, 60, 60, 100), 1)
		
		-- Пульсирующий эффект для выбранных
		if card.isSelected then
			card.PaintOver = function(this, w, h)
				local pulseAlpha = math.sin(pulseTime) * 0.3 + 0.7
				draw.RoundedBox(8, 0, 0, w, h, Color(100, 200, 100, pulseAlpha * 20))
			end
		end

		-- Имя аксессуара
		local nameLabel = card:Add("DLabel")
		nameLabel:SetPos(20, 15)
		nameLabel:SetSize(240, 25)
		nameLabel:SetText(acc and acc.name or L(SH_ACC.SlotText[slot]))
		nameLabel:SetFont("cobalt.SubTitle")
		nameLabel:SetTextColor(color_white)
		
		-- Описание аксессуара
		-- if acc and acc.description then
		-- 	local descLabel = card:Add("DLabel")
		-- 	descLabel:SetPos(20, 45)
		-- 	descLabel:SetSize(240, 40)
		-- 	descLabel:SetText(acc.description)
		-- 	descLabel:SetFont("cobalt.Small")
		-- 	descLabel:SetTextColor(Color(180, 180, 180))
		-- 	descLabel:SetWrap(true)
		-- 	descLabel:SetAutoStretchVertical(true)
		-- end
		
		-- Иконка аксессуара
		if acc then
			local iconPanel = card:Add("DPanel")
			iconPanel:SetPos(20, 80)
			iconPanel:SetSize(90, 90)
			iconPanel:TDLib():ClearPaint()
				:Background(Color(30, 30, 30, 200), 4)
				:Outline(Color(50, 50, 50, 100), 1)
			
			SH_ACC:CreateAccIcon(acc, iconPanel)
		end
		
		-- Информация о цене/статусе
		local statusLabel = card:Add("DLabel")
		statusLabel:SetPos(20, 45)
		statusLabel:SetSize(170, 20)
		statusLabel:SetFont("cobalt.Notice")
		statusLabel:SetTextColor(Color(200, 200, 200))
		
		-- Обновление статуса
		statusLabel.Update = function(me)
			if not acc then
				me:SetText("Нет аксессуара")
				return
			end
			
			local tx = SH_ACC.formatMoney(acc.price)
			local col = SH_ACC.CanAfford(LocalPlayer(), acc.price) and Color(100, 255, 100) or Color(255, 100, 100)
			
			if acc.isUnique then
				tx = "Уникальный предмет"
				col = Color(255, 215, 0)
			elseif acc.inGame then
				tx = "Можно купить в игре"
				col = Color(100, 200, 255)
			elseif MySelf:SH_HasAccessory(acc.id) then
				local eq = MySelf:SH_HasAccessoryEquipped(acc.id)
				tx = eq and "Надето" or "В инвентаре"
				col = eq and Color(100, 255, 100) or Color(255, 255, 100)
			end
			
			me:SetText(tx)
			me:SetTextColor(col)
		end
		
		-- Индикатор выбранного
		if card.isSelected then
			local selectedIcon = card:Add("DLabel")
			selectedIcon:SetPos(245, 15)
			selectedIcon:SetSize(30, 20)
			selectedIcon:SetText("✓")
			selectedIcon:SetFont("cobalt.Medium")
			selectedIcon:SetTextColor(Color(100, 255, 100))
		end
		
		-- Контейнер для кнопок действий
		if acc then
			local buttonsContainer = card:Add("DPanel")
			buttonsContainer:SetPos(120, 80)
			buttonsContainer:SetSize(150, 120)
			buttonsContainer:SetDrawBackground(false)
			
			local haveacc = MySelf:SH_HasAccessory(acc.id)
			local haveitem = MySelf:SH_HasAccessoryItem(acc.id)
			local isEquipped = MySelf:SH_HasAccessoryEquipped(acc.id)
			
			-- Функция для создания кнопки с цветом
			local function CreateActionButton(text, action, color)
				local btn = buttonsContainer:Add("ixMenuButton")
				btn:SetText(text)
				btn:SetTall(25)
				btn:Dock(TOP)
				btn:DockMargin(0, 2, 0, 0)
				btn:SetFont("cobalt.Small")
				btn.DoClick = action
				
				-- Применяем цвет в стиле Elections
				btn:TDLib():ClearPaint()
					:Background(color, 4)
					:FadeHover(Color(color.r + 20, color.g + 20, color.b + 20, 255), 4)
				
				return btn
			end
			
			-- Основные действия
			if haveitem or haveacc then
				if isEquipped or haveitem then
					CreateActionButton("Настроить", function()
						self:ShowAdjustMenu(acc, contents, cardsLayout)
					end, Color(100, 150, 200, 200)) -- Синий для настроек
					
					-- Кнопка сброса настроек
					if MySelf.SH_AccessoryAdjust and MySelf.SH_AccessoryAdjust[acc.mdl] then
						CreateActionButton("Сбросить", function()
							MySelf:SH_ResetAdjustments(acc.mdl)
						end, Color(150, 100, 100, 200)) -- Красноватый для сброса
					end
				elseif haveacc then
					CreateActionButton("Надеть", function()
						self:ChangeEquipment(acc.id, true)
					end, Color(100, 200, 100, 200)) -- Зеленый для надевания
				end
				
				-- Кнопка снятия
				if haveacc and not haveitem and isEquipped then
					CreateActionButton("Снять", function()
						self:ChangeEquipment(acc.id, false)
					end, Color(200, 100, 100, 200)) -- Красный для снятия
				end
				
				-- Кнопка продажи
				if MySelf:SH_CanSellAccessories() and MySelf:SH_NearAccessoryVendor() then
					CreateActionButton("Продать", function()
						SH_ACC:ShowConfirmMenu("Подтверждение", {"Продать " .. acc.name .. " за " .. SH_ACC.formatMoney(math.Round(acc.price * MySelf:SH_GetAccessorySellFrac())) .. "?"}, function()
							net.Start("SH_ACC_SELL")
								net.WriteString(acc.id)
							net.SendToServer()
							surface.PlaySound("ambient/levels/labs/coinslot1.wav")
						end)
					end, Color(200, 150, 50, 200)) -- Золотой для продажи
				end
			else
				-- Кнопка покупки
				if not MySelf:SH_HasAccessory(acc.id) and MySelf:SH_NearAccessoryVendor() and not acc.inGame and not acc.isUnique then
					CreateActionButton("Купить", function()
						if MySelf:DonateFunds() <= acc.price then
							LocalPlayer():Notify("Недостаточно средств!")
							return
						end
						
						SH_ACC:ShowConfirmMenu("Подтверждение", {"Купить " .. acc.name .. " за " .. SH_ACC.formatMoney(acc.price) .. "?"}, function()
							net.Start("SH_ACC_PURCHASE")
								net.WriteString(acc.id)
							net.SendToServer()
							surface.PlaySound("ambient/levels/labs/coinslot1.wav")
						end)
					end, Color(50, 200, 50, 200)) -- Ярко-зеленый для покупки
				end
			end
			
			-- Кнопка осмотра (всегда доступна)
			CreateActionButton("Осмотреть", function()
				local itemMenu = vgui.Create("ixREItemPopup")
				itemMenu:Populate({replacements = acc.mdl, skin = acc.skin, name = acc.name}, true)
			end, Color(120, 120, 120, 200)) -- Серый для осмотра
		end
		
		-- Обновление статуса
		card.Think = function(this)
			if statusLabel and statusLabel.Update then
				statusLabel:Update()
			end
		end
		
		return card
	end

	local overv = false

	contents.RefreshOverview = function(me, refresh)
		if (refresh and !overv) then
			return end

		overv = true

		if (IsValid(_SH_ACC_ADJUST_MENU)) then
			_SH_ACC_ADJUST_MENU:Close()
		end

		if (IsValid(_SH_ACC_POPULATE_DUMMY)) then
			_SH_ACC_POPULATE_DUMMY:Remove()
		end

		timer.Destroy("_SH_ACC_POPULATE_LIST")

		if (IsValid(contents.m_SearchBar)) then
			contents.m_SearchBar:Remove()
		end
		if (IsValid(contents.m_Score)) then
			contents.m_Score:Remove()
		end

		cardsLayout:Clear()

		-- Show acc count if need be
		local limit = MySelf:SH_GetAccessoryLimit()
		if (limit > 0) then
			local num = MySelf:SH_GetNumEquippedAccessories()

			local pnl = vgui.Create("DPanel", cardsLayout)
			pnl:SetSize(280, 60)
			pnl:TDLib():ClearPaint()
				:Background(Color(44, 44, 44, 100), 6)

			local lbl = pnl:Add("DLabel")
			lbl:Dock(FILL)
			lbl:SetText("Лимит аксессуаров: " .. num .. "/" .. limit)
			lbl:SetFont("cobalt.Medium")
			lbl:SetTextColor(num >= limit and Color(255, 100, 100) or color_white)
			lbl:SetContentAlignment(5)
		end

		-- Build category pnls
		local notadded = table.Copy(self.SlotText)

		local toadd = {}
		for id, cs in pairs (MySelf.SH_AccessoryInfo.equipped) do
			local acc = self:GetAccessory(id)
			if (!acc) then
				continue end

			for sl, tx in pairs (self.SlotText) do
				if (bit.band(acc.slots, sl) > 0) then
					toadd[sl] = id
				end
			end
		end

		local pnls = {}
		for sl, id in pairs (notadded) do
			local cls = toadd[sl]
			if (cls) then
				if (!pnls[cls]) then
					pnls[cls] = AddAccessoryPanel(self:GetAccessory(cls), id, sl)
				end
			else
				AddAccessoryPanel(nil, id, sl)
			end
		end
	end
	contents.RefreshCategory = function(me, slot)
		overv = false

		if (IsValid(_SH_ACC_ADJUST_MENU)) then
			_SH_ACC_ADJUST_MENU:Close()
		end

		if (IsValid(_SH_ACC_POPULATE_DUMMY)) then
			_SH_ACC_POPULATE_DUMMY:Remove()
		end

		timer.Destroy("_SH_ACC_POPULATE_LIST")

		cardsLayout:Clear()

		local have, num = 0, 0
		local itemz = {}
		local function PopulateList(slot, filter)
			if (IsValid(_SH_ACC_POPULATE_DUMMY)) then
				_SH_ACC_POPULATE_DUMMY:Remove()
			end

			timer.Destroy("_SH_ACC_POPULATE_LIST")

			for _, v in pairs (itemz) do
				if (IsValid(v)) then
					v:Remove()
				end
			end

			--
			if (filter == "") then
				filter = nil
			end

			local toadd = {}
			local delayed = {}
			for id, acc in SortedPairsByMemberValue (self.List, "name") do
				if not (bit.band(acc.slots, slot) > 0) then
					continue end

				num = num + 1

				if (MySelf:SH_HasAccessory(acc.id)) then
					have = have + 1
				end

				if (filter and !string.find(acc.name:lower(), filter)) then
					continue end

				-- Don't delay population if searching
				table.insert((!filter and #toadd >= 10) and delayed or toadd, acc)
			end

			for _, acc in pairs (toadd) do
				table.insert(itemz, AddAccessoryPanel(acc))
			end

			if (#delayed > 0) then
				-- Add a dummy panel to fool the scrollbar..!
				local dummy = vgui.Create("DPanel", cardsLayout)
				dummy:SetDrawBackground(false)
				dummy:SetSize(280, 180 * #delayed)
				_SH_ACC_POPULATE_DUMMY = dummy

				-- This is probably the ugliest thing alive to avoid a potential freeze when loading up big lists
				-- but it WORKS
				timer.Create("_SH_ACC_POPULATE_LIST", 0.01, 0, function()
					if (#delayed <= 0 or !IsValid(_SH_ACC_BUYMENU)) then
						timer.Destroy("_SH_ACC_POPULATE_LIST")
						if (IsValid(dummy)) then
							for _, v in pairs (dummy:GetChildren()) do
								if (IsValid(v) and IsValid(cardsLayout)) then
									v:SetParent(cardsLayout)
								end
							end

							dummy:Remove()
						end

						return
					end

					for i = 1, 3 do
						if (#delayed <= 0) then
							return end

						local acc = table.remove(delayed, 1)
						local pnl = AddAccessoryPanel(acc)
						pnl:SetParent(dummy)
						table.insert(itemz, pnl)
					end
				end)
			end
		end

		-- Search bar в стиле Elections
		if (IsValid(contents.m_SearchBar)) then
			contents.m_SearchBar:Remove()
		end

		local searchPanel = vgui.Create("DPanel", contents)
		searchPanel:SetTall(50)
		searchPanel:Dock(TOP)
		searchPanel:DockMargin(0, 0, 0, 15)
		searchPanel:DockPadding(15, 15, 15, 15)
		searchPanel:TDLib():ClearPaint()
			:Background(Color(44, 44, 44, 100), 6)
		contents.m_SearchBar = searchPanel

		local tent = searchPanel:Add("ixTextEntry")
		tent:Dock(FILL)
		tent:SetText(filter or "")
		tent:SetPlaceholderText("Поиск аксессуаров...")
		tent.OnChange = function(me)
			local tx = me:GetValue():lower():Trim()
			PopulateList(slot, tx)
		end
		if (!self.DisableKeyShortcuts) then
			tent.Think = function(me)
				if (input.IsKeyDown(KEY_LCONTROL) or input.IsKeyDown(KEY_RCONTROL)) and (input.IsKeyDown(KEY_F)) then
					if (me:HasFocus()) then
						me:SelectAllText()
					else
						me:RequestFocus()
					end
				end
			end
		end

		-- Count в стиле Elections
		if (IsValid(contents.m_Score)) then
			contents.m_Score:Remove()
		end

		local score = vgui.Create("DPanel", contents)
		score:SetTall(30)
		score:Dock(BOTTOM)
		score:DockMargin(0, 15, 0, 0)
		score:DockPadding(15, 5, 15, 5)
		score:TDLib():ClearPaint()
			:Background(Color(44, 44, 44, 100), 6)
			:Background(Color(25, 25, 25, 200), 4)

		score.Paint = function(me, w, h)
			local tx = have .. "/" .. num
			draw.SimpleText(tx, "cobalt.Medium", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

			if num > 0 then
				local x, y = me:LocalToScreen(0, 0)
				render.SetScissorRect(x, y, x + w * (have / num), y + h, true)
					draw.RoundedBox(4, 0, 0, w * (have / num), h, Color(100, 200, 100, 100))
					draw.SimpleText(tx, "cobalt.Medium", w * 0.5, h * 0.5, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				render.SetScissorRect(0, 0, 0, 0, false)
			end
		end
		contents.m_Score = score

		-- The hats
		PopulateList(slot)
	end

	-- Панель предварительного просмотра в стиле Elections
	local mdlpanel = body:Add("DPanel")
	mdlpanel:SetWide(wi * 0.35)
	mdlpanel:Dock(RIGHT)
	mdlpanel:DockMargin(0, 25, 25, 25)
	mdlpanel:TDLib():ClearPaint()
		:Background(Color(25, 25, 25, 200), 6)

				local mdl = vgui.Create("DModelPanel", mdlpanel)
				mdl:SetModel(MySelf.m_sServerModel or MySelf:GetModel())
				mdl:SetCamPos(Vector(mdlcam_pos:GetString()))
				mdl:SetLookAt(Vector(mdlcam_lookat:GetString()))
				mdl.Entity:SetAngles(Angle(0, mdlcam_ang:GetInt(), 0))

				for k, v in pairs(MySelf:GetBodyGroups()) do
					if not v then continue end
					if not mdl.Entity:GetBodygroup(v.id) then continue end
					mdl.Entity:SetBodygroup(v.id, MySelf:GetBodygroup(v.id))
				end

				mdl:SetFOV(mdlcam_fov:GetInt())
				mdl:Dock(FILL)
				mdl.LayoutEntity = function() end
				mdl.PostDrawModel = function(me, ent)
					self:DrawAccessories(ent, MySelf)
				end
				mdl.m_iX = 0
				mdl.m_iY = 0
				mdl.PaintOver = function(me, w, h)
					if (me.m_bCursorIn) then
						local c = table.Copy(C"text")
						c.a = (me.m_bDragging or me.m_bZooming or me.m_bMoving) and c.a * 0.5 or c.a

						local f = "ixSmallFont"
						local fh = draw.GetFontHeight(f)
						draw.SimpleText(L"left_click_help", f, m5 + 5, m5 + 5, c)
						draw.SimpleText(L"right_click_help", f, m5 + 5, m5 + 5 + fh, c)
						draw.SimpleText(L"middle_click_help", f, m5 + 5, m5 + 5 + fh * 2, c)
					end
				end
				mdl.Think = function(me)
					if (me.m_bDragging and !input.IsMouseDown(MOUSE_LEFT)) then
						me.m_bDragging = false
					end

					if (me.m_bZooming and !input.IsMouseDown(MOUSE_RIGHT)) then
						me.m_bZooming = false
					end

					if (me.m_bMoving and !input.IsMouseDown(MOUSE_MIDDLE)) then
						me.m_bMoving = false
					end

					-- Save camera pos
					if (me.m_fNextSave and RealTime() >= me.m_fNextSave) then
						RunConsoleCommand("sh_acc_campos", tostring(me:GetCamPos()))
						RunConsoleCommand("sh_acc_lookat", tostring(me:GetLookAt()))
						RunConsoleCommand("sh_acc_fov", tostring(me:GetFOV()))
						RunConsoleCommand("sh_acc_angle", tostring(me.Entity:GetAngles()[2]))
						me.m_fNextSave = nil
					end
				end
				mdl.OnMousePressed = function(me, mc)
					if (mc == MOUSE_LEFT) then
						me.m_bDragging = true
						me.m_iX = gui.MouseX()
					elseif (mc == MOUSE_RIGHT) then
						me.m_bZooming = true
						me.m_iY = gui.MouseY()
					elseif (mc == MOUSE_MIDDLE) then
						me.m_bMoving = true
						me.m_iX = gui.MouseX()
						me.m_iY = gui.MouseY()
					end
				end
				mdl.OnCursorMoved = function(me)
					local ang = me.Entity:GetAngles()
					local modif = me.m_bDragging or me.m_bZooming or me.m_bMoving

					if (me.m_bDragging) then
						local mx = gui.MouseX()
						local xdif = mx - me.m_iX

						me.m_iX = mx
						me.Entity:SetAngles(Angle(0, (ang[2] + xdif * 0.5) % 360, 0))
					end

					if (me.m_bZooming) then
						local my = gui.MouseY()
						local ydif = my - me.m_iY

						me.m_iY = my
						me:SetFOV(math.Clamp(me:GetFOV() + ydif * 0.33, 5, 100))
					end

					if (me.m_bMoving) then
						local mx, my = gui.MousePos()
						local xdif = mx - me.m_iX
						local ydif = my - me.m_iY
						local cp = me:GetCamPos()
						local la = me:GetLookAt()

						me.m_iX = mx
						me.m_iY = my
						me:SetCamPos(Vector(cp.x + xdif * 0.1, cp.y, cp.z + ydif * 0.15))
						me:SetLookAt(Vector(la.x + xdif * 0.1, la.y, la.z + ydif * 0.15))
					end

					if (modif) then
						me.m_fNextSave = RealTime() + 0.1
					end

					me.m_bCursorIn = true
				end
				mdl.OnCursorExited = function(me)
					local mx, my = gui.MousePos()

					if (me.m_bDragging or me.m_bZooming or me.m_bMoving) then
						local rx, ry = me:ScreenToLocal(mx, my)
						if (rx <= 0) then
							rx, ry = me:LocalToScreen(me:GetWide(), 0)
							input.SetCursorPos(rx, my)
							me.m_iX = rx
						elseif (rx >= me:GetWide()) then
							rx, ry = me:LocalToScreen(0, 0)
							input.SetCursorPos(rx, my)
							me.m_iX = rx
						end

						local rx, ry = me:ScreenToLocal(mx, my)
						if (ry <= 0) then
							rx, ry = me:LocalToScreen(0, me:GetTall())
							input.SetCursorPos(mx, ry)
							me.m_iY = ry
						elseif (ry >= me:GetTall()) then
							rx, ry = me:LocalToScreen(0, 0)
							input.SetCursorPos(mx, ry)
							me.m_iY = ry
						end
					end

					me.m_bCursorIn = false
				end
				mdl.OnMouseReleased = function(me, mc)
					if (mc == MOUSE_LEFT) then
						me.m_bDragging = false
					elseif (mc == MOUSE_RIGHT) then
						me.m_bZooming = false
					elseif (mc == MOUSE_MIDDLE) then
						me.m_bMoving = false
					end
				end

	-- Навигационная панель в стиле Elections
	local navbar = body:Add("DPanel")
	navbar:SetWide(200)
	navbar:Dock(LEFT)
	navbar:DockMargin(0, 0, 15, 0)
	navbar:TDLib():ClearPaint()
		:Background(Color(25, 25, 25, 200), 6)
	local cats = {}
	local function AddCategory(text, icon, callback, i, dock)
		local tx = L(text)

		local btn = navbar:Add("ixMenuButton")
		btn:SetText(tx)
		btn:SetTall(50)
		btn:Dock(dock or TOP)
		btn:DockMargin(10, 5, 10, 5)
		btn:TDLib():ClearPaint()
			:Background(Color(35, 35, 35, 200), 6)
			:FadeHover(Color(45, 45, 45, 255), 6)
		
		btn.PaintOver = function(me, w, h)
			if (i and curcat == i) then
				draw.RoundedBox(6, 0, 0, 4, h, Color(100, 200, 100, 255))
			end
		end
		
		btn.DoClick = function(me)
			callback(me)
		end
		btn.m_sText = tx

		cats[#cats + 1] = btn

		return btn
	end

	AddCategory("overview", "elysium/icons/description.png", function(me)
		contents:RefreshOverview()
		curcat = 0
		header:TDLib():ClearPaint()
			:Text(title .. " - " .. me.m_sText, "cobalt.SubTitle", color_white, TEXT_ALIGN_CENTER, 0)
	end, 0):DoClick()

	for i, cat in ipairs (self.ShopCategories) do
		AddCategory(cat.text, cat.icon, function(me)
			contents:RefreshCategory(cat.slot)
			curcat = i
			header:TDLib():ClearPaint()
				:Text(title .. " - " .. me.m_sText, "cobalt.SubTitle", color_white, TEXT_ALIGN_CENTER, 0)
		end, i)
	end

	AddCategory(PL_VOIDONATE(LocalPlayer():DonateFunds()), "elysium/icons/money.png", function(me)
		-- Создаем фоновую панель для пополнения
		local bg = vgui.Create("DPanel")
		bg:SetSize(ScrW(), ScrH())
		bg:MakePopup()
		bg:Center()
		bg:SetCursor("crosshair")
		bg:TDLib():ClearPaint()
			:Background(Color(39, 39, 39, 33), 1)
			:FadeHover(Color(46, 32, 32, 157))
			:Outline(Color(50, 51, 50, 161), 2)

		local depositFrame = vgui.Create("EditablePanel")
		depositFrame:SetSize(ScrW() * 0.4, ScrH() * 0.6)
		depositFrame:Center()
		depositFrame:MakePopup()
		depositFrame:TDLib():ClearPaint()
			:Blur()
			:Background(Color(15, 15, 15, 200), 8)
		
		depositFrame.OnRemove = function()
			if IsValid(bg) then
				bg:Remove()
			end
		end
		
		bg.OnMousePressed = function(this)
			this:Remove()
			depositFrame:Remove()
		end
		
		-- Заголовок
		local depHeader = depositFrame:Add("DPanel")
		depHeader:Dock(TOP)
		depHeader:SetTall(50)
		depHeader:TDLib():ClearPaint()
			:Background(Color(25, 25, 25, 200), 8)
		
		local depTitle = depHeader:Add("DLabel")
		depTitle:Dock(FILL)
		depTitle:SetText("Пополнение баланса")
		depTitle:SetFont("cobalt.SubTitle")
		depTitle:SetTextColor(color_white)
		depTitle:SetContentAlignment(5)
		
		local depCloseBtn = depHeader:Add("ixMenuButton")
		depCloseBtn:Dock(RIGHT)
		depCloseBtn:SetWide(55)
		depCloseBtn:SetTall(40)
		depCloseBtn:SetText("✕")
		depCloseBtn:SetContentAlignment(4)
		depCloseBtn:SetFont("cobalt.Medium")
		depCloseBtn.DoClick = function()
			bg:Remove()
			depositFrame:Remove()
		end
		
		-- Список сумм
		local scales = table.Copy(VOIDONATE.scales)
		table.sort(scales, function(a, b)
			return a < b
		end)
		
		local scrollPanel = depositFrame:Add("DScrollPanel")
		scrollPanel:Dock(FILL)
		scrollPanel:DockMargin(20, 20, 20, 20)
		
		for price, scaled in SortedPairs(scales) do
			local btn = scrollPanel:Add("ixMenuButton2")
			btn:Dock(TOP)
			btn:SetTall(60)
			btn:SetText(price .. " руб. → " .. scaled .. " жетонов")
			btn:SetIcon("elysium/icons/cubes.png")
			btn:DockMargin(0, 5, 0, 5)
			btn.DoClick = function()
				price = math.Round(price)

				bg.OnMousePressed = function(this)
					this:Remove()
					if IsValid(VOIDONATE_DEPOSIT) then
						VOIDONATE_DEPOSIT:Remove()
					end
				end
			end
		end
		
		-- Кнопка своей суммы
		local customBtn = scrollPanel:Add("ixMenuButton")
		customBtn:Dock(TOP)
		customBtn:SetTall(60)
		customBtn:SetText("Своя сумма (курс x2.8)")
		customBtn:SetIcon("elysium/icons/star.png")
		customBtn:DockMargin(0, 5, 0, 5)
		customBtn.DoClick = function()
			Derma_StringRequest("Пополнение", "Введите сумму в рублях (курс x2.8)", "100", function(price)
				price = tonumber(price)
				if not price or price <= 0 then
					LocalPlayer():Notify("Неверная сумма!")
					return
				end
				
				price = math.Round(price)
				
				local VOIDONATE_DEPOSIT = VOIDONATE.WIN.Deposit(price)
				VOIDONATE_DEPOSIT.OnRemove = function(me)
					if IsValid(bg) then
						bg:Remove()
					end
				end
				
				bg.OnMousePressed = function(this)
					this:Remove()
					if IsValid(VOIDONATE_DEPOSIT) then
						VOIDONATE_DEPOSIT:Remove()
					end
				end
			end, function() end, "Пополнить", "Отмена")
		end
	end, 9999, BOTTOM)

				if (!self.DisableInfoTab) then
					local cachedworkshop = {}

					-- AddCategory("info", Material("shenesis/accessory/info.png", "noclamp smooth"), function(me)
					-- 	if (IsValid(_SH_ACC_ADJUST_MENU)) then
					-- 		_SH_ACC_ADJUST_MENU:Close()
					-- 	end

					-- 	if (IsValid(contents.m_SearchBar)) then
					-- 		contents.m_SearchBar:Remove()
					-- 	end
					-- 	if (IsValid(contents.m_Score)) then
					-- 		contents.m_Score:Remove()
					-- 	end

					-- 	ilist:Clear()

					-- 	local lbl = self:Label("SH Accessories " .. _SH_ACC_VERSION, "SH_ACC.LargestB", C"text", ilist)
					-- 	lbl:Dock(TOP)

					-- 	local lbl = self:Label("by Shendow", "SH_ACC.LargerB", C"text", ilist)
					-- 	lbl:Dock(TOP)

					-- 	local lbl = self:Label("Enabled add-ons:", "ixSmallFont", C"text", ilist)
					-- 	lbl:Dock(TOP)
					-- 	lbl:DockMargin(0, m, 0, 0)

					-- 	for id, b in pairs (SH_ACC.Addons) do
					-- 		if (!b) then
					-- 			continue end

					-- 		local lbl = self:Label("[" .. id .. "]", "ixSmallFont", C"text", ilist)
					-- 		lbl:SetMouseInputEnabled(true)
					-- 		lbl:Dock(TOP)

					-- 			local btn = vgui.Create("DButton", lbl)
					-- 			btn:SetText("")
					-- 			btn:Dock(FILL)
					-- 			btn.Paint = function() end
					-- 			btn.DoClick = function(me)
					-- 				steamworks.ViewFile(tonumber(id))
					-- 			end

					-- 		if (cachedworkshop[id]) then
					-- 			lbl:SetText("- " .. cachedworkshop[id])
					-- 		else
					-- 			steamworks.FileInfo(tonumber(id), function(result)
					-- 				if (result and IsValid(lbl)) then
					-- 					lbl:SetText("- " .. result.title)
					-- 					cachedworkshop[id] = result.title
					-- 				end
					-- 			end)
					-- 		end
					-- 	end

					-- 	local cnt = table.Count(self.List)

					-- 	local lbl = self:Label("Number of accessories registered: " .. cnt, "ixSmallFont", cnt <= 0 and C"cant_afford" or C"text", ilist)
					-- 	lbl:Dock(TOP)
					-- 	lbl:DockMargin(0, m, 0, 0)

					-- 	local valid = 0
					-- 	for id in pairs (MySelf.SH_AccessoryInfo.inventory) do
					-- 		if (self:GetAccessory(id)) then
					-- 			valid = valid + 1
					-- 		end
					-- 	end

					-- 	local lbl = self:Label("You have: " .. valid .. "/" .. table.Count(self.List) .. " accessories", "ixSmallFont", C"text", ilist)
					-- 	lbl:Dock(TOP)

					-- 	local lbl = self:Label("Purchase this add-on on ScriptFodder", "ixSmallFont", C"header", ilist)
					-- 	lbl:SetMouseInputEnabled(true)
					-- 	lbl:Dock(TOP)
					-- 	lbl:DockMargin(0, m, 0, 0)

					-- 		local btn = vgui.Create("DButton", lbl)
					-- 		btn:SetText("")
					-- 		btn:Dock(FILL)
					-- 		btn.Paint = function() end
					-- 		btn.DoClick = function(me)
					-- 			gui.OpenURL("https://scriptfodder.com/users/view/76561197976345467/scripts")
					-- 		end

					-- 	--
					-- 	curcat = 999
					-- 	frame:SetTitle(title .. " - " .. L"info")
					-- end, 999)
				end

			if (!self.DisableKeyShortcuts) then
				local tabbing = false
				local pressing = false
				navbar.Think = function()
					if not (pressing and input.IsKeyDown(pressing)) then
						pressing = false

						for id, btn in pairs (cats) do
							local key = _G["KEY_" .. id]
							if (!key) then
								continue end

							if (input.IsKeyDown(key)) then
								pressing = key
								btn:DoClick()
								return
							end
						end
					end
				end
			end

	frame:SetAlpha(0)
	frame:AlphaTo(255, 0.1)
end