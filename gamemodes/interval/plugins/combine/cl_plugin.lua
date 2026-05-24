local PLUGIN = PLUGIN

ix.Fonts = ix.Fonts or {}

local Fonts = {}
local function foundError(sErr)
	ErrorNoHalt("[Fonts]: Failed to create font: " .. sErr .. "\n")
	debug.Trace()
end

function ix.Font( args )
    if not args then foundError("missing args") return end
	if not args.font then foundError("missing font name") return end
	if not args.size then foundError("missing font size") return end

    local fontArgs = {
    	font = args.font,
    	extended = args.extended,
    	size = args.size,
    	weight = args.weight,
    	blursize = args.blursize,
    	scanlines = args.scanlines,
    	antialias = args.antialias,
    	underline = args.underline,
    	italic = args.italic,
    	strikeout = args.strikeout,
    	symbol = args.symbol,
    	rotary = args.rotary,
    	shadow = args.shadow,
    	additive = args.additive,
    	outline = args.outline
    }

    local fntName = ""
	local isFirst = true
	for name, var in pairs( fontArgs ) do
		fntName = fntName .. ( isbool( var ) and ( ( isFirst and "" or "_" ) .. name ) or ( ( isFirst and "" or "_" ) .. var ) )
		isFirst = false
	end

	if Fonts[ fntName ] then
        ErrorNoHalt( "[Fonts]: Failed to create font as it already exists (" .. fntName ..")" )
	end

	Fonts[ fntName ] = true

    surface.CreateFont( fntName, fontArgs )

	return fntName
end

-- Regular UI Fonts

local LIGHT_FONT = "DIN Pro Light"
local LIGHT_ITALIC_FONT = "DIN Pro Light Italic"

local MEDIUM_FONT = "DIN Pro Medium"
local MEDIUM_ITALIC_FONT = "DIN Pro Medium Italic"

local REGULAR_FONT = "DIN Pro"
local ITALIC_FONT = "DIN Pro Italic"

local BOLD_FONT = "DIN Pro Bold"
local BOLD_ITALIC_FONT = "DIN Pro Bold Italic"

local BLACK_FONT = "DIN Pro Black"
local BLACK_ITALIC_FONT = "DIN Pro Black Italic"

ix.Fonts.DIN_Pro_128 = ix.Font({
    font = REGULAR_FONT,
    size = 128
})

ix.Fonts.DIN_Pro_128_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 128
})

ix.Fonts.DIN_Pro_100 = ix.Font({
    font = REGULAR_FONT,
    size = 100
})

ix.Fonts.DIN_Pro_90_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 100
})

ix.Fonts.DIN_Pro_86_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 86
})

ix.Fonts.DIN_Pro_86 = ix.Font({
    font = REGULAR_FONT,
    size = 86
})

ix.Fonts.DIN_Pro_80 = ix.Font({
    font = REGULAR_FONT,
    size = 80
})

ix.Fonts.DIN_Pro_80_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 80
})

ix.Fonts.DIN_Pro_72 = ix.Font({
    font = REGULAR_FONT,
    size = 72
})

ix.Fonts.DIN_Pro_66_shadow = ix.Font({
    font = REGULAR_FONT,
    size = 66,
	shadow = true
})

ix.Fonts.DIN_Pro_66_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 66
})

ix.Fonts.DIN_Pro_64 = ix.Font({
    font = REGULAR_FONT,
    size = 64
})

ix.Fonts.DIN_Pro_64_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 64
})

ix.Fonts.DIN_Pro_62 = ix.Font({
    font = REGULAR_FONT,
    size = 62
})

ix.Fonts.DIN_Pro_62_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 62
})

ix.Fonts.DIN_Pro_56_BOLD_Shadow = ix.Font({
    font = BOLD_FONT,
    size = 56,
	shadow = true
})

ix.Fonts.DIN_Pro_52 = ix.Font({
    font = REGULAR_FONT,
    size = 52
})

ix.Fonts.DIN_Pro_50_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 50,
	shadow = true
})

ix.Fonts.DIN_Pro_50_500 = ix.Font({
    font = REGULAR_FONT,
    size = 50,
    weight = 500,
	shadow = true
})

ix.Fonts.DIN_Pro_50 = ix.Font({
    font = REGULAR_FONT,
    size = 50
})

ix.Fonts.DIN_Pro_56_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 56
})

ix.Fonts.DIN_Pro_48 = ix.Font({
    font = REGULAR_FONT,
    size = 48
})

ix.Fonts.DIN_Pro_48_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 48
})

ix.Fonts.DIN_Pro_45 = ix.Font({
    font = REGULAR_FONT,
    size = 45
})

ix.Fonts.DIN_Pro_42 = ix.Font({
    font = REGULAR_FONT,
    size = 42
})


ix.Fonts.DIN_Pro_42_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 42
})

ix.Fonts.DIN_Pro_42_blur = ix.Font({
    font = REGULAR_FONT,
    size = 42,
	blursize = 4
})

ix.Fonts.DIN_Pro_40 = ix.Font({
    font = REGULAR_FONT,
    size = 40
})

ix.Fonts.DIN_Pro_40_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 40
})

ix.Fonts.DIN_Pro_40_ITALIC = ix.Font({
    font = ITALIC_FONT,
    size = 40
})

ix.Fonts.DIN_Pro_38 = ix.Font({
    font = REGULAR_FONT,
    size = 38
})

ix.Fonts.DIN_Pro_38_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 38
})

ix.Fonts.DIN_Pro_36 = ix.Font({
    font = REGULAR_FONT,
    size = 36
})

ix.Fonts.DIN_Pro_36_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 36,
})

ix.Fonts.DIN_Pro_32 = ix.Font({
    font = REGULAR_FONT,
    size = 32
})

ix.Fonts.DIN_Pro_32_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 32
})

ix.Fonts.DIN_Pro_32_Italics = ix.Font({
    font = REGULAR_FONT,
    size = 32,
    italic = true
})

ix.Fonts.DIN_Pro_32_BOLD_ITALIC = ix.Font({
    font = BOLD_ITALIC_FONT,
    size = 32,
    italic = true
})

ix.Fonts.DIN_Pro_32_Shadow = ix.Font({
    font = REGULAR_FONT,
    size = 32,
	shadow = true
})

ix.Fonts.DIN_Pro_30 = ix.Font({
    font = REGULAR_FONT,
    size = 30
})

ix.Fonts.DIN_Pro_28 = ix.Font({
    font = REGULAR_FONT,
    size = 28
})

ix.Fonts.DIN_Pro_28_Italics = ix.Font({
    font = REGULAR_FONT,
    size = 28,
    italic = true
})

ix.Fonts.DIN_Pro_28_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 28
})

ix.Fonts.DIN_Pro_28_Blur = ix.Font({
    font = REGULAR_FONT,
    size = 28,
	blursize = 3
})

ix.Fonts.DIN_Pro_26 = ix.Font({
    font = REGULAR_FONT,
    size = 26
})

ix.Fonts.DIN_Pro_25 = ix.Font({
    font = REGULAR_FONT,
    size = 25
})

ix.Fonts.DIN_Pro_24 = ix.Font({
    font = REGULAR_FONT,
    size = 24
})

ix.Fonts.DIN_Pro_24_italic = ix.Font({
    font = ITALIC_FONT,
    size = 24,
	italic = true
})

ix.Fonts.DIN_Pro_24_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 24
})

ix.Fonts.DIN_Pro_24_outline = ix.Font({
    font = REGULAR_FONT,
    size = 24,
	outline = true
})

ix.Fonts.DIN_Pro_24_Shadow = ix.Font({
    font = REGULAR_FONT,
    size = 24,
	shadow = true
})

ix.Fonts.DIN_Pro_22_BOLD_ITALIC = ix.Font({
    font = BOLD_ITALIC_FONT,
    size = 22
})

ix.Fonts.DIN_Pro_22_ITALIC = ix.Font({
    font = ITALIC_FONT,
    size = 22
})

ix.Fonts.DIN_Pro_24_Blur = ix.Font({
    font = REGULAR_FONT,
    size = 24,
	blursize = .5
})

ix.Fonts.DIN_Pro_23 = ix.Font({
    font = REGULAR_FONT,
    size = 23
})

ix.Fonts.DIN_Pro_22 = ix.Font({
    font = REGULAR_FONT,
    size = 22
})

ix.Fonts.DIN_Pro_22_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 22
})

ix.Fonts.DIN_Pro_22_Blur = ix.Font({
    font = REGULAR_FONT,
    size = 22,
	blursize = 2
})

ix.Fonts.DIN_Pro_20_Blur = ix.Font({
    font = REGULAR_FONT,
    size = 20,
	blursize = .5
})

ix.Fonts.DIN_Pro_22_20_antialias_shadow_additive_outline = ix.Font({
	font = REGULAR_FONT,
	size = 22,
	weight = 400,
	shadow = true
})

ix.Fonts.DIN_Pro_22_20 = ix.Font({
	font = REGULAR_FONT,
	size = 22,
	weight = 20
})

ix.Fonts.DIN_Pro_22_500 = ix.Font({
	font = REGULAR_FONT,
	size = 22,
	weight = 500
})

ix.Fonts.DIN_Pro_21 = ix.Font({
    font = REGULAR_FONT,
    size = 21
})

ix.Fonts.DIN_Pro_20 = ix.Font({
    font = REGULAR_FONT,
    size = 20
})

ix.Fonts.DIN_Pro_20_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 20
})

ix.Fonts.DIN_Pro_20_600 = ix.Font({
    font = REGULAR_FONT,
    size = 20,
	weight = 600
})

ix.Fonts.DIN_Pro_20_600_italic = ix.Font({
    font = REGULAR_FONT,
    size = 20,
	italic = true,
	weight = 600
})

ix.Fonts.DIN_Pro_20_BOLD_italic_strikeout = ix.Font({
    font = BOLD_ITALIC_FONT,
    size = 20,
	strikeout = true
})

ix.Fonts.DIN_Pro_19 = ix.Font({
    font = REGULAR_FONT,
    size = 19
})

ix.Fonts.DIN_Pro_18 = ix.Font({
    font = REGULAR_FONT,
    size = 18
})

ix.Fonts.DIN_Pro_18_Blur = ix.Font({
    font = REGULAR_FONT,
    size = 18,
    blursize = 3
})

ix.Fonts.DIN_Pro_17_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 17
})

ix.Fonts.DIN_Pro_17_italic = ix.Font({
    font = REGULAR_FONT,
    size = 17,
    italic = true,
})

ix.Fonts.DIN_Pro_17 = ix.Font({
    font = REGULAR_FONT,
    size = 17
})

ix.Fonts.DIN_Pro_16 = ix.Font({
    font = REGULAR_FONT,
    size = 16
})

ix.Fonts.DIN_Pro_16_italic_strikeout = ix.Font({
    font = REGULAR_FONT,
    size = 16,
	italic = true,
	strikeout = true
})

ix.Fonts.DIN_Pro_15 = ix.Font({
    font = REGULAR_FONT,
    size = 15
})

ix.Fonts.DIN_Pro_15_blur = ix.Font({
    font = REGULAR_FONT,
    size = 15,
	blursize = 3
})

ix.Fonts.DIN_Pro_15_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 15
})

ix.Fonts.DIN_Pro_14 = ix.Font({
    font = REGULAR_FONT,
    size = 14
})

ix.Fonts.DIN_Pro_13_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 13
})

ix.Fonts.DIN_Pro_13 = ix.Font({
    font = REGULAR_FONT,
    size = 13
})

ix.Fonts.DIN_Pro_12 = ix.Font({
    font = REGULAR_FONT,
    size = 12
})

ix.Fonts.DIN_Pro_11 = ix.Font({
    font = REGULAR_FONT,
    size = 11
})

ix.Fonts.DIN_Pro_11_BOLD = ix.Font({
    font = BOLD_FONT,
    size = 11
})

ix.Fonts.DIN_Pro_10 = ix.Font({
    font = REGULAR_FONT,
    size = 10
})

-- Civic Terminal Fonts

ix.Fonts.BoxLight12 = ix.Font({
    font = "BoxedRoundLight",
    size = 12,
    weight = 400
})

ix.Fonts.BoxLight13 = ix.Font({
    font = "BoxedRoundLight",
    size = 13,
    weight = 400
})

ix.Fonts.BoxLight14 = ix.Font({
    font = "BoxedRoundLight",
    size = 15,
    weight = 400
})

ix.Fonts.BoxLight16 = ix.Font({
    font = "BoxedRoundLight",
    size = 16,
    weight = 400
})

ix.Fonts.BoxLight17 = ix.Font({
    font = "BoxedRoundLight",
    size = 17,
    weight = 400
})

ix.Fonts.BoxLight18 = ix.Font({
    font = "BoxedRoundLight",
    size = 18,
    weight = 400
})

ix.Fonts.BoxLight19 = ix.Font({
    font = "BoxedRoundLight",
    size = 19,
    weight = 400
})

ix.Fonts.BoxLight20 = ix.Font({
    font = "BoxedRoundLight",
    size = 20,
    weight = 400
})

ix.Fonts.BoxLight21 = ix.Font({
    font = "BoxedRoundLight",
    size = 21,
    weight = 400
})

ix.Fonts.BoxLight22 = ix.Font({
    font = "BoxedRoundLight",
    size = 22,
    weight = 400
})

ix.Fonts.BoxLight23 = ix.Font({
    font = "BoxedRoundLight",
    size = 23,
    weight = 400
})

ix.Fonts.BoxLight24 = ix.Font({
    font = "BoxedRoundLight",
    size = 24,
    weight = 400
})

ix.Fonts.BoxLight25 = ix.Font({
    font = "BoxedRoundLight",
    size = 25,
    weight = 400
})

ix.Fonts.BoxLight26 = ix.Font({
    font = "BoxedRoundLight",
    size = 26,
    weight = 400
})

ix.Fonts.BoxLight27 = ix.Font({
    font = "BoxedRoundLight",
    size = 27,
    weight = 400
})

ix.Fonts.BoxLight28 = ix.Font({
    font = "BoxedRoundLight",
    size = 28,
    weight = 400
})

ix.Fonts.BoxLight29 = ix.Font({
    font = "BoxedRoundLight",
    size = 29,
    weight = 400
})

ix.Fonts.BoxLight30 = ix.Font({
    font = "BoxedRoundLight",
    size = 30,
    weight = 400
})

ix.Fonts.BoxLight40 = ix.Font({
    font = "BoxedRoundLight",
    size = 40,
    weight = 400
})

ix.Fonts.BoxLight50 = ix.Font({
    font = "BoxedRoundLight",
    size = 50,
    weight = 400
})

-- Combine Fonts
ix.Fonts.BudgetLabelOrig = ix.Font({
    font = "BoxedRoundLight",
    size = 14,
    weight = 400,
    outline = true
})

ix.Fonts.BudgetLabelMono = ix.Font({
    font = "OCR A Extended",
    size = 17,
    weight = 800,
    outline = true
})

ix.Fonts.BudgetLabelSmallMono = ix.Font({
    font = "OCR A Extended",
    size = 10,
    weight = 800,
    outline = true
})

ix.Fonts.BudgetLabel_13 = ix.Font({
    font = "BoxedRoundLight",
    size = 13,
    weight = 400,
    outline = true
})

ix.Fonts.BudgetLabel_16_600 = ix.Font({
    font = "OCR A Extended",
    size = 16,
    weight = 600,
    outline = true
})

ix.Fonts.BudgetLabel_20 = ix.Font({
    font = "BoxedRoundLight",
    size = 20,
    weight = 400,
    outline = true
})

ix.Fonts.BudgetLabel_20_600 = ix.Font({
    font = "OCR A Extended",
    size = 20,
    weight = 600,
    outline = true
})

ix.Fonts.BudgetLabel_22 = ix.Font({
    font = "BoxedRoundLight",
    size = 22,
    weight = 400,
    outline = true
})

ix.Fonts.BudgetLabel_24_600 = ix.Font({
    font = "OCR A Extended",
    size = 24,
    weight = 600,
    outline = true
})

ix.Fonts.BudgetLabel_36 = ix.Font({
    font = "BoxedRoundLight",
    size = 36,
    weight = 400,
    outline = true
})

-- Combine Blue fonts
ix.Fonts.BudgetLabelOrig_ALT = ix.Font({
    font = "BoxedRoundLight",
    size = 14,
    weight = 400
})

ix.Fonts.BudgetLabel_36_ALT = ix.Font({
    font = "BoxedRoundLight",
    size = 36,
    weight = 400
})

local fntSegoeUI = system.IsOSX() and "Trebuchet" or "Segoe UI"
ix.Fonts.SegoeUI_26 = ix.Font({
    font = fntSegoeUI,
    size = 26
})

ix.Fonts.SegoeUI_24 = ix.Font({
    font = fntSegoeUI,
    size = 24
})

ix.Fonts.SegoeUI_18 = ix.Font({
    font = fntSegoeUI,
    size = 18
})

ix.Fonts.SegoeUI_22_chatbox = ix.Font({
    font = "DIN Pro",
    size = 20,
    weight = 20,
    shadow = true,
    additive = false,
    outline = false
})

ix.Fonts.SegoeUI_50_blur = ix.Font({
    font = fntSegoeUI,
    size = 50,
	blursize = .5
})

local fntOpen_24_Display_St = "LCDDot TR"
ix.Fonts.Open_24_Display_St_64 = ix.Font({
    font = fntOpen_24_Display_St,
    size = 64
})

ix.Fonts.Open_24_Display_St_42 = ix.Font({
    font = fntOpen_24_Display_St,
    size = 42
})

local fntDSEG13_Modern = "DSEG14 Modern"
ix.Fonts.DSEG14_Modern_125 = ix.Font( {
    font = fntDSEG13_Modern,
    size = 125
} )

ix.Fonts.DSEG14_Modern_35 = ix.Font( {
    font = fntDSEG13_Modern,
    size = 35
} )

-- Combine Alphabet Font

local fntCombine = "Combine_Alphabet1"

ix.Fonts.Combine_60 = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 60
}

ix.Fonts.Combine_40 = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 40
}

ix.Fonts.Combine_30_O = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 30,
    outline = true
}

ix.Fonts.Combine_30 = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 30
}

ix.Fonts.Combine_24 = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 24
}

ix.Fonts.Combine_20 = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 20
}

ix.Fonts.Combine_18_O = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 18,
    outline = true
}

ix.Fonts.Combine_18 = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 18
}

ix.Fonts.Combine_16 = ix.Font {
    font = fntCombine,
    weight = 400,
    size = 16
}

ix.Fonts.Combine_14 = ix.Font {
    font = fntCombine,
    weight = 0,
    size = 14,
    outline = true
}

ix.Fonts.Combine_12 = ix.Font {
    font = fntCombine,
    weight = 0,
    size = 12,
    outline = true
}

ix.Fonts.Combine_10 = ix.Font {
    font = fntCombine,
    weight = 0,
    size = 10
}

function draw.TextRotated( text, x, y, color, font, ang )
    render.PushFilterMag( TEXFILTER.ANISOTROPIC )
    render.PushFilterMin( TEXFILTER.ANISOTROPIC )
    surface.SetFont( font )
    surface.SetTextColor( color )
    surface.SetTextPos( 0, 0 )
    local textWidth, textHeight = surface.GetTextSize( text )
    local rad = -math.rad( ang )
    local halvedPi = math.pi / 2
    x = x - ( math.sin( rad + halvedPi ) * textWidth / 2 + math.sin( rad ) * textHeight / 2 )
    y = y - ( math.cos( rad + halvedPi ) * textWidth / 2 + math.cos( rad ) * textHeight / 2 )
    local m = Matrix()
    m:SetAngles( Angle( 0, ang, 0 ) )
    m:SetTranslation( Vector( x, y, 0 ) )
    cam.PushModelMatrix( m )
        surface.DrawText( text )
    cam.PopModelMatrix()
    render.PopFilterMag()
    render.PopFilterMin()
end

function draw.RotatedBox( x, y, w, h, ang, color )
    draw.NoTexture()
    surface.SetDrawColor( color or color_white )
    surface.DrawTexturedRectRotated( x, y, w, h, ang )
end

function PLUGIN:UpdateTeamMenu()
	if (IsValid(ix.gui.teams) and IsValid(ix.gui.menu)) then
		local subpanel = nil
		local tabs = {}
		hook.Run("CreateMenuButtons", tabs)

		for k, v in pairs(ix.gui.menu.subpanels) do
			if v.subpanelName == "tabProtectionTeam" then
				subpanel = v
				break
			end
		end

		if (ix.gui.teams:IsVisible() and ix.gui.menu:GetActiveTab() == "tabProtectionTeam") then
			ix.gui.teams:Remove()
			tabs["tabProtectionTeam"](ix.gui.menu:GetActiveSubpanel())
		elseif (subpanel) then
			ix.gui.teams:Remove()
			tabs["tabProtectionTeam"](subpanel)
		end
	end
end

function PLUGIN:CreateTeam(client, index)
	self.teams[index] = {
		owner = client,
		members = {client}
	}

	client.curTeam = index
	client.isTeamOwner = true

	hook.Run("OnCreateTeam", client, index)
end

function PLUGIN:ReassignTeam(index, newIndex)
	local curTeam = self.teams[index]

	self:DeleteTeam(index)

	self:CreateTeam(curTeam["owner"], newIndex)

	self.teams[newIndex]["members"] = curTeam["members"]

	for _, client in pairs(curTeam["members"]) do
		client.curTeam = newIndex
	end

	hook.Run("OnReassignTeam", index, newIndex)
end

function PLUGIN:DeleteTeam(index)
	self.teams[index] = nil

	for _, client in pairs(self:GetReceivers()) do
		if (client.curTeam == index) then
			client.curTeam = nil

			if (client.isTeamOwner) then
				client.isTeamOwner = nil
			end
		end
	end

	hook.Run("OnDeleteTeam", index)
end

function PLUGIN:LeaveTeam(client, index)
	table.RemoveByValue(self.teams[index]["members"], client)

	client.curTeam = nil

	hook.Run("OnLeaveTeam", client, index)
end

function PLUGIN:JoinTeam(client, index)
	table.insert(self.teams[index]["members"], client)

	client.curTeam = index

	hook.Run("OnJoinTeam", client, index)
end

function PLUGIN:SetTeamOwner(index, client)
	local curOwner = self.teams[index]["owner"]

	if (IsValid(curOwner)) then
		curOwner.isTeamOwner = nil
	end

	self.teams[index]["owner"] = client

	if (IsValid(client)) then
		client.isTeamOwner = true
	end

	hook.Run("OnSetTeamOwner", client, index)
end

PLUGIN.biosignalLocations = PLUGIN.biosignalLocations or {}
PLUGIN.requestLocations = PLUGIN.requestLocations or {}
PLUGIN.cameraData = PLUGIN.cameraData or {}
PLUGIN.hudObjectives = PLUGIN.hudObjectives or {}
