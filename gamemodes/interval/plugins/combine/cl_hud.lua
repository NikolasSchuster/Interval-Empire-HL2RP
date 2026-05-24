local PLUGIN = PLUGIN

PLUGIN.sociostatusColors = {
	GREEN = Color(0, 255, 0),
	BLUE = Color(0, 128, 255),
	YELLOW = Color(255, 255, 0),
	RED = Color(255, 0, 0),
	BLACK = Color(128, 128, 128)
}


surface.CreateFont("ixBuildingNotificationFont", {font = "Aquire", size = ScreenScale(7), weight = 600})
surface.CreateFont("stability.alert", {font = "Noto Sans Mono Light", size = 48, weight = 100, extended = true})
surface.CreateFont("CombineReservesLabel", {font = "Trebuchet MS", size = math.max(ScreenScale(6.5), math.floor(ScrH() * 0.018)), weight = 700, scanlines = 2, outline = true})
surface.CreateFont("CombineInterface", {font = "Trebuchet MS", size = ScreenScale(7), weight = 400, scanlines = 2})
surface.CreateFont("CombineInterfaceSmall", {font = "Trebuchet MS", size = ScreenScale(5.5), weight = 300, scanlines = 1})
surface.CreateFont("CombineInterfaceLarge", {font = "Trebuchet MS", size = ScreenScale(8), weight = 700, scanlines = 1, outline = true})
surface.CreateFont("CombineData", {font = "OCR A Extended", size = ScreenScale(10), weight = 1000, scanlines = 2, outline = true})
surface.CreateFont("CombineTitle", {font = "Aquire", size = ScreenScale(8), weight = 600, outline = true})
surface.CreateFont("ixCombineHUDFontSmall", {font = "OCR A Extended", size = math.max(ScreenScale(7), math.floor(ScrH() * 0.018)), weight = 800, scanlines = 1, outline = true})
surface.CreateFont("CombineInterfaceNumberLarge", {font = "Trebuchet MS", size = math.max(ScreenScale(7.5), math.floor(ScrH() * 0.025)), weight = 400, scanlines = 1, outline = true})
surface.CreateFont("CombineInterfaceWeaponLarge", {font = "Trebuchet MS", size = ScreenScale(6.5), weight = 700, scanlines = 1, outline = true})
surface.CreateFont("CombineStaminaLarge", {font = "Trebuchet MS", size = math.max(ScreenScale(6.5), math.floor(ScrH() * 0.022)), weight = 700, outline = true})

local STAMINA_LOW_THRESHOLD = 0.35
local CROSSHAIR_ADS_WHITELIST = {weapon_ar2 = true, weapon_rpg = true, weapon_smg1 = true, weapon_pistol = true, weapon_357 = true, weapon_frag = true}

local ui = {
    margin = ScreenScale(12),
    smallMargin = ScreenScale(6),
    lineHeight = ScreenScale(12),
    spacing = ScreenScale(8),
    borderSize = 1,
    scanlineHeight = 2,
    gridSize = ScreenScale(4),
    glowStrength = 0.3
}

/*
local combineColors = {
    orange = Color(255, 150, 0, 255), orangeDim = Color(255, 150, 0, 180), orangeBright = Color(255, 200, 50, 255),
    blue = Color(100, 150, 255, 255), blueDim = Color(100, 150, 255, 180), cyan = Color(0, 255, 255, 255),
    green = Color(0, 255, 100, 255), yellow = Color(255, 255, 0, 255), red = Color(255, 50, 50, 255),
    white = Color(255, 255, 255, 255), whiteAlpha = Color(255, 255, 255, 200), dark = Color(20, 20, 20, 200),
    scanline = Color(255, 150, 0, 40), grid = Color(255, 150, 0, 80),
    crosshairBase = Color(80, 180, 255, 220), crosshairHighlight = Color(140, 255, 255, 230), crosshairReload = Color(255, 255, 255, 240)
}

local overwatchColors = {
    orange = Color(255, 90, 70, 255), orangeDim = Color(190, 60, 50, 220), orangeBright = Color(255, 170, 140, 255),
    blue = Color(140, 30, 40, 255), blueDim = Color(90, 15, 25, 220), cyan = Color(255, 140, 120, 255),
    green = Color(160, 255, 160, 255), yellow = Color(255, 210, 90, 255), red = Color(255, 80, 80, 255),
    white = Color(255, 230, 220, 255), whiteAlpha = Color(255, 200, 190, 200), dark = Color(8, 0, 10, 200),
    scanline = Color(140, 20, 30, 60), grid = Color(160, 30, 40, 90),
    crosshairBase = Color(255, 90, 70, 220), crosshairHighlight = Color(255, 170, 140, 235), crosshairReload = Color(255, 220, 200, 255)
}
*/

local combineColors = {
    orange = Color(255, 150, 0, 255), orangeDim = Color(255, 150, 0, 180), orangeBright = Color(255, 200, 50, 255),
    blue = Color(255, 150, 0, 255), blueDim = Color(255, 150, 0, 180), cyan = Color(255, 200, 50, 255),
    green = Color(0, 255, 100, 255), yellow = Color(255, 255, 0, 255), red = Color(255, 50, 50, 255),
    white = Color(255, 255, 255, 255), whiteAlpha = Color(255, 255, 255, 200), dark = Color(20, 20, 20, 200),
    scanline = Color(255, 150, 0, 40), grid = Color(255, 150, 0, 80),
    crosshairBase = Color(255, 150, 0, 255), crosshairHighlight = Color(255, 174, 61), crosshairReload = Color(255, 214, 103),
}

local overwatchColors = {
    orange = Color(255, 150, 0, 255), orangeDim = Color(255, 150, 0, 180), orangeBright = Color(255, 200, 50, 255),
    blue = Color(255, 150, 0, 255), blueDim = Color(255, 150, 0, 180), cyan = Color(255, 200, 50, 255),
    green = Color(0, 255, 100, 255), yellow = Color(255, 255, 0, 255), red = Color(255, 50, 50, 255),
    white = Color(255, 255, 255, 255), whiteAlpha = Color(255, 255, 255, 200), dark = Color(20, 20, 20, 200),
    scanline = Color(255, 150, 0, 40), grid = Color(255, 150, 0, 80),
    crosshairBase = Color(255, 150, 0, 255), crosshairHighlight = Color(255, 174, 61), crosshairReload = Color(255, 214, 103),
}

local colors = combineColors
local hudVars = {scanlineOffset = 0, flickerTime = 0, lastFlicker = 0, pulsePhase = 0, healthBlink = 0, ammoBlink = 0}
local scanlineCache = {}
local scanlineSpacing = 14
local ammoGradientMaterial = Material("vgui/gradient-u")
local weaponIconCache = {}

local function LerpColor(t, fromColor, toColor)
    fromColor = fromColor or color_white
    toColor = toColor or color_white
    local fromAlpha = fromColor.a or 255
    local toAlpha = toColor.a or 255

    return Color(
        Lerp(t, fromColor.r, toColor.r),
        Lerp(t, fromColor.g, toColor.g),
        Lerp(t, fromColor.b, toColor.b),
        Lerp(t, fromAlpha, toAlpha)
    )
end
local function DrawHorizontalLine(x, y, w, col, thick) thick = thick or 1; surface.SetDrawColor(col); surface.DrawRect(x, y, w, thick) end; local function DrawVerticalLine(x, y, h, col, thick) thick = thick or 1; surface.SetDrawColor(col); surface.DrawRect(x, y, thick, h) end
local function DrawCornerBrackets(x, y, w, h, col, size) size = size or ScreenScale(8); surface.SetDrawColor(col); surface.DrawRect(x, y, size, ui.borderSize); surface.DrawRect(x, y, ui.borderSize, size); surface.DrawRect(x + w - size, y, size, ui.borderSize); surface.DrawRect(x + w - ui.borderSize, y, ui.borderSize, size); surface.DrawRect(x, y + h - ui.borderSize, size, ui.borderSize); surface.DrawRect(x, y + h - size, ui.borderSize, size); surface.DrawRect(x + w - size, y + h - ui.borderSize, size, ui.borderSize); surface.DrawRect(x + w - ui.borderSize, y + h - size, ui.borderSize, size) end
local function DrawScanlines(x, y, w, h, col) col = col or colors.cyan; local key = math.floor(h + 0.5); local lines = scanlineCache[key]; if not lines then lines = {}; for i = 0, h, scanlineSpacing do lines[#lines + 1] = i end; scanlineCache[key] = lines end; local phase = CurTime() * 4; for idx = 1, #lines do local lineY = lines[idx]; local alpha = 6 + 4 * math.sin(phase + idx * 0.35); surface.SetDrawColor(col.r, col.g, col.b, math.Clamp(alpha, 2, 12)); surface.DrawRect(x, y + lineY, w, 1) end end
local function GetFlickerAlpha(ba) if CurTime() - hudVars.lastFlicker > 0.1 then hudVars.flickerTime = math.random(0.8, 1.0); hudVars.lastFlicker = CurTime() end; return ba * hudVars.flickerTime end
local function GetPulseAlpha(ba, sp) sp = sp or 4; return ba + math.sin(CurTime() * sp) * 30 end
local function UpdateActivePalette(ch) local target = combineColors; if ch and ch.IsOverwatch and ch:IsOverwatch() then target = overwatchColors elseif ch and ch.GetFaction and ch:GetFaction() == FACTION_COMBINE_ELITE then target = overwatchColors end; if target and colors ~= target then colors = target end; return colors end

//local function WeaponKeepsCrosshair(g) return IsValid(g) and CROSSHAIR_ADS_WHITELIST[g:GetClass()] or false end
//local function IsAimingDownSights(c, g) return IsValid(g) and IsValid(c) and c:KeyDown(IN_ATTACK2) end
//local function CanDisplayCrosshair(c, g) if not IsValid(g) or g:GetClass() == "weapon_physgun" or g:GetClass() == "gmod_tool" then return false end; if not c:IsOTA() or not c:IsCP() then return false end; if c:InVehicle() then return false end; if gui.IsGameUIVisible() then return false end; if c:KeyDown(IN_ATTACK2) and not WeaponKeepsCrosshair(g) then return false end; return true end

//local combineCrosshair = {lastFire = 0, expand = 0, lastClip = 0, reload = {active = false, start = 0, duration = 0.5}, color = Color(80, 180, 255, 220)}
//local function DrawCombineCrosshair(c, ch) local g = c:GetActiveWeapon(); if not CanDisplayCrosshair(c, g) then return end; ch = ch or (IsValid(c) and c.GetCharacter and c:GetCharacter()) or nil; if combineCrosshair.lastClip == nil then combineCrosshair.lastClip = g:Clip1() end; local curClip = g:Clip1(); if curClip > combineCrosshair.lastClip then combineCrosshair.reload.active = true; combineCrosshair.reload.start = CurTime(); combineCrosshair.reload.duration = 0.5 end; combineCrosshair.lastClip = curClip; if g.LastShootTime and g:LastShootTime() > combineCrosshair.lastFire then combineCrosshair.expand = 1; combineCrosshair.lastFire = g:LastShootTime() end; combineCrosshair.expand = Lerp(FrameTime() * 8, combineCrosshair.expand, 0); local baseSize = 6 * (ScrH() / 1080); local expandSize = 13 * (ScrH() / 1080); local size = Lerp(combineCrosshair.expand, baseSize, expandSize); local vel = c:GetVelocity():Length2D(); local moveFrac = math.Clamp(vel / 250, 0, 1); combineCrosshair.moveSmooth = combineCrosshair.moveSmooth or moveFrac; combineCrosshair.moveSmooth = Lerp(FrameTime() * 10, combineCrosshair.moveSmooth, moveFrac); local reloadPulse = 0; local reloadColorFrac = 0; if combineCrosshair.reload.active then local t = (CurTime() - combineCrosshair.reload.start) / combineCrosshair.reload.duration; if t < 1 then reloadPulse = 0.25 * math.abs(math.sin(t * math.pi * 4)) * (1-t); reloadColorFrac = math.Clamp(1 - t, 0, 1) else combineCrosshair.reload.active = false end end; local gap = size * (0.18 + 0.5 * (combineCrosshair.moveSmooth or moveFrac) + reloadPulse); local thick = 2; local pulse = 0.7 + 0.3 * math.abs(math.sin(CurTime() * 2)); local palette = UpdateActivePalette(ch) or colors; local baseC = (palette and palette.crosshairBase) or combineCrosshair.color; local highlightC = (palette and palette.crosshairHighlight) or Color(140, 255, 255, 220); local reloadC = (palette and palette.crosshairReload) or color_white; local col; if combineCrosshair.reload.active and reloadPulse > 0 then col = LerpColor(reloadColorFrac, baseC, reloadC) else local pf = math.Clamp((pulse - 0.7) / 0.3, 0, 1); col = LerpColor(pf, baseC, highlightC) end; local x, y = ScrW() / 2, ScrH() / 2; surface.SetDrawColor(col); local lineLen = size * 0.7; surface.DrawRect(math.floor(x - thick / 2 + 0.5), math.floor(y - gap - lineLen + 0.5), thick, lineLen); surface.DrawRect(math.floor(x - thick / 2 + 0.5), math.floor(y + gap + 0.5), thick, lineLen); surface.DrawRect(math.floor(x - gap - lineLen + 0.5), math.floor(y - thick / 2 + 0.5), lineLen, thick); surface.DrawRect(math.floor(x + gap + 0.5), math.floor(y - thick / 2 + 0.5), lineLen, thick); local arrowLen = size * 0.6; local arrowGap = gap * 9; surface.DrawLine(x - arrowGap, y - arrowGap - arrowLen, x - arrowGap, y - arrowGap); surface.DrawLine(x - arrowGap - arrowLen, y - arrowGap, x - arrowGap, y - arrowGap); surface.DrawLine(x + arrowGap, y - arrowGap - arrowLen, x + arrowGap, y - arrowGap); surface.DrawLine(x + arrowGap, y - arrowGap, x + arrowGap + arrowLen, y - arrowGap); surface.DrawLine(x - arrowGap, y + arrowGap + arrowLen, x - arrowGap, y + arrowGap); surface.DrawLine(x - arrowGap - arrowLen, y + arrowGap, x - arrowGap, y + arrowGap); surface.DrawLine(x + arrowGap, y + arrowGap + arrowLen, x + arrowGap, y + arrowGap); surface.DrawLine(x + arrowGap, y + arrowGap, x + arrowGap + arrowLen, y + arrowGap) end
//
//local overwatchCrosshair = {lastFire = 0, expand = 0, lastClip = 0, reload = {active = false, start = 0, duration = 0.65}, ringPulse = 0, spin = 0, fireHeat = 0, lastHealth = nil, damageFlashUntil = 0, damagePulseEnd = 0, damagePulseDuration = 0.45}
//local function DrawOverwatchCrosshair(c, ch) local g = c:GetActiveWeapon(); if not CanDisplayCrosshair(c, g) then return end; ch = ch or (IsValid(c) and c.GetCharacter and c:GetCharacter()) or nil; local s = overwatchCrosshair; local keepADS = WeaponKeepsCrosshair(g); local freezeSpin = keepADS and IsAimingDownSights(c, g); if s.lastClip == nil then s.lastClip = g:Clip1() end; local curClip = g:Clip1(); if curClip > s.lastClip then s.reload.active = true; s.reload.start = CurTime(); s.reload.duration = 0.65 end; s.lastClip = curClip; if g.LastShootTime and g:LastShootTime() > s.lastFire then s.expand = 1; s.lastFire = g:LastShootTime(); s.fireHeat = math.min(s.fireHeat + 1.5, 6) end; s.expand = Lerp(FrameTime() * 7, s.expand, 0); s.fireHeat = math.max(s.fireHeat - FrameTime() * 1.25, 0); local health = c:Health(); if s.lastHealth == nil then s.lastHealth = health elseif health < s.lastHealth then s.damageFlashUntil = CurTime() + 0.4; s.damagePulseEnd = CurTime() + (s.damagePulseDuration or 0.45); s.lastHealth = health elseif health > s.lastHealth then s.lastHealth = health end; local vel = c:GetVelocity():Length2D(); local moveFrac = math.Clamp(vel / 320, 0, 1); local reloadPulse = 0; if s.reload.active then local t = (CurTime() - s.reload.start) / s.reload.duration; if t < 1 then reloadPulse = 0.3 * math.abs(math.sin(t * math.pi * 3)) else s.reload.active = false end end; local baseSpin = 0; if not freezeSpin then baseSpin = 0.3 + moveFrac * 2.2 + (s.reload.active and 2 or 0) end; s.spin = (s.spin or 0) + FrameTime() * (baseSpin + s.fireHeat); local palette = UpdateActivePalette(ch) or overwatchColors or colors; local baseC = (palette and palette.overwatchCrosshairBase) or Color(255, 110, 60, 240); local highlightC = (palette and palette.overwatchCrosshairHighlight) or Color(255, 220, 120, 255); local col = baseC; if s.damageFlashUntil and CurTime() < s.damageFlashUntil then local cycle = math.abs(math.sin(CurTime() * 18)); col = LerpColor(cycle, baseC, highlightC) end; local damagePulse = 0; if s.damagePulseEnd and CurTime() < s.damagePulseEnd then local rem = s.damagePulseEnd - CurTime(); local dur = s.damagePulseDuration or 0.45; local frac = math.Clamp(rem / dur, 0, 1); damagePulse = math.abs(math.sin((1 - frac) * math.pi * 3)) * frac end; local x, y = ScrW() / 2, ScrH() / 2; local sc = ScrH() / 1080; local innerR = 3 * sc + damagePulse * 2 * sc; local gap = 4 * sc + moveFrac * 8 * sc + s.expand * 6 * sc + reloadPulse * 4 * sc + damagePulse * 6 * sc; local ringR = innerR + gap; local outerR = ringR + 3 * sc + s.expand * 3 * sc + damagePulse * 5 * sc; surface.SetDrawColor(col); surface.DrawCircle(math.floor(x + 0.5), math.floor(y + 0.5), math.floor(innerR + s.expand * 4), col.r, col.g, col.b, col.a); for i = 0, 3 do local ang = s.spin + i * (math.pi / 2); local sinA, cosA = math.sin(ang), math.cos(ang); local ix = x + cosA * ringR; local iy = y + sinA * ringR; local ox = x + cosA * outerR; local oy = y + sinA * outerR; surface.DrawLine(ix, iy, ox, oy) end; local segs = 16; local segAng = (math.pi * 2) / segs; for i = 0, segs - 1 do local off = i * segAng + s.spin * 0.25; local startA = off; local endA = off + segAng * 0.6; local sx = x + math.cos(startA) * outerR; local sy = y + math.sin(startA) * outerR; local ex = x + math.cos(endA) * outerR; local ey = y + math.sin(endA) * outerR; surface.DrawLine(sx, sy, ex, ey) end; local centerA = 120 + reloadPulse * 100 + s.expand * 80 + damagePulse * 80; surface.SetDrawColor(col.r, col.g, col.b, math.Clamp(centerA, 0, 255)); surface.DrawRect(x - 1, y - 1, 2, 2) end

//hook.Add("HUDPaint", "CombineOverwatch_Crosshair", function() local c = LocalPlayer(); if not IsValid(c) then return end; local ch = c:GetCharacter(); if not ch then return end; UpdateActivePalette(ch); if ch.IsOverwatch and ch:IsOverwatch() then DrawOverwatchCrosshair(c, ch) else DrawCombineCrosshair(c, ch) end end)

local armorAlarmSound, armorAlarmEndTime, armorAlarmActive = nil, 0, false
local function PlayArmorAlarm() if armorAlarmSound then armorAlarmSound:Stop(); armorAlarmSound = nil end; armorAlarmSound = CreateSound(LocalPlayer(), "interval_ui/alarm/alarm4.ogg"); if armorAlarmSound then armorAlarmSound:PlayEx(1, 100); armorAlarmEndTime = CurTime() + 2; armorAlarmActive = true end end
hook.Add("Think", "HLW_ArmorAlarmThink", function() if armorAlarmActive and armorAlarmSound and CurTime() > armorAlarmEndTime then armorAlarmSound:Stop(); armorAlarmSound = nil; armorAlarmActive = false; surface.PlaySound("npc/overwatch/radiovoice/off2.wav") end end)

local armorCriticalEffect = {shakeUntil = 0, crackUntil = 0, bars = {}}
local function TriggerArmorCriticalEffect() armorCriticalEffect.shakeUntil = CurTime() + 1.0; armorCriticalEffect.crackUntil = CurTime() + 1.0; armorCriticalEffect.bars = {}; for i = 1, 4 do armorCriticalEffect.bars[i] = {pos = math.Rand(0.05, 0.95), height = math.random(3, 8)} end end
local function DrawArmorCriticalIntenseOverlay() if CurTime() > (armorCriticalEffect.crackUntil or 0) then return end; local w, h = ScrW(), ScrH(); local alpha = math.Clamp((armorCriticalEffect.crackUntil - CurTime()) * 255, 0, 160); surface.SetDrawColor(45, 45, 45, alpha * 0.6); surface.DrawRect(0, 0, w, h); local spacing = 12; local offset = (CurTime() * 35) % spacing; local lineColor = 25 + 15 * math.sin(CurTime() * 6); surface.SetDrawColor(255, 0, 0, lineColor); for y = offset, h, spacing do surface.DrawRect(0, y, w, 1) end; local bars = armorCriticalEffect.bars; if bars then for i = 1, #bars do local bar = bars[i]; local y = math.Clamp(h * bar.pos, 0, h - 2); surface.SetDrawColor(255, 255, 255, 40 + alpha * 0.15); surface.DrawRect(0, y, w, bar.height or 4) end end end
local function GetArmorCriticalShake() if CurTime() < (armorCriticalEffect.shakeUntil or 0) then return math.Rand(-10,10), math.Rand(-10,10) end; return 0,0 end

function PLUGIN:HUDPaint() if ix.ii.notifications and #ix.ii.notifications > 0 then local x, y = ScrW() * 0.5, ScrH() * 0.3; local padX = ScreenScale(10); local padY = ScreenScale(8); local accentW = ScreenScale(8); local headerOffset = ScreenScale(30); local textOffset = ScreenScale(10); local notif = ix.ii.notifications[1]; local text = notif.text; local color = notif.color; local ct = CurTime(); local endT = notif.finish; ix.util.DrawText("PRIORITY TRANSMISSION", x, y - headerOffset, color, TEXT_ALIGN_CENTER, TEXT_ALIGN_LEFT, "ixBuildingNotificationFont"); if ct >= endT then table.remove(ix.ii.notifications, 1); local nextNotif = ix.ii.notifications[1]; if nextNotif and nextNotif.sound then surface.PlaySound(nextNotif.sound or "npc/roller/mine/rmine_predetonate.wav") end else local flashTime = endT - ct; local flash = math.abs(math.sin(flashTime * 4)); color = Color(color.r, color.g, color.b, color.a * flash) end; surface.SetFont("ixBuildingNotificationFont"); local w, h = surface.GetTextSize(text); local textY = y - textOffset; local padYTop = ScreenScale(1); local padYBottom = padY; surface.SetDrawColor(33,33,33,220); surface.DrawRect(x - w * 0.5 - padX, textY - h * 0.5 - padYTop, w + padX * 2, h + padYTop + padYBottom); surface.SetDrawColor(color); surface.DrawRect(x - w * 0.5 - padX, textY - h * 0.5 - padYTop, accentW, h + padYTop + padYBottom); ix.util.DrawText(text, x + 2, textY, color, TEXT_ALIGN_CENTER, TEXT_ALIGN_LEFT, "ixBuildingNotificationFont") end end

do local font = 'stability.alert'; local SC = math.Clamp(ScrH() / 1080, 0.6, 1); local ct, info; function stability.ShowAlert() ct = CurTime(); info = {text = "", col = Color(253, 0, 79), bg = Color(16, 8, 8), a = 0, targetText = ' ! СИТУАЦИЯ ДЕСТАБИЛИЗИРУЕТСЯ ! ', textSubCount = 1, textTime = ct, textTimeDelay = 0.05, endTime = ct + 30}; timer.Create('stability.alert', 8, 1, function() info = nil end) end; function stability.DrawAlert() if not info or not info.text then return end; local W, X = ScrW() / 2, 355 * SC; local ct = CurTime(); local target = info.targetText; if info.endTime <= ct and info.text == target then info.a = Lerp(0.03, info.a, 0) else info.a = Lerp(0.03, info.a, 255) end; if info.textTime <= ct and info.text:utf8len() < target:utf8len() then local p = target:utf8sub(info.textSubCount, info.textSubCount); info.text = info.text .. p; info.textSubCount = info.textSubCount + 1; info.textTime = ct + info.textTimeDelay end; local text = (info.targetText != info.text) and (info.text .. math.random(1, 9) .. '■') or info.text; surface.SetFont(font); local u, v = surface.GetTextSize(text); surface.SetDrawColor(ColorAlpha(info.col, 170 + math.abs(math.sin(ct * 5)) * 64)); v = v + 10; surface.DrawRect(W - 16 - u/2, X, 10, v); surface.DrawRect(W + u/2 + 8, X, 10, v); surface.SetDrawColor(ColorAlpha(info.bg, 200 + math.abs(math.sin(ct * 2)) * 32)); surface.DrawRect(W - 6 - u/2, X, u + 8 + 6, v); draw.SimpleText(text, font, W, X, ColorAlpha(info.col, info.a), TEXT_ALIGN_CENTER) end; hook.Add('HUDPaint', 'stability.alert', stability.DrawAlert) end

local ammoState = {lastClip = -1, fireTime = 0, popScale = 1, shakeX = 0, shakeY = 0, recoilDir = 0, glitchIntensity = 0, lastMaxClip = -1, reloadTime = 0, reloadIntensity = 0, reloadPulse = 0, iconPulseUntil = 0, iconPulseDuration = 0}
local function GetWeaponIconMaterial(w) if not IsValid(w) then return nil end; local class = w:GetClass(); if weaponIconCache[class] ~= nil then return weaponIconCache[class] or nil end; local mat; if w.IconOverride then mat = Material(w.IconOverride) end; if mat and mat:IsError() then mat = nil end; weaponIconCache[class] = mat or false; return mat end
local function DrawAmmoCounter(c) local w = c:GetActiveWeapon(); if not IsValid(w) then return end; local clip = w:Clip1(); local ammoType = w:GetPrimaryAmmoType(); local ammo = c:GetAmmoCount(ammoType); if w:GetMaxClip1() <= 0 and ammo <= 0 then return end; if ammoState.lastClip ~= clip and ammoState.lastClip > clip then ammoState.fireTime = CurTime() + 0.6; ammoState.popScale = 1.35; ammoState.glitchIntensity = 1; ammoState.recoilDir = math.Rand(0, 360) end; if w:GetMaxClip1() > 0 and ammoState.lastClip >= 0 and clip > ammoState.lastClip then ammoState.reloadTime = CurTime() + 0.8; ammoState.reloadIntensity = 1; ammoState.iconPulseDuration = 0.4; ammoState.iconPulseUntil = CurTime() + ammoState.iconPulseDuration end; ammoState.lastClip = clip; if w:GetMaxClip1() > 0 and ammoState.lastMaxClip ~= w:GetMaxClip1() then ammoState.lastMaxClip = w:GetMaxClip1() end; if CurTime() < ammoState.fireTime then ammoState.popScale = Lerp(FrameTime() * 6, ammoState.popScale, 1); ammoState.glitchIntensity = math.max(0, ammoState.glitchIntensity - FrameTime() * 2) else ammoState.popScale = 1; ammoState.glitchIntensity = 0 end; if CurTime() < ammoState.reloadTime then ammoState.reloadIntensity = math.max(0, ammoState.reloadIntensity - FrameTime() * 1.25); ammoState.reloadPulse = math.sin(CurTime() * 8) * 0.5 + 0.5 else ammoState.reloadIntensity = 0; ammoState.reloadPulse = 0 end; local recoilIntensity = ammoState.glitchIntensity * 8; ammoState.shakeX = math.sin(ammoState.recoilDir) * recoilIntensity; ammoState.shakeY = math.cos(ammoState.recoilDir) * recoilIntensity * -1; local wd = ScreenScale(74); local ht = ScreenScale(34); local x = ScrW() - wd - ui.margin + ammoState.shakeX; local y = ScrH() - ht - ui.margin + ammoState.shakeY; local slant = ScreenScale(12); local poly = {{x = x, y = y}, {x = x + wd - slant, y = y}, {x = x + wd, y = y + slant}, {x = x + wd, y = y + ht}, {x = x + slant, y = y + ht}, {x = x, y = y + ht - slant}, {x = x, y = y}}; local border = 3; local poly_bg = {{x = x + border, y = y + border}, {x = x + wd - slant - border, y = y + border}, {x = x + wd - border, y = y + slant + border}, {x = x + wd - border, y = y + ht - border}, {x = x + slant + border, y = y + ht - border}, {x = x + border, y = y + ht - slant - border}, {x = x + border, y = y + border}}; local ammoPercent = w:GetMaxClip1() > 0 and (clip / w:GetMaxClip1()) or 1; local borderColor = colors.blue; if w:GetMaxClip1() > 0 then if ammoPercent <= 0 then borderColor = colors.red elseif ammoPercent < 0.3 then borderColor = colors.yellow end end; if ammoState.reloadIntensity > 0 then borderColor = Color(math.floor(Lerp(ammoState.reloadIntensity, borderColor.r, 0)), math.floor(Lerp(ammoState.reloadIntensity, borderColor.g, 255)), math.floor(Lerp(ammoState.reloadIntensity, borderColor.b, 100)), 255) end; surface.SetDrawColor(18, 22, 30, 105); surface.DrawPoly(poly_bg); render.ClearStencil(); render.SetStencilEnable(true); render.SetStencilWriteMask(1); render.SetStencilTestMask(1); render.SetStencilReferenceValue(1); render.SetStencilCompareFunction(STENCIL_ALWAYS); render.SetStencilPassOperation(STENCIL_REPLACE); render.SetStencilFailOperation(STENCIL_KEEP); render.SetStencilZFailOperation(STENCIL_KEEP); surface.DisableClipping(true); surface.SetDrawColor(0, 136, 255, 60); surface.DrawPoly(poly_bg); render.SetStencilCompareFunction(STENCIL_EQUAL); render.SetStencilPassOperation(STENCIL_KEEP); local innerX, innerY = x + border, y + border; local innerW, innerH = wd - border * 2, ht - border * 2; surface.SetDrawColor(12, 20, 32, 55); surface.DrawRect(innerX, innerY, innerW, innerH); if ammoGradientMaterial then surface.SetMaterial(ammoGradientMaterial); surface.SetDrawColor(70, 150, 220, 40); surface.DrawTexturedRect(innerX, innerY, innerW, innerH) end; DrawScanlines(innerX, innerY, innerW, innerH, colors.cyan); surface.DisableClipping(false); render.SetStencilEnable(false); if ammoState.reloadIntensity > 0 then local glowA = ammoState.reloadIntensity * 80; surface.SetDrawColor(0, 200, 100, glowA); surface.DrawPoly(poly_bg) end; local size = ScreenScale(10); local cornerIndices = {1, 3, 5, 7}; surface.SetDrawColor(borderColor); for _, i in ipairs(cornerIndices) do local a = poly[i]; if a then local prev = poly[(i - 2) % #poly + 1]; local next = poly[i % #poly + 1]; local dx1 = prev.x - a.x; local dy1 = prev.y - a.y; local len1 = math.sqrt(dx1*dx1 + dy1*dy1); if len1 > 0 then local nx1 = dx1 / len1; local ny1 = dy1 / len1; surface.DrawLine(a.x, a.y, a.x + nx1*size, a.y + ny1*size) end; local dx2 = next.x - a.x; local dy2 = next.y - a.y; local len2 = math.sqrt(dx2*dx2 + dy2*dy2); if len2 > 0 then local nx2 = dx2 / len2; local ny2 = dy2 / len2; surface.DrawLine(a.x, a.y, a.x + nx2*size, a.y + ny2*size) end end end; local ammoText = w:GetMaxClip1() > 0 and (clip == 0 and "EMPTY" or tostring(clip)) or tostring(ammo); local textColor = Color(borderColor.r, borderColor.g, borderColor.b, 255); local fireFlash = 0; local textScale = ammoState.popScale; if ammoState.glitchIntensity > 0 then fireFlash = ammoState.glitchIntensity * 100; textColor = Color(math.min(255, borderColor.r + fireFlash), math.min(255, borderColor.g + fireFlash), math.min(255, borderColor.b + fireFlash), 255); for i = 0, 20, 4 do local go = math.Rand(-3, 3) * ammoState.glitchIntensity; surface.SetDrawColor(255, 255, 255, 40 * ammoState.glitchIntensity); surface.DrawRect(x + 5 + go, y + ht*0.44 + i - 10, wd - 10, 1) end end; if ammoState.reloadIntensity > 0 then textScale = textScale + ammoState.reloadPulse * 0.2 * ammoState.reloadIntensity; textColor = Color(math.floor(Lerp(ammoState.reloadIntensity, textColor.r, 100)), math.floor(Lerp(ammoState.reloadIntensity, textColor.g, 255)), math.floor(Lerp(ammoState.reloadIntensity, textColor.b, 100)), 255) end; surface.SetFont("CombineData"); local numW, numH = surface.GetTextSize(ammoText); local numX = x + wd/2; local numY = y + ht*0.44; if ammoState.glitchIntensity > 0 then surface.SetTextColor(textColor.r, textColor.g, textColor.b, 100 * ammoState.glitchIntensity); for offset = 2, 6, 2 do surface.SetTextPos(numX - numW/2 * textScale - offset, numY - numH/2 * textScale); surface.DrawText(ammoText); surface.SetTextPos(numX - numW/2 * textScale + offset, numY - numH/2 * textScale); surface.DrawText(ammoText) end end; if ammoState.reloadIntensity > 0 then surface.SetTextColor(0, 255, 100, 120 * ammoState.reloadIntensity); for offset = 3, 8, 2 do surface.SetTextPos(numX - numW/2 * textScale - offset, numY - numH/2 * textScale); surface.DrawText(ammoText); surface.SetTextPos(numX - numW/2 * textScale + offset, numY - numH/2 * textScale); surface.DrawText(ammoText) end end; surface.SetTextColor(textColor.r, textColor.g, textColor.b, 255); surface.SetTextPos(numX - numW/2 * textScale, numY - numH/2 * textScale); surface.DrawText(ammoText); if w:GetMaxClip1() > 0 and ammo > 0 then draw.SimpleText("/" .. ammo, "ixCombineHUDFontSmall", x + wd - ScreenScale(22), y + ht*0.18, colors.whiteAlpha, TEXT_ALIGN_LEFT) end; local iconDrawn = false; local wi = GetWeaponIconMaterial(w); if wi then local baseW = ScreenScale(32); local baseH = ScreenScale(18); local iconPulse = 0; if ammoState.iconPulseUntil and ammoState.iconPulseUntil > CurTime() and (ammoState.iconPulseDuration or 0) > 0 then local rem = ammoState.iconPulseUntil - CurTime(); iconPulse = math.Clamp(rem / ammoState.iconPulseDuration, 0, 1) end; local pulseScale = 1 + iconPulse * 0.25; local iconW = baseW * pulseScale; local iconH = baseH * pulseScale; local iconX = x + wd/2 - iconW/2; local iconY = y + ht - ScreenScale(8) - iconH/2; surface.SetMaterial(wi); surface.SetDrawColor(255, 255, 255, math.Clamp(235 + iconPulse * 40, 0, 255)); surface.DrawTexturedRect(iconX, iconY, iconW, iconH); if iconPulse > 0 then surface.SetDrawColor(0, 255, 160, 90 * iconPulse); surface.DrawOutlinedRect(iconX, iconY, iconW, iconH) end; iconDrawn = true end; if not iconDrawn then local wn = w:GetPrintName() or "UNKNOWN"; if string.len(wn) > 14 then wn = string.sub(wn, 1, 11) .. "..." end; draw.SimpleText(wn:upper(), "CombineInterfaceWeaponLarge", x + wd/2, y + ht - ScreenScale(6), colors.cyan, TEXT_ALIGN_CENTER) end end

local healthEffect = {timer = 0, last = 0, pop = 0, glitch = 0, color = nil}
local armorEffect = {timer = 0, last = 0, pop = 0, glitch = 0, color = nil}
local lastArmorValue = 0
local function DrawVitalsScanner(c, class, lastHealth, lastArmor, ox, oy, cx, cy) 
    local health = c:Health(); 
    local maxHealth = c:GetMaxHealth(); 
    local armor = c:Armor(); 
    local maxArmor = math.max(c:GetMaxArmor() or 100, 1); 
    local ch = c:GetCharacter(); 
    local isOW = ch and ch.IsOverwatch and ch:IsOverwatch(); 

    if armor == 0 and lastArmorValue > 0 then 
        TriggerArmorCriticalEffect(); 
        PlayArmorAlarm(); 
        stability.ShowAlert(); 
        armorCriticalActive = true 
    elseif armor > 0 and lastArmorValue == 0 then 
        armorCriticalActive = false 
    end; 

    lastArmorValue = armor; 

    local stamina = c:GetLocalVar("stm", 100); 
    local x = cx or ScreenScale(6); 
    local y = cy or ScreenScale(20); 
    local w = ScreenScale(90); 
    local h = ScreenScale(32); 
    surface.SetDrawColor(20, 24, 32, 180); 
    surface.DrawRect(x, y, w, h); 
    DrawScanlines(x, y, w, h, colors.cyan); 
    DrawCornerBrackets(x, y, w, h, colors.blue, ScreenScale(4)); 
    if lastHealth and health ~= lastHealth then 
        healthEffect.timer = CurTime() + 0.35; 
        healthEffect.pop = 1.2; 
        healthEffect.glitch = 1; 
        healthEffect.color = health < lastHealth and colors.red or colors.green end; if healthEffect.timer > CurTime() then healthEffect.pop = Lerp(0.18, healthEffect.pop, 1); healthEffect.glitch = math.max(0, healthEffect.glitch - FrameTime() * 2) else healthEffect.pop = 1; healthEffect.glitch = 0; healthEffect.color = nil end; if lastArmor and armor ~= lastArmor then armorEffect.timer = CurTime() + 0.35; armorEffect.pop = 1.2; armorEffect.glitch = 1; armorEffect.color = armor < lastArmor and colors.yellow or colors.cyan end; if armorEffect.timer > CurTime() then armorEffect.pop = Lerp(0.18, armorEffect.pop, 1); armorEffect.glitch = math.max(0, armorEffect.glitch - FrameTime() * 2) else armorEffect.pop = 1; armorEffect.glitch = 0; armorEffect.color = nil end; local barX = x + ScreenScale(4); local barY = y + ScreenScale(4); local barW = ScreenScale(56); local armorH = ScreenScale(3); if armor > 0 then local armorPercent = math.Clamp(armor / maxArmor, 0, 1); local armorSegments = 5; local segW = (barW - (armorSegments-1)) / armorSegments; local shakeA = 0; if armorEffect.glitch > 0 then shakeA = math.random(-2,2) * armorEffect.glitch end; local popA = armorEffect.pop or 1; local colorA = armorEffect.color; for i = 1, armorSegments do local segC = (i/armorSegments <= armorPercent) and (colorA or colors.blue) or colors.dark; local alpha = 180 + math.sin(CurTime()*4+i)*30; if armorEffect.glitch > 0 and i/armorSegments <= armorPercent then if math.random() > 0.7 then segC = Color(math.random(0,80),math.random(180,255),math.random(180,255),255) end; alpha = 255 end; local scale = popA; local segX = barX + (i-1)*(segW+1) + shakeA; local segY = barY - (scale-1)*armorH/2; local segH = armorH * scale; surface.SetDrawColor(segC.r, segC.g, segC.b, alpha); surface.DrawRect(segX, segY, segW, segH); if armorEffect.timer > CurTime() and i/armorSegments <= armorPercent then surface.SetDrawColor(segC.r, segC.g, segC.b, 80 + 80*armorEffect.glitch); surface.DrawRect(segX, segY-2, segW, segH+4) end end; draw.SimpleText("ЩИТ", "CombineInterfaceSmall", barX + barW + ScreenScale(4), barY - 2, colors.white, TEXT_ALIGN_LEFT); local armorValueC = isOW and colors.orangeBright or colors.blue; draw.SimpleText(string.format("%d/%d", math.Round(armor), math.Round(maxArmor)), "CombineInterfaceSmall", barX + barW + ScreenScale(4), barY + armorH + 1, armorValueC, TEXT_ALIGN_LEFT) else local flash = math.abs(math.sin(CurTime() * 8)); draw.SimpleText("CRITICAL", "CombineInterfaceLarge", barX + barW/2, barY + 2, Color(255, 30 + 180*flash, 30 + 80*flash, 220), TEXT_ALIGN_CENTER) end; local healthY = barY + ScreenScale(10); local healthPercent = health / maxHealth; local healthC = healthPercent > 0.6 and colors.cyan or (healthPercent > 0.3 and colors.yellow or colors.red); local barH = ScreenScale(5); local segments = 10; local segW = (barW - (segments-1)) / segments; local shake = 0; if healthEffect.glitch > 0 then shake = math.random(-2,2) * healthEffect.glitch end; local pop = healthEffect.pop or 1; local colorOverride = healthEffect.color; for i = 1, segments do local segC = (i/segments <= healthPercent) and (colorOverride or healthC) or colors.dark; local alpha = 200; if healthEffect.glitch > 0 and i/segments <= healthPercent then if math.random() > 0.7 then segC = Color(math.random(180,255),math.random(0,80),math.random(0,80),255) end; alpha = 255 end; local scale = pop; local segX = barX + (i-1)*(segW+1) + shake; local segY = healthY - (scale-1)*barH/2; local segH = barH * scale; surface.SetDrawColor(segC.r, segC.g, segC.b, alpha); surface.DrawRect(segX, segY, segW, segH); if healthEffect.timer > CurTime() and i/segments <= healthPercent then surface.SetDrawColor(segC.r, segC.g, segC.b, 80 + 80*healthEffect.glitch); surface.DrawRect(segX, segY-2, segW, segH+4) end end; local healthText = (CLASS_HUNTER and class == CLASS_HUNTER) and "SYN" or "ОБОЛОЧКА"; draw.SimpleText(healthText, "CombineInterfaceSmall", barX + barW + ScreenScale(4), healthY - 2, colors.white, TEXT_ALIGN_LEFT); draw.SimpleText(health .. "/" .. maxHealth, "CombineInterfaceSmall", barX + barW + ScreenScale(4), healthY + barH + 1, colors.cyan, TEXT_ALIGN_LEFT); local staminaY = y + h - ScreenScale(8); local staminaPercent = math.Clamp(stamina / 100, 0, 1); local lowStamina = staminaPercent <= STAMINA_LOW_THRESHOLD; local staminaC = staminaPercent > STAMINA_LOW_THRESHOLD and colors.cyan or colors.red; local baseR = ScreenScale(2.8); local centerX = barX + baseR + 2; local centerY = staminaY + baseR + 2; local pulseFrac = lowStamina and (1 + 0.35 * math.sin(CurTime() * 8)) or 1; local radius = baseR * pulseFrac; local pulseAlpha = lowStamina and (180 + 60 * math.abs(math.sin(CurTime() * 9))) or 200; surface.SetDrawColor(staminaC.r, staminaC.g, staminaC.b, math.Clamp(pulseAlpha, 120, 255)); surface.DrawCircle(centerX, centerY, math.floor(radius + 0.5), staminaC.r, staminaC.g, staminaC.b, math.Clamp(pulseAlpha, 120, 255)); if lowStamina then local outerAlpha = 60 + 40 * math.abs(math.sin(CurTime() * 6)); surface.DrawCircle(centerX, centerY, math.floor(radius + ScreenScale(0.8)), staminaC.r, staminaC.g, staminaC.b, outerAlpha) end; local textC = staminaC; if lowStamina then local flash = 0.5 + 0.5 * math.sin(CurTime() * 9); textC = Color(255, Lerp(flash, 110, 220), Lerp(flash, 90, 200), 255) end; draw.SimpleText(math.Round(stamina) .. "%", "CombineStaminaLarge", barX + ScreenScale(10), staminaY - ScreenScale(0.5), textC, TEXT_ALIGN_LEFT) end

local classTextMapping = {}
local classPairs = {{"CLASS_OVERWATCH_SOLDIER","OWS"},{"CLASS_ELITE_OVERWATCH","OWE"},{"CLASS_ELITE_SUPPRESSOR","SUP"},{"CLASS_OVERWATCH_SUPER","SUPR"},{"CLASS_OVERWATCH_ORDINAL","ORD"},{"CLASS_METROPOLICE_GRUNTORDINAL","ORD-G"},{"CLASS_ELITE_HAMMER","HAMMER"},{"CLASS_METROPOLICE_GRUNT","GRNT"},{"CLASS_METROPOLICE_PILOT","PILOT"},{"CLASS_METROPOLICE_PILOTLEADER","PILOT-L"},{"CLASS_HUNTER","SYN-H"},{"CLASS_METROPOLICE_OFFICER","RL+"},{"CLASS_METROPOLICE_NCO","LEADER"},{"CLASS_METROPOLICE_UNIT","COMBAT"},{"CLASS_METROPOLICE_RECRUIT","PREP UNIT ASSIGNMENT"},{"CLASS_METROPOLICE_MEDIC","MEDIC"},{"CLASS_METROPOLICE_RECON","RECON"},{"CLASS_METROPOLICE_ENGINEER","ENGR"},{"CLASS_CMT","CMT"}}
for _, pair in ipairs(classPairs) do local const = rawget(_G, pair[1]); if not const and PLUGIN and rawget(PLUGIN, pair[1]) then const = rawget(PLUGIN, pair[1]) end; if const then classTextMapping[const] = pair[2] end end
local function DrawUnitID(c, class, vy, vh) if not class then return end; vy = vy or ScreenScale(20); vh = vh or ScreenScale(32); local code = classTextMapping[class] or "UNK"; local x = ScreenScale(6); local y = vy + vh + ScreenScale(2); local w = ScreenScale(40); local h = ScreenScale(12); surface.SetDrawColor(colors.cyan); surface.DrawOutlinedRect(x, y, w, h); surface.SetFont("CombineInterface"); local tw, th = surface.GetTextSize(code); draw.SimpleText(code, "CombineInterface", x + w/2, y + (h - th) / 2, colors.cyan, TEXT_ALIGN_CENTER); local ch = c:GetCharacter(); if ch then local num = ch:GetData("unitNumber"); if num then draw.SimpleText("#" .. num, "CombineInterfaceSmall", x + w + ScreenScale(2), y + h/2 - ScreenScale(2), colors.cyan, TEXT_ALIGN_LEFT) end end end

local sectorStatsCache = { total = 0, alive = 0, expire = 0, cacheTime = 0.2 }

local function GetSectorStats()
    if CurTime() < sectorStatsCache.expire then
        return sectorStatsCache.total, sectorStatsCache.alive
    end
    local total = 0
    local alive = 0
    for _, ply in ipairs(player.GetAll()) do
        if IsValid(ply) and (ply:IsOTA() or ply:IsCP()) then
            total = total + 1
            if ply:Alive() then alive = alive + 1 end
        end
    end
    sectorStatsCache.total = total
    sectorStatsCache.alive = alive
    sectorStatsCache.expire = CurTime() + sectorStatsCache.cacheTime
    return total, alive
end

local function GetStabilityLevel(percent)
    if percent >= 100 then
        return "СТАБИЛЬНОСТЬ", PLUGIN.sociostatusColors.GREEN
    elseif percent >= 90 then
        return "ПОРЯДОК", PLUGIN.sociostatusColors.GREEN
    elseif percent >= 80 then
        return "НАПРЯЖЁННОСТЬ", PLUGIN.sociostatusColors.YELLOW
    elseif percent >= 70 then
        return "ВОЛНЕНИЯ", PLUGIN.sociostatusColors.YELLOW
    elseif percent >= 60 then
        return "БЕСПОРЯДКИ", PLUGIN.sociostatusColors.ORANGE
    elseif percent >= 50 then
        return "ДЕСТАБИЛИЗАЦИЯ", PLUGIN.sociostatusColors.ORANGE
    elseif percent >= 40 then
        return "БУНТ", PLUGIN.sociostatusColors.RED
    elseif percent >= 30 then
        return "ВОССТАНИЕ", PLUGIN.sociostatusColors.RED
    elseif percent >= 20 then
        return "МЯТЕЖ", PLUGIN.sociostatusColors.RED
    elseif percent >= 10 then
        return "ВТОРЖЕНИЕ", PLUGIN.sociostatusColors.DARKRED
    else
        return "КОЛЛАПС", PLUGIN.sociostatusColors.BLACK
    end
end

local function GetSectorDirective()
    local total, alive = GetSectorStats()
    local percent = (total > 0) and ((alive / total) * 100) or 0

    if percent >= 80 then
        return 0, PLUGIN.sociostatusColors.GREEN
    elseif percent >= 60 then
        return 4, PLUGIN.sociostatusColors.YELLOW
    elseif percent >= 40 then
        return 1, PLUGIN.sociostatusColors.ORANGE
    elseif percent >= 20 then
        return 2, PLUGIN.sociostatusColors.RED
    else
        return 3, PLUGIN.sociostatusColors.BLACK
    end
end

ix.Compass = ix.Compass or {}
-- Used for permanant markers
ix.Compass.Markers = ix.Compass.Markers or {}

local COMPASS_X = 0.5
local COMPASS_Y = 0.05
local COMPASS_WIDTH = 0.5
local COMPASS_HEIGHT = 0.03
local LINE_SPACE = 1.8
local COMPASS_COLOR = Color( 255, 150, 0, 255 )
local TRIANGLE_ICON = Material( "icons/compass/triangle_indicator.png", "smooth mips" )
local function SetAlpha(col, a)
    return Color(col.r, col.g, col.b, a)
end
local COMPASS_HEADING_STRINGS = {
    [ 0 ] = "N",
    [ 45 ] = "NE",
    [ 90 ] = "E",
    [ 135 ] = "SE",
    [ 180 ] = "S",
    [ 225 ] = "SW",
    [ 270 ] = "W",
    [ 315 ] = "NW",
    [ 360 ] = "N"
}

local function Compass_GetMetricValue( units )
    local meters = math.Round( units * 0.01905 )
    local kilometers = math.Round( meters / 1000, 2 )
    return ( kilometers > 1 ) and kilometers .. "km" or meters .. "m"
end

local function Compass_DrawLine( mask1, mask2, line, color )
    render.ClearStencil()
    render.SetStencilEnable( true )
        render.SetStencilFailOperation( STENCILOPERATION_KEEP )
        render.SetStencilZFailOperation( STENCILOPERATION_KEEP )
        render.SetStencilPassOperation( STENCILOPERATION_REPLACE )
        render.SetStencilCompareFunction( STENCILCOMPARISONFUNCTION_ALWAYS )

        render.SetStencilWriteMask( 1 )
        render.SetStencilReferenceValue( 1 )

        surface.SetDrawColor( 0, 0, 0, 1 )
        surface.DrawRect( mask1[ 1 ], mask1[ 2 ], mask1[ 3 ], mask1[ 4 ] )
        surface.DrawRect( mask2[ 1 ], mask2[ 2 ], mask2[ 3 ], mask2[ 4 ] )

        render.SetStencilCompareFunction( STENCILCOMPARISONFUNCTION_EQUAL )
        render.SetStencilTestMask( 1 )

        surface.SetDrawColor( color )
        surface.DrawLine( line[ 1 ], line[ 2 ], line[ 3 ], line[ 4 ] )
    render.SetStencilEnable( false )
end

function ix.Compass:DrawCompass()
    self.Player = LocalPlayer()
    self.PlayerAngles = LerpAngle( 5 * RealFrameTime(), self.PlayerAngles or Angle(0, 0, 0), self.Player:GetAngles() )

    local aAng = self.PlayerAngles

    local nWidth, nHeight = ScrW() * COMPASS_WIDTH, ScrH() * COMPASS_HEIGHT

    local nCompassX, nCompassY = ScrW() * COMPASS_X, ScrH() * COMPASS_Y + 56
    local nSpacing = ( nWidth * LINE_SPACE ) / 360 -- spacing between each tick in the compass
    local nNumOfLines = nWidth / nSpacing -- total number of tick marks that will be visible on the compass (used to iterate)
    local nFadeDist = 0.5 -- fades out X * 100 percent on either side

    local tMarkers = table.Copy( ix.Compass.Markers )
    hook.Run( "ix.Compass.DrawMarkers", tMarkers )

    for i = math.floor( -aAng.y ) % 360, ( math.floor( -aAng.y ) % 360 ) + nNumOfLines do
        local compassBearingW, compassBearingH = 0, 0
        local x = ( nCompassX - ( nWidth / 2 ) ) + ( ( ( i + aAng.y ) % 360 ) * nSpacing )
        local value = math.abs( x - nCompassX )
        local calc = 1 - ( ( value + ( value - nFadeDist ) ) / ( nWidth / 2 ) )
        local calculation = 255 * math.Clamp( calc, 0.001, 1 )
        local i_offset = - ( math.floor( i - ( nNumOfLines / 2 ) ) ) % 360

        if i_offset % 15 == 0 then
            local a = i_offset
            local text = COMPASS_HEADING_STRINGS[ 360 - ( a % 360 ) ] or 360 - ( a % 360 )
            local font = COMPASS_HEADING_STRINGS[ 360 - ( a % 360 ) ] and ix.Fonts.BudgetLabel_24_600 or ix.Fonts.BudgetLabel_20_600

            surface.SetFont( font )
            local w, h = surface.GetTextSize( text )
            compassBearingW, compassBearingH = w, h

            local cColor = SetAlpha(COMPASS_COLOR, calculation)
            surface.SetDrawColor( cColor )
            surface.SetTextColor( cColor )
            local mask1 = { nCompassX - nWidth / 2 - nFadeDist, nCompassY, nWidth / 2 + nFadeDist - compassBearingW, nHeight * 2 }
            local mask2 = { nCompassX + compassBearingW, nCompassY, nWidth / 2 + nFadeDist - compassBearingW, nHeight * 2 }
            local line = { x, nCompassY, x, nCompassY + nHeight * 0.5 }
            Compass_DrawLine( mask1, mask2, line, cColor )
            surface.SetTextPos( x - w / 2, nCompassY + nHeight * 0.55 )
            surface.DrawText( text )
        end

        if i_offset % 5 == 0 and i_offset % 15 != 0 then
            local mask1 = { nCompassX - nWidth / 2 - nFadeDist, nCompassY, nWidth / 2 + nFadeDist - ( compassBearingH / 1.5 ), nHeight * 0.25 }
            local mask2 = { nCompassX + ( compassBearingW / 1.5 ), nCompassY, nWidth / 2 + nFadeDist - ( compassBearingH / 1.5 ), nHeight * 0.25 }
            local col = SetAlpha(COMPASS_COLOR, calculation)

            local line = { x, nCompassY, x, nCompassX + nHeight * 0.25 }
            Compass_DrawLine( mask1, mask2, line, col )
        end
    end

    for i = 1, #tMarkers do
        ix.Compass:DrawMarker( tMarkers[ i ] )
    end
end

local BASE_MARKER_SIZE = 45
local MIN_MARKER_SCALE = 0.5
local MAX_MARKER_SCALE = 1

function ix.Compass:DrawMarker( tMarker )
    local nWidth = ScrW() * COMPASS_WIDTH
    local nCompassX, nCompassY = ScrW() * COMPASS_X, ScrH() * COMPASS_Y + 56
    local nSpacing = ( nWidth * LINE_SPACE ) / 360 -- spacing between each tick in the compass

    local nMinMarkerSize = ScrH() * ( MIN_MARKER_SCALE / BASE_MARKER_SIZE )
    local nMaxMarkerSize = ScrH() * ( MAX_MARKER_SCALE / BASE_MARKER_SIZE )

    local vMarkerPos = tMarker.Pos
    local vPlayerPos = self.Player:GetPos()
    local nDist = vPlayerPos:DistToSqr( vMarkerPos ) * 0.005
    local aAng = self.Player:GetAngles()

    local nCurrentScale = 1 - nDist
    local nMarkerScale = Lerp( nCurrentScale, nMinMarkerSize, nMaxMarkerSize )

    local yAng = aAng.y - ( vMarkerPos - vPlayerPos ):GetNormalized():Angle().y
    local nRealX = ( nCompassX + ( nWidth / 2 * LINE_SPACE ) ) - ( ( ( -yAng - 180 ) % 360 ) * nSpacing )

    local nMarkerSpot = math.Clamp( nRealX, nCompassX - ( nWidth * 0.25 ), nCompassX + ( nWidth * 0.25 ) )

    local nAlpha = 255
    if nRealX < nCompassX - ( nWidth * 0.25 ) or nRealX > nCompassX + ( nWidth * 0.25 ) then
        if tMarker.Clamp then
            -- Do fuck all
        else
            nAlpha = 0
        end
    end

    local cMarkerColor = tMarker.Color or COMPASS_COLOR

    surface.SetMaterial( tMarker.Icon or TRIANGLE_ICON )
    surface.SetDrawColor( cMarkerColor:SetAlpha( nAlpha ) )
    surface.DrawTexturedRect( nMarkerSpot - nMarkerScale / 2, nCompassY - nMarkerScale / 2, nMarkerScale, nMarkerScale )

    local sText = Compass_GetMetricValue( nDist )

    surface.SetFont( ix.Fonts.BudgetLabel_16_600 )
    surface.SetTextColor( cMarkerColor:SetAlpha( nAlpha ) )
    surface.SetTextPos( nMarkerSpot - nMarkerScale / 2, nCompassY - nMarkerScale / 2 - 20 )
    surface.DrawText( sText )
end

local function DrawTacticalInfo(c)
    local total, alive = GetSectorStats()
    local percent = (total > 0) and ((alive / total) * 100) or 0
    local stabilityText, stabilityColor = GetStabilityLevel(percent)
    local percentText = math.floor(percent + 0.5) .. "%"

    local w = ScreenScale(78)
    local baseH = ScreenScale(44)
    local h = baseH + ((c:IsOTA() or c:IsCP()) and ScreenScale(10) or 0)
    local x = ScrW() - w - ScreenScale(1)
    local y = ScreenScale(2)

    surface.SetDrawColor(20, 24, 32, 180)
    surface.DrawRect(x, y, w, h)
    DrawScanlines(x, y, w, h, colors.cyan)
    DrawCornerBrackets(x, y, w, h, colors.blue, ScreenScale(5))

    local hapY = y + ScreenScale(14)
    local nexusY = y + ScreenScale(24)

    draw.SimpleText(percentText, "CombineData", x + ScreenScale(4), hapY, stabilityColor, TEXT_ALIGN_LEFT)
    draw.SimpleText(stabilityText, "CombineInterfaceLarge", x + ScreenScale(4), nexusY, stabilityColor, TEXT_ALIGN_LEFT)
end

local squadInfoCacheInterval = 0.35
--local function DrawSquadInfo(c, ox, y) local squad = ix.squads.active and ix.squads.active[c.curSquad]; if not squad then return end; local role = ix.squads.squadTypes[squad.role]:upper(); local x = ScreenScale(6) + (ox or 0); c._hlwSquadCache = c._hlwSquadCache or {}; local cache = c._hlwSquadCache; if cache.squad ~= squad then cache.squad = squad; cache.expire = 0 end; if not cache.memberLines or CurTime() >= (cache.expire or 0) then surface.SetFont("CombineInterfaceSmall"); local maxW = surface.GetTextSize("SQD: " .. role); local lines = {}; local cnt = 0; for _, m in ipairs(squad.members) do local name = IsValid(m) and m:Nick() or "DISCONNECTED"; if string.len(name) > 18 then name = string.sub(name, 1, 15) .. "..." end; local area = nil; if IsValid(m) and m.ixArea and ix.area and ix.area.stored and ix.area.stored[m.ixArea] then area = ix.area.stored[m.ixArea].name or m.ixArea end; local text = "• " .. name; if area then text = text .. " [" .. area .. "]" end; local tw = surface.GetTextSize(text); if tw > maxW then maxW = tw end; lines[#lines + 1] = {text = text, member = m}; cnt = cnt + 1 end; cache.memberLines = lines; cache.memberCount = cnt; cache.maxTextW = maxW; cache.expire = CurTime() + squadInfoCacheInterval end; local lines = cache.memberLines or {}; local cnt = cache.memberCount or 0; surface.SetFont("CombineInterfaceSmall"); local maxW = math.max(cache.maxTextW or 0, surface.GetTextSize("SQD: " .. role)); local w = maxW + ScreenScale(12); local h = ScreenScale(13) + (ScreenScale(8) * cnt); surface.SetDrawColor(20, 24, 32, 180); surface.DrawRect(x, y, w, h); DrawScanlines(x, y, w, h, colors.cyan); DrawCornerBrackets(x, y, w, h, colors.cyan, ScreenScale(4)); draw.SimpleText("SQD: " .. role, "CombineInterfaceSmall", x + ScreenScale(4), y + ScreenScale(4), colors.cyan, TEXT_ALIGN_LEFT); local my = y + ScreenScale(10); for _, line in ipairs(lines) do local m = line.member; local col = colors.white; if IsValid(m) then if not m:Alive() then col = colors.red elseif m:Health() < 50 then col = colors.yellow end else col = colors.red end; draw.SimpleText(line.text, "CombineInterfaceSmall", x + ScreenScale(4), my, col, TEXT_ALIGN_LEFT); my = my + ScreenScale(8) end end

local function DrawDirectiveDisplay(ox, oy)
    local directiveNum, directiveColor = GetSectorDirective()
    local x = ScreenScale(6) + (ox or 0)
    local y = ScreenScale(6) + (oy or 0)

    surface.SetFont("CombineInterface")
    local text = "◤ ДИРЕКТИВА " .. directiveNum .. " ◥"
    local tw, th = surface.GetTextSize(text)
    if not tw or not th then tw, th = 128, 32 end

    local w = tw + ScreenScale(12)
    local h = th + ScreenScale(4)

    DrawCornerBrackets(x, y, w, h, directiveColor, ScreenScale(6))
    draw.SimpleText(text, "CombineInterface", x + ScreenScale(6), y + ScreenScale(2), directiveColor, TEXT_ALIGN_LEFT)

    if directiveNum ~= 0 then
        DrawScanlines(x + ui.borderSize, y + ui.borderSize, w - ui.borderSize*2, h - ui.borderSize*2, colors.orange)
    end
end

local function DrawHunterInterface(c) local cx, cy = ScrW() / 2, ScrH() / 2; local size = ScreenScale(20); surface.SetDrawColor(colors.orange.r, colors.orange.g, colors.orange.b, GetFlickerAlpha(200)); DrawHorizontalLine(cx - size, cy, size * 2, colors.orange, 1); DrawVerticalLine(cx, cy - size, size * 2, colors.orange, 1); local ms = ScreenScale(6); local md = ScreenScale(15); surface.DrawRect(cx - md - ms, cy - md - 1, ms, 1); surface.DrawRect(cx - md - 1, cy - md - ms, 1, ms); surface.DrawRect(cx + md, cy - md - 1, ms, 1); surface.DrawRect(cx + md, cy - md - ms, 1, ms); surface.DrawRect(cx - md - ms, cy + md, ms, 1); surface.DrawRect(cx - md - 1, cy + md, 1, ms); surface.DrawRect(cx + md, cy + md, ms, 1); surface.DrawRect(cx + md, cy + md, 1, ms); local flechettes = c:GetNetVar("HunterFlechetteCount", 35); local flechC = flechettes > 10 and colors.cyan or (flechettes > 0 and colors.yellow or colors.red); draw.SimpleText("FLCH: " .. flechettes, "CombineInterfaceSmall", cx, cy + ScreenScale(35), flechC, TEXT_ALIGN_CENTER); local charge = c:GetNetVar("HunterCharge", true); if charge then local cx2 = ScrW() - ScreenScale(80) - ui.margin; local cy2 = ScrH() / 2 - ScreenScale(15); DrawCornerBrackets(cx2, cy2, ScreenScale(70), ScreenScale(30), colors.red, ScreenScale(4)); draw.SimpleText("CHARGE READY", "CombineInterfaceSmall", cx2 + ScreenScale(35), cy2 + ScreenScale(15), colors.red, TEXT_ALIGN_CENTER); local px = cx2 - ScreenScale(2); local py = cy2 - ScreenScale(2); surface.SetDrawColor(colors.red.r, colors.red.g, colors.red.b, GetPulseAlpha(60, 4)); surface.DrawOutlinedRect(px, py, ScreenScale(74), ScreenScale(34)) end end

local DRAW_HUD_CVAR = GetConVar("cl_drawhud")
local lastHealth = 0
local lastArmor = 0

local COLOR_BLACK_WHITE = {
	["$pp_colour_addr"] = 0,
	["$pp_colour_addg"] = 0,
	["$pp_colour_addb"] = 0,
	["$pp_colour_brightness"] = 0,
	["$pp_colour_contrast"] = 1.5,
	["$pp_colour_colour"] = 0,
	["$pp_colour_mulr"] = 0,
	["$pp_colour_mulg"] = 0,
	["$pp_colour_mulb"] = 0
}

local combineOverlay = ix.util.GetMaterial("effects/combine_binocoverlay")
local scannerFirstPerson = false

/*
function PLUGIN:HUDPaint()
	local colorModify = {}
	colorModify["$pp_colour_colour"] = 0.77

	if (system.IsWindows()) then
		colorModify["$pp_colour_brightness"] = -0.02
		colorModify["$pp_colour_contrast"] = 1.2
	else
		colorModify["$pp_colour_brightness"] = 0
		colorModify["$pp_colour_contrast"] = 1
	end

	if (scannerFirstPerson) then
		COLOR_BLACK_WHITE["$pp_colour_brightness"] = 0.05 + math.sin(RealTime() * 10) * 0.01
		colorModify = COLOR_BLACK_WHITE
	end

	DrawColorModify(colorModify)

	combineOverlay:SetFloat("$alpha", 0.5)
	combineOverlay:SetInt("$ignorez", 1)

	surface.SetMaterial(combineOverlay)
	surface.DrawTexturedRect(0, 0, ScrW(), ScrH() )
end
*/

function PLUGIN:HUDPaint()
    if IsValid(ix.gui.characterMenu) and ix.gui.characterMenu:IsVisible() then return end
    if IsValid(ix.gui.menu) and ix.gui.menu:IsVisible() then return end
    if not GetConVar("cl_drawhud"):GetBool() then return end

    local client = LocalPlayer()
    if not IsValid(client) then return end
    local character = client:GetCharacter()
    if not character then return end

    if not (client:IsOTA() or client:IsCP()) then return end

    UpdateActivePalette(character)
    hudVars.pulsePhase = CurTime() * 2

    local ox, oy = GetArmorCriticalShake()
    cam.Start2D()
    surface.SetAlphaMultiplier(1)

    local stackX = ScreenScale(6) + ox
    local stackY = ScreenScale(6) + oy
    local status = PLUGIN.socioStatus
    surface.SetFont("CombineInterface")
    local dirTextW, dirTextH = surface.GetTextSize("◤ " .. status .. " ◥")
    if not dirTextW or not dirTextH then dirTextW, dirTextH = 128, 32 end
    local dirH = dirTextH + ScreenScale(4)
    DrawDirectiveDisplay(ox, oy)
    stackY = stackY + dirH + ScreenScale(1)

    local squadH = 0
    //if client.curSquad then
    //    local squad = ix.squads.active and ix.squads.active[client.curSquad]
    //    if squad then
    //        local cnt = 0
    //        for _, _ in ipairs(squad.members) do cnt = cnt + 1 end
    //        squadH = ScreenScale(13) + (ScreenScale(8) * cnt)
    //        DrawSquadInfo(client, ox, stackY)
    //    end
    //end
    stackY = stackY + squadH + ScreenScale(2)

    local classH = ScreenScale(9)
    DrawUnitID(client, character:GetClass(), stackY, classH)
    stackY = stackY + classH + ScreenScale(2)

    ix.Compass:DrawCompass()

    local vx = ScreenScale(6) + ox
    local vy = ScrH() - ScreenScale(32) - ScreenScale(6) + oy
    DrawVitalsScanner(client, character:GetClass(), lastHealth, lastArmor, ox, oy, vx, vy)

    DrawTacticalInfo(client)
    DrawAmmoCounter(client)

    cam.End2D()
    DrawArmorCriticalIntenseOverlay()

    if CLASS_HUNTER and character:GetClass() == CLASS_HUNTER then
        DrawHunterInterface(client)
    end

    lastHealth = client:Health()
    lastArmor = client:Armor()
end
