--[[
    Combine Bootup HUD - Refactored
    Visual style preserved, code radically restructured for clarity and maintainability.
]]

local BOOTUP_DURATION = 16.5

-- ============================================================================
-- DATA: Stages and Styles
-- ============================================================================

local combineStages = {
    {time = 0.0, text = "INITIALIZING...", sound = "oakman/deadspace/ui/select.wav"},
    {time = 1.0, text = "BIOS CHECK...", sound = "oakman/deadspace/ui/select.wav"},
    {time = 2.0, text = "LOADING TACTICAL INTERFACE", sound = "oakman/deadspace/ui/select.wav"},
    {time = 3.0, text = "SYNCHRONIZING NETWORK", sound = "oakman/deadspace/ui/ui_inv_neg.wav"},
    {time = 4.0, text = "UPLINK ESTABLISHED", sound = "npc/overwatch/radiovoice/on1.wav"},
    {time = 6.0, text = "RETRIEVING UNIT DATA...", sound = "oakman/deadspace/ui/ui_inv_neg.wav"},
    {time = 8.0, text = "SCANNING BIOSIGNATURES...", sound = "npc/overwatch/radiovoice/on3.wav"},
    {time = 10.0, text = "ENCRYPTION KEYS VERIFIED", sound = "npc/overwatch/radiovoice/switchtotac5reporttocp.wav"},
    {time = 12.0, text = "C77 PATROL GROUP ONLINE", sound = "oakman/deadspace/ui/ui_inv_neg.wav"},
    {time = 14.0, text = "ACCESS GRANTED", sound = "buttons/combine_button7.wav"},
}

local overwatchStages = {
    {time = 0.0, text = "WAKE PROTOCOL // OWS", sound = "npc/overwatch/radiovoice/on1.wav"},
    {time = 1.0, text = "NEURAL BRIDGE VERIFY", sound = "npc/overwatch/radiovoice/confirmidentity.wav"},
    {time = 2.0, text = "CARAPACE ARMOR ONLINE", sound = "npc/overwatch/radiovoice/checkformiscount.wav"},
    {time = 3.0, text = "TACTICAL GRID SYNCH", sound = "npc/overwatch/radiovoice/on3.wav"},
    {time = 4.0, text = "CITADEL CHANNEL LOCK", sound = "npc/overwatch/radiovoice/overwatchorders2.wav"},
    {time = 6.0, text = "FIELD RADIO ENCRYPTION", sound = "npc/overwatch/radiovoice/compliancenotexecuted.wav"},
    {time = 8.0, text = "VITAL TELEMETRY LINK", sound = "npc/overwatch/radiovoice/prepareforjudgement.wav"},
    {time = 10.0, text = "STRATEGIC FEED LOADED", sound = "npc/overwatch/radiovoice/level3civilprivacyviolator.wav"},
    {time = 12.0, text = "ELITE DESIGNATION CONFIRMED", sound = "npc/overwatch/radiovoice/affirmative.wav"},
    {time = 14.0, text = "DIRECTIVE FEED ONLINE", sound = "npc/overwatch/radiovoice/overwatchconfirmpriority.wav"},
}

local combineLogo = Material("effects/com_shield002a")
local combineInsignia = Material("effects/combine_binocoverlay")
local wireframeMat = Material("models/wireframe")

local BootStyles = {
    combine = {
        id = "combine",
        stages = combineStages,
        overlayMaterial = combineLogo,
        model = "models/Police.mdl",
        logText = "[C77-CP] NETLINK: UPLINK OK | BIOS: PASS | MEM: 8192MB | CPU: 4.2GHZ | FIRMWARE: 1.7.2 | SECTOR: 77 | NODE: 04 | ...",
        leftPanel = {unit = "UNIT: CP-77:04", auth = "AUTH: LEVEL 3"},
        rightPanel = {sys = "SYS: STABLE", net = "NET: SECURE"},
        bannerPrimary = "SECTOR 77 PATROL GROUP",
        bannerSecondary = "CIVIL PROTECTION UNIT",
        statusLine = "STATUS: ONLINE",
        finalStage = "ACCESS GRANTED",
        postLines = {
            {text = "SYSTEMS ONLINE", delay = 0, sound = "oakman/deadspace/ui/error.wav"},
            {text = "ENGAGE", delay = 0.7, sound = "oakman/deadspace/ui/error.wav"},
            {text = "INQUIRE", delay = 1.4, sound = "npc/overwatch/radiovoice/off2.wav"},
            {text = "AMPUTATE", delay = 2.1, sound = "npc/overwatch/radiovoice/prepareforjudgement.wav"}
        },
        colors = {
            background = Color(8, 16, 32),
            panel = Color(0, 40, 80),
            accent = Color(0, 200, 255),
            accentAlt = Color(0, 255, 180),
            success = Color(0, 255, 120),
            warning = Color(255, 80, 65),
            grid = Color(0, 120, 255),
            overlay = Color(0, 200, 255),
            scanline = Color(0, 200, 255),
            techline = Color(0, 200, 255)
        }
    },
    overwatch = {
        id = "overwatch",
        stages = overwatchStages,
        overlayMaterial = combineInsignia,
        model = "models/combine_super_soldier.mdl",
        logText = "[OWS] PRIORITY: GREEN | CITADEL RELAY: LOCK | ARMOR: CHARGED | NEURAL LINK: LIVE | ...",
        leftPanel = {unit = "UNIT: OWS-77", auth = "AUTH: ASCEND"},
        rightPanel = {sys = "SYS: KILONET", net = "NET: PROTECTED"},
        bannerPrimary = "OVERWATCH COMMAND LINK",
        bannerSecondary = "ELITE RESPONSE FRAME",
        statusLine = "CONNECTION: LIVE",
        finalStage = "DIRECTIVE FEED ONLINE",
        postLines = {
            {text = "SYSTEMS GREEN", delay = 0, sound = "oakman/deadspace/ui/error.wav"},
            {text = "BOLSTER", delay = 0.7, sound = "npc/overwatch/radiovoice/off2.wav"},
            {text = "CONTAIN", delay = 1.4, sound = "npc/overwatch/radiovoice/callhotpoint.wav"},
            {text = "JUDGMENT", delay = 2.1, sound = "npc/overwatch/radiovoice/prepareforjudgement.wav"}
        },
        colors = {
            background = Color(6, 0, 6),
            panel = Color(28, 4, 10),
            accent = Color(255, 110, 90),
            accentAlt = Color(255, 170, 120),
            success = Color(255, 205, 150),
            warning = Color(255, 80, 60),
            grid = Color(110, 20, 30),
            overlay = Color(255, 90, 70),
            scanline = Color(100, 18, 30),
            techline = Color(255, 120, 90)
        }
    }
}

-- ============================================================================
-- FONTS
-- ============================================================================

local function setupFonts()
    local function scale(size) return math.max(math.Round(ScreenScale(size)), 1) end
    surface.CreateFont("Bootup_Large", {font = "Aquire", size = scale(12), weight = 500, antialias = true})
    surface.CreateFont("Bootup_Medium", {font = "Aquire", size = scale(9), weight = 500, antialias = true})
    surface.CreateFont("Bootup_Small", {font = "Aquire", size = scale(7), weight = 500, antialias = true})
    surface.CreateFont("Bootup_Tiny", {font = "Aquire", size = scale(6), weight = 500, antialias = true})
end
hook.Add("PlayerInitialSpawn", "Bootup_SetupFonts", setupFonts)

-- ============================================================================
-- BOOT MANAGER (State)
-- ============================================================================

local Boot = {
    active = false,
    postActive = false,
    startTime = 0,
    stageIndex = 1,
    style = BootStyles.combine,
    modelEntity = nil,
    characterID = nil,
    fallbackPlayed = false,
    playedIDs = {},
    -- post-boot specific
    postSoundsPlayed = {},
    postDropPlayed = false,
    postFinalPlayed = false,
    -- ambient sounds
    ambienceSound = nil,
    ambienceFade = 0,
    manhackSound = nil,
    manhackFade = 0,
}

-- Helper: Get character model (if any)
local function getCharacterModel()
    local ply = LocalPlayer()
    if not IsValid(ply) then return nil end
    local char = ply.GetCharacter and ply:GetCharacter()
    if not char then return nil end
    if char.IsOW and char:IsOW() then
        return "models/Combine_Soldier.mdl"
    end
    return char:GetModel()
end

-- Determine display model based on style and character
local function getDisplayModel(style)
    if style.id == "combine" or style.id == "overwatch" then
        local model = getCharacterModel()
        if model then return model end
    end
    return style.model
end

-- Set active style (recreates model if needed)
function Boot:SetStyle(styleName)
    local newStyle = BootStyles[styleName] or BootStyles.combine
    if newStyle == self.style then return end
    self.style = newStyle
    if IsValid(self.modelEntity) then
        self.modelEntity:Remove()
        self.modelEntity = nil
    end
end

-- Start bootup sequence
function Boot:Start(styleName, charID)
    if charID and self.playedIDs[charID] then return end
    if not charID and self.fallbackPlayed then return end

    self:SetStyle(styleName)

    if charID then
        self.playedIDs[charID] = true
        self.characterID = charID
    else
        self.fallbackPlayed = true
        self.characterID = nil
    end

    -- Reset state
    self.active = true
    self.postActive = false
    self.startTime = CurTime()
    self.stageIndex = 1

    -- Stop previous hooks and sounds
    hook.Remove("HUDPaint", "Bootup_HUD")
    hook.Remove("Think", "Bootup_Think")
    hook.Remove("HUDPaint", "Bootup_PostText")
    if self.ambienceSound then self.ambienceSound:Stop() end
    if self.manhackSound then self.manhackSound:Stop() end
    table.Empty(self.postSoundsPlayed)
    self.postDropPlayed = false
    self.postFinalPlayed = false
    self.ambienceFade = 0
    self.manhackFade = 0

    -- Start ambient sounds
    self.ambienceSound = CreateSound(LocalPlayer(), "oakman/deadspace/ambient/mx_drone_ominous_moody_01.mp3")
    if self.ambienceSound then self.ambienceSound:PlayEx(0.7, 100) end
    self.manhackSound = CreateSound(LocalPlayer(), "ambient/levels/canals/manhack_machine_loop1.wav")
    if self.manhackSound then self.manhackSound:PlayEx(0.2, 100) end

    -- Add hooks
    hook.Add("HUDPaint", "Bootup_HUD", function() self:Draw() end)
    hook.Add("Think", "Bootup_Think", function() self:Think() end)
end

function Boot:Stop()
    self.active = false
    self.postActive = false
    if IsValid(self.modelEntity) then self.modelEntity:Remove() end
    hook.Remove("HUDPaint", "Bootup_HUD")
    hook.Remove("Think", "Bootup_Think")
    hook.Remove("HUDPaint", "Bootup_PostText")
    if self.ambienceSound then self.ambienceSound:Stop() end
    if self.manhackSound then self.manhackSound:Stop() end
end

-- Transition to post-bootup text
function Boot:StartPostBoot()
    self.active = false
    self.postActive = true
    self.startTime = CurTime()
    table.Empty(self.postSoundsPlayed)
    self.postDropPlayed = false
    self.postFinalPlayed = false
    hook.Add("HUDPaint", "Bootup_PostText", function() self:DrawPost() end)

    -- Stop model rendering
    if IsValid(self.modelEntity) then
        self.modelEntity:Remove()
        self.modelEntity = nil
    end
end

-- Think: handle stage sounds and termination
function Boot:Think()
    if not self.active then return end
    local elapsed = CurTime() - self.startTime
    local stages = self.style.stages

    -- Play stage sounds
    if self.stageIndex <= #stages and elapsed >= stages[self.stageIndex].time then
        local snd = stages[self.stageIndex].sound
        if snd then surface.PlaySound(snd) end
        self.stageIndex = self.stageIndex + 1
    end

    -- Fade manhack sound during exit animation
    local animStart = BOOTUP_DURATION - 1.2
    if self.manhackSound and elapsed > animStart then
        self.manhackFade = math.min(1, self.manhackFade + FrameTime() / 1.2)
        self.manhackSound:ChangeVolume(0.2 * (1 - self.manhackFade), 0)
        if self.manhackFade >= 1 then
            self.manhackSound:Stop()
            self.manhackSound = nil
        end
    end

    -- End bootup
    if elapsed > BOOTUP_DURATION then
        surface.PlaySound("oakman/deadspace/ui/hud_save_confirm.wav")
        self:StartPostBoot()
    end
end

-- ============================================================================
-- DRAWING HELPERS
-- ============================================================================

local function smoothstep(a, b, t)
    t = math.Clamp((t - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)
end

local function drawHexagons(sw, sh, elapsed, fadeOut, theme)
    local fade = 1
    if elapsed > 2.5 then
        fade = math.Clamp(1 - (elapsed - 2.5)/1.2, 0, 1)
    end
    fade = fade * (1 - fadeOut)
    if fade <= 0.01 then return end
    local hexSize = 48
    local hexH = math.sqrt(3) * hexSize / 2
    local t = CurTime() * 0.5
    for y = -hexH, sh + hexH, hexH * 1.5 do
        for x = -hexSize, sw + hexSize, hexSize * 1.7 do
            local offset = ((y/hexH) % 2 == 0) and 0 or hexSize * 0.85
            local px = x + offset + math.sin(t + y*0.01)*8
            local py = y + math.cos(t + x*0.01)*8
            local alpha = (12 + 8 * math.sin(t*2 + x*0.03 + y*0.02)) * fade
            surface.SetDrawColor(0, 180, 255, alpha)
            draw.NoTexture()
            surface.DrawPoly({
                {x = px + hexSize*0.5, y = py},
                {x = px + hexSize, y = py + hexH*0.5},
                {x = px + hexSize, y = py + hexH*1.5},
                {x = px + hexSize*0.5, y = py + hexH*2},
                {x = px, y = py + hexH*1.5},
                {x = px, y = py + hexH*0.5},
            })
        end
    end
end

local function drawGrid(sw, sh, fadeOut, theme, elapsed)
    local gridSpacing = ScreenScale(16)
    local alpha = 30 * (1 - fadeOut)
    if elapsed < 2.5 then
        alpha = alpha * math.Clamp(elapsed / 1.2, 0.2, 1)
    end
    surface.SetDrawColor(theme.grid.r, theme.grid.g, theme.grid.b, alpha)
    for x = 0, sw, gridSpacing do surface.DrawLine(x, 0, x, sh) end
    for y = 0, sh, gridSpacing do surface.DrawLine(0, y, sw, y) end
end

local function drawScanlines(sw, sh, fadeOut, theme)
    for i = 0, sh, ScreenScale(3) do
        surface.SetDrawColor(theme.scanline.r, theme.scanline.g, theme.scanline.b, 10 * (1 - fadeOut))
        surface.DrawRect(0, i, sw, 1)
    end
end

local function drawTopBar(sw, sh, theme, fadeOut, elapsed)
    local barH = ScreenScale(19)
    surface.SetDrawColor(theme.panel.r, theme.panel.g, theme.panel.b, 180 * (1 - fadeOut))
    surface.DrawRect(0, 0, sw, barH)

    local logText = Boot.style.logText
    local scrollX = -((CurTime() * 120) % (sw + 600)) + 40
    draw.SimpleText(logText, "Bootup_Small", scrollX, barH/2, Color(theme.accent.r, theme.accent.g, theme.accent.b, 220 * (1 - fadeOut)), 0, TEXT_ALIGN_CENTER)

    -- Dynamic info updates
    local updates = {
        {t=2, text="MEMORY BANKS: OK"}, {t=4, text="NETWORK: SYNCHRONIZED"}, {t=6, text="BIOSIGNATURE: VERIFIED"},
        {t=8, text="ENCRYPTION: ACTIVE"}, {t=10, text="TACTICAL FEED: ONLINE"}, {t=12, text="UNIT DATA: RECEIVED"},
        {t=14, text="MISSION: STANDBY"},
    }
    for _,v in ipairs(updates) do
        if elapsed > v.t and elapsed < v.t + 1.5 then
            draw.SimpleText(v.text, "Bootup_Small", sw - 260, barH/2, Color(theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, 220 * (1 - fadeOut)), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end
end

local function drawSidePanel(x, y, w, h, theme, fadeOut, isLeft)
    surface.SetDrawColor(theme.panel.r, theme.panel.g, theme.panel.b, 180 * (1 - fadeOut))
    surface.DrawRect(x, y, w, h)

    local cx, cy = x + w/2, y + ScreenScale(32)
    local t = CurTime()
    draw.NoTexture()
    for i = 0, 2 do
        local radius = ScreenScale(20 + i*8) + math.sin(t*2 + i) * ScreenScale(2)
        surface.SetDrawColor(theme.accent.r, theme.accent.g, theme.accent.b, math.max(20, 70 - i*15) * (1 - fadeOut))
        surface.DrawCircle(cx, cy, radius, theme.accent.r, theme.accent.g, theme.accent.b, 255)
    end
    surface.SetDrawColor(theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, 200 * (1 - fadeOut))
    surface.DrawCircle(cx, cy, ScreenScale(5) + math.sin(t*4)*2, theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, 255)

    for i = 1, 5 do
        local n = string.format("%04d", math.random(0, 9999))
        local align = isLeft and TEXT_ALIGN_LEFT or TEXT_ALIGN_RIGHT
        local textX = isLeft and x + ScreenScale(12) or x + w - ScreenScale(12)
        draw.SimpleText(n, "Bootup_Tiny", textX, y + ScreenScale(50) + i * ScreenScale(14), Color(theme.accent.r, theme.accent.g, theme.accent.b, 110 * (1 - fadeOut)), align, TEXT_ALIGN_CENTER)
    end

    local panelText = isLeft and Boot.style.leftPanel or Boot.style.rightPanel
    if panelText then
        local line1 = isLeft and panelText.unit or panelText.sys
        local line2 = isLeft and panelText.auth or panelText.net
        draw.SimpleText(line1 or "", "Bootup_Small", x + ScreenScale(12), y + h - ScreenScale(34), Color(theme.accent.r, theme.accent.g, theme.accent.b, 200 * (1 - fadeOut)), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(line2 or "", "Bootup_Small", x + ScreenScale(12), y + h - ScreenScale(18), Color(theme.accent.r, theme.accent.g, theme.accent.b, 150 * (1 - fadeOut)), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end
end

local function drawCornerBrackets(sw, sh, fadeOut, theme, ease)
    local len = 60
    local thick = 5
    local col = Color(theme.accent.r, theme.accent.g, theme.accent.b, 180 * (1 - fadeOut))
    local anim = math.abs(math.sin(CurTime() * 2)) * 10
    local offX = sw * ease
    -- Top left
    surface.SetDrawColor(col)
    surface.DrawRect(-offX, 0, len + anim, thick)
    surface.DrawRect(-offX, 0, thick, len + anim)
    -- Top right
    surface.DrawRect(sw - len - anim + offX, 0, len + anim, thick)
    surface.DrawRect(sw - thick + offX, 0, thick, len + anim)
    -- Bottom left
    surface.DrawRect(-offX, sh - thick, len + anim, thick)
    surface.DrawRect(-offX, sh - len - anim, thick, len + anim)
    -- Bottom right
    surface.DrawRect(sw - len - anim + offX, sh - thick, len + anim, thick)
    surface.DrawRect(sw - thick + offX, sh - len - anim, thick, len + anim)
end

local function drawTechLines(sw, sh, fadeOut, theme)
    local y = sh * 0.8
    local w = sw * 0.5
    local h = ScreenScale(2)
    local x = (CurTime() * 200) % (sw + w) - w
    surface.SetDrawColor(theme.techline.r, theme.techline.g, theme.techline.b, 120 * (1 - fadeOut))
    surface.DrawRect(x, y, w, h)
    surface.DrawRect(sw - x, y + ScreenScale(15), w * 0.7, h)
end

local function drawModelAndFrame(shieldX, shieldY, shieldSize, theme, fadeOut, elapsed)
    local style = Boot.style
    if not IsValid(Boot.modelEntity) then
        local modelPath = getDisplayModel(style)
        Boot.modelEntity = ClientsideModel(modelPath, RENDERGROUP_OPAQUE)
        if IsValid(Boot.modelEntity) then
            Boot.modelEntity:SetNoDraw(true)
            local seq = Boot.modelEntity:LookupSequence("idle_unarmed")
            if seq <= 0 then seq = Boot.modelEntity:SelectWeightedSequence(ACT_IDLE) end
            if seq > 0 then Boot.modelEntity:ResetSequence(seq) end
        end
    end
    if not IsValid(Boot.modelEntity) then return end

    local accessGranted = false
    local finalName = style.finalStage or "ACCESS GRANTED"
    for _, stage in ipairs(style.stages) do
        if stage.text == finalName and elapsed >= stage.time then
            accessGranted = true
            break
        end
    end
    local outlineCol = accessGranted and Color(theme.success.r, theme.success.g, theme.success.b, 220 * (1 - fadeOut)) or Color(theme.accent.r, theme.accent.g, theme.accent.b, 180 * (1 - fadeOut))
    surface.SetDrawColor(outlineCol)
    surface.DrawOutlinedRect(shieldX - ScreenScale(4), shieldY - ScreenScale(4), shieldSize + ScreenScale(8), shieldSize + ScreenScale(8), ScreenScale(2))
    -- Brackets around model frame
    local bL, bT = ScreenScale(16), ScreenScale(2)
    surface.DrawRect(shieldX - ScreenScale(8), shieldY - ScreenScale(8), bL, bT)
    surface.DrawRect(shieldX - ScreenScale(8), shieldY - ScreenScale(8), bT, bL)
    surface.DrawRect(shieldX + shieldSize - bL + ScreenScale(8), shieldY - ScreenScale(8), bL, bT)
    surface.DrawRect(shieldX + shieldSize + ScreenScale(8) - bT, shieldY - ScreenScale(8), bT, bL)
    surface.DrawRect(shieldX - ScreenScale(8), shieldY + shieldSize + ScreenScale(8) - bT, bL, bT)
    surface.DrawRect(shieldX - ScreenScale(8), shieldY + shieldSize - bL + ScreenScale(8), bT, bL)
    surface.DrawRect(shieldX + shieldSize - bL + ScreenScale(8), shieldY + shieldSize + ScreenScale(8) - bT, bL, bT)
    surface.DrawRect(shieldX + shieldSize + ScreenScale(8) - bT, shieldY + shieldSize - bL + ScreenScale(8), bT, bL)

    -- Render model in 3D
    local camPos = Vector(60, 0, 80)
    local camAng = (Vector(0, 0, 40) - camPos):Angle()
    cam.Start3D(camPos, camAng, 45, shieldX, shieldY, shieldSize, shieldSize)
        render.SuppressEngineLighting(true)
        Boot.modelEntity:SetPos(Vector(0,0,0))
        Boot.modelEntity:SetAngles(Angle(0, (CurTime() * 20) % 360, 0))
        render.MaterialOverride(wireframeMat)
        render.SetColorModulation(theme.accent.r/255, theme.accent.g/255, theme.accent.b/255)
        Boot.modelEntity:DrawModel()
        render.MaterialOverride()
        render.SetColorModulation(1,1,1)
        render.SuppressEngineLighting(false)
    cam.End3D()
end

-- ============================================================================
-- MAIN DRAW FUNCTION (Bootup)
-- ============================================================================

function Boot:Draw()
    if not self.active then return end
    local elapsed = CurTime() - self.startTime
    local sw, sh = ScrW(), ScrH()
    local theme = self.style.colors

    -- Exit animation
    local animOut = 0
    local animStart = BOOTUP_DURATION - 1.2
    if elapsed > animStart then
        animOut = math.Clamp((elapsed - animStart) / 1.0, 0, 1)
    end
    local ease = animOut > 0 and (1 - math.cos(animOut * math.pi)) * 0.5 or 0

    -- Background
    surface.SetDrawColor(theme.background.r, theme.background.g, theme.background.b, 255 * (1 - animOut))
    surface.DrawRect(0, 0, sw, sh)

    drawHexagons(sw, sh, elapsed, animOut, theme)
    drawGrid(sw, sh, animOut, theme, elapsed)

    if self.style.id == "overwatch" then
        local barWidth = ScreenScale(6)
        surface.SetDrawColor(theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, 30 * (1 - animOut))
        surface.DrawRect(sw * 0.28, 0, barWidth, sh)
        surface.DrawRect(sw * 0.72, 0, barWidth, sh)
    end

    drawScanlines(sw, sh, animOut, theme)
    drawTopBar(sw, sh, theme, animOut, elapsed)

    -- Left and Right panels
    local panelW, panelH = ScreenScale(110), sh * 0.7
    local leftX = -panelW * ease
    local rightX = sw - panelW + panelW * ease
    local panelY = sh * 0.15
    drawSidePanel(leftX, panelY, panelW, panelH, theme, animOut, true)
    drawSidePanel(rightX, panelY, panelW, panelH, theme, animOut, false)

    -- Central overlay
    local shieldSize = math.min(sw * 0.45, sh * 0.55)
    local shieldX = sw/2 - shieldSize/2 - sw * 0.5 * ease
    local shieldY = sh/2 - shieldSize/2
    if self.style.overlayMaterial then
        surface.SetMaterial(self.style.overlayMaterial)
        surface.SetDrawColor(theme.overlay.r, theme.overlay.g, theme.overlay.b, 90 * (1 - animOut))
        surface.DrawTexturedRect(shieldX, shieldY, shieldSize, shieldSize)
    end

    drawModelAndFrame(shieldX, shieldY, shieldSize, theme, animOut, elapsed)

    -- Banner text above model
    draw.SimpleText(self.style.bannerPrimary, "Bootup_Small", sw/2 - sw * 0.5 * ease, shieldY - ScreenScale(22), Color(theme.accent.r, theme.accent.g, theme.accent.b, 255 * (1 - animOut)), TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
    draw.SimpleText(self.style.bannerSecondary, "Bootup_Tiny", sw/2 - sw * 0.5 * ease, shieldY - ScreenScale(10), Color(theme.accent.r, theme.accent.g, theme.accent.b, 180 * (1 - animOut)), TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)

    -- Loading bar
    local barW, barH = sw * 0.4, ScreenScale(9)
    local barX = sw/2 - barW/2 - sw * 0.5 * ease
    local barY = sh * 0.92
    local progress = math.Clamp(elapsed / BOOTUP_DURATION, 0, 1)

    surface.SetDrawColor(theme.panel.r, theme.panel.g, theme.panel.b, 80 * (1 - animOut))
    surface.DrawRect(barX, barY, barW, barH)
    local fillW = barW * progress
    surface.SetDrawColor(theme.accent.r, theme.accent.g, theme.accent.b, 220 * (1 - animOut))
    surface.DrawRect(barX, barY, fillW, barH)
    -- Highlight effect
    local highlightW = math.max(ScreenScale(16), barW * 0.12)
    local highlightX = barX + fillW - highlightW/2 + math.sin(CurTime()*2) * ScreenScale(6)
    if fillW > highlightW then
        for i = 0, highlightW, 2 do
            local grad = 180 * (1 - (i/highlightW)) * (1 - animOut)
            surface.SetDrawColor(theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, grad)
            surface.DrawRect(highlightX + i, barY, 2, barH)
        end
    end
    for i = 0, barH-1, ScreenScale(1.5) do
        local alpha = 30 + 20 * math.sin(CurTime()*4 + i)
        surface.SetDrawColor(theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, alpha * (1 - animOut))
        surface.DrawRect(barX, barY + i, fillW, 1)
    end
    surface.SetDrawColor(255,255,255,40 * (1 - animOut))
    surface.DrawOutlinedRect(barX, barY, barW, barH)

    draw.SimpleText(self.style.statusLine, "Bootup_Tiny", sw/2 - sw * 0.5 * ease, barY - ScreenScale(10), Color(theme.success.r, theme.success.g, theme.success.b, 200 * (1 - animOut)), TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)

    -- Bootup stage text (typewriter)
    local stageText = ""
    for _, stage in ipairs(self.style.stages) do
        if elapsed >= stage.time then stageText = stage.text end
    end
    local chars = math.floor(math.Clamp((elapsed % 2) * #stageText, 0, #stageText))
    local shown = string.sub(stageText, 1, chars)
    draw.SimpleText(shown, "Bootup_Large", sw/2 - sw * 0.5 * ease, shieldY + shieldSize + ScreenScale(12), Color(theme.accent.r, theme.accent.g, theme.accent.b, 255 * (1 - animOut)), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    drawTechLines(sw, sh, animOut, theme)
    drawCornerBrackets(sw, sh, animOut, theme, ease)
end

-- ============================================================================
-- POST-BOOTUP DRAW
-- ============================================================================

function Boot:DrawPost()
    if not self.postActive then return end
    local elapsed = CurTime() - self.startTime
    local sw, sh = ScrW(), ScrH()
    local theme = self.style.colors
    local lines = self.style.postLines
    if #lines == 0 then return end

    local finalDelay = lines[#lines].delay or 0
    local showAll = elapsed >= finalDelay + 0.2
    local hideAll = elapsed >= finalDelay + 1.8
    local fadeStart = finalDelay + 1.8
    local fade = hideAll and math.Clamp(1 - (elapsed - fadeStart) / 0.8, 0, 1) or 1

    if showAll and not self.postDropPlayed then
        surface.PlaySound("buttons/combine_button7.wav")
        self.postDropPlayed = true
    end
    if hideAll and not self.postFinalPlayed then
        surface.PlaySound("npc/overwatch/radiovoice/off2.wav")
        self.postFinalPlayed = true
    end

    surface.SetDrawColor(theme.background.r, theme.background.g, theme.background.b, 180 * fade)
    surface.DrawRect(0, 0, sw, sh)

    -- Animated reticle
    local cx, cy = sw * 0.5, sh * 0.42
    local baseRad = math.min(sw, sh) * 0.18
    local growth = math.min(baseRad * 0.4, elapsed * ScreenScale(2))
    local spin = CurTime() * 25
    draw.NoTexture()
    for i = 0, 2 do
        local rad = baseRad + growth + i * ScreenScale(10) + math.sin(CurTime() * 1.2 + i) * ScreenScale(1.5)
        surface.SetDrawColor(theme.accent.r, theme.accent.g, theme.accent.b, (110 - i*20) * fade)
        surface.DrawCircle(cx, cy, rad, theme.accent.r, theme.accent.g, theme.accent.b, (110 - i*20) * fade)
    end
    surface.SetDrawColor(theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, 90 * fade)
    local inner = baseRad * 0.4
    local outer = baseRad + growth + ScreenScale(24)
    for i = 0, 3 do
        local ang = math.rad(spin + i * 90)
        local sx = cx + math.cos(ang) * inner
        local sy = cy + math.sin(ang) * inner
        local ex = cx + math.cos(ang) * outer
        local ey = cy + math.sin(ang) * outer
        surface.DrawLine(sx, sy, ex, ey)
    end
    for i = 0, 1 do
        local ang = math.rad(spin * 0.5 + i * 180)
        local rad = inner * 0.8
        local ox = cx + math.cos(ang) * rad
        local oy = cy + math.sin(ang) * rad
        surface.DrawCircle(ox, oy, ScreenScale(6) + i * ScreenScale(2), theme.accentAlt.r, theme.accentAlt.g, theme.accentAlt.b, 90 * fade)
    end

    -- Text lines
    local spacing = ScreenScale(22)
    local baseY = sh * 0.38
    for i, line in ipairs(lines) do
        local appear = line.delay or 0
        local visible = showAll or elapsed >= appear
        if visible then
            if not self.postSoundsPlayed[i] and line.sound then
                surface.PlaySound(line.sound)
                self.postSoundsPlayed[i] = true
            end
            local alpha = math.Clamp((elapsed - appear) / 0.35, 0, 1) * fade
            local col = Color(theme.accent.r, theme.accent.g, theme.accent.b, 255 * alpha)
            if i == 1 then
                col = Color(theme.success.r, theme.success.g, theme.success.b, 255 * alpha)
            elseif i == #lines then
                local flash = 0.5 + 0.5 * math.sin(CurTime() * 6)
                col = Color(theme.warning.r, theme.warning.g, theme.warning.b, (150 + 105 * flash) * alpha)
            end
            draw.SimpleText(line.text, "Bootup_Medium", sw/2, baseY + (i-1) * spacing, col, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    if elapsed >= finalDelay + 3.2 then
        self.postActive = false
        hook.Remove("HUDPaint", "Bootup_PostText")
    end
end

-- ============================================================================
-- NETWORK RECEIVER
-- ============================================================================

net.Receive("ixCombineHUDBootup", function()
    local isOverwatch = net.ReadBool()
    local charID = net.ReadUInt(32) or 0
    local style = isOverwatch and "overwatch" or "combine"
    Boot:Start(style, charID)
end)

-- Ambient sound fade when boot not active (cleanup)
hook.Add("Think", "Bootup_AmbientFade", function()
    if Boot.ambienceSound and not Boot.active then
        Boot.ambienceFade = math.min(1, Boot.ambienceFade + FrameTime() * 0.07)
        Boot.ambienceSound:ChangeVolume(0.7 * (1 - Boot.ambienceFade), 0)
        if Boot.ambienceFade >= 1 then
            Boot.ambienceSound:Stop()
            Boot.ambienceSound = nil
        end
    end
end)