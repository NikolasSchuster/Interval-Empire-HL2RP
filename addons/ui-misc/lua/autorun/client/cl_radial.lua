sie_radial = {}

local gradientDown = surface.GetTextureID("vgui/gradient-d")
local gradientUp = surface.GetTextureID("vgui/gradient-u")

BIND_CMD = 0 -- when selected, pressing the bind key will activate this one.
BIND_BIND = 1 -- when selected, pressing the bind key will use it with + and -
BIND_TOGGLE = 2 -- when selected, pressing the bind key will toggle + and -
BIND_INSTANT = 3 -- when selected, this command will trigger instantly. It will then act like CMD.
BIND_FALLINGCMD = 4 -- command triggers on falling edge
BIND_BURST = 5 -- command triggers for X seconds
BIND_DUALEDGE = 6 -- command triggers on rising and falling edge

sie_radial.menuBinds = sie_radial.menuBinds or {}

function sie_radial:CreateRadialMenu(initial)
    if initial then
        self.oldBinds = {}
        self.level = 1
        self.oldBinds[1] = self.menuBinds
    end

    self.isOpen = true
    return self.menuBinds
end

function sie_radial:ClearOptions()
    self.oldBinds = self.oldBinds or {}
    self.level = self.level or 1
    
    if self.level > 1 then
        self.oldBinds[self.level] = self.menuBinds
    end
    
    self.menuBinds = {}
end

function sie_radial:AddOption(options)
    table.insert(self.menuBinds, options)
end

function sie_radial:GetOption(option)
    for k, v in pairs(self.menuBinds) do
        if v.name and v.name == option then return v.name end
    end
end

local mat_ring = Material("sgm/playercircle")

sie_radial.selectedOption = 0

sie_radial.menuOpen = false
sie_radial.menuFade = 0

sie_radial.mouseAng = 0
sie_radial.mouseRad = 0

local function RadiusSpoke(x, y, angle, rad)
    x = x + (math.cos(angle) * rad)
    y = y + (math.sin(angle) * rad) - 30

    return x, y
end

local segmenttime = 0.25
local fadetime = 0.1

local background = draw.DrawCircle(120, ScrH() - 120, 75, nil, true)
local innerBackground = draw.DrawCircle(120, ScrH() - 120, 75, nil, true)

local scrw, scrh = ScrW(), ScrH()

-- Cache middle of Spining Rings
local midSpinRing = draw.DrawCircle(ScrW()/2, ScrH()/2, ScrH()*0.07, nil, true) -- why 0.7? because that's the radius of the circle minus the thickness of the ring

-- static ring polys around the spnning one cause cool
local topArc = draw.DrawArc(ScrW()*0.5, ScrH()*0.45, ScrH()*0.08, -45, 45, true)
local topCenter = draw.DrawCircle(ScrW()*0.5, ScrH()*0.45, ScrH()*0.075, nil, true)

local leftArc = draw.DrawArc(ScrW()*0.5 - (ScrH() * 0.05), ScrH()*0.5, ScrH()*0.08, -135, -45, true)
local leftCenter = draw.DrawCircle(ScrW()*0.5 - (ScrH() * 0.05), ScrH()*0.5, ScrH()*0.075, nil, true)

local bottomArc = draw.DrawArc(ScrW()*0.5, ScrH()*0.55, ScrH()*0.08, 135, 225, true)
local bottomCenter = draw.DrawCircle(ScrW()*0.5, ScrH()*0.55, ScrH()*0.075, nil, true)

local rightArc = draw.DrawArc(ScrW()*0.5 + (ScrH() * 0.05), ScrH()*0.5, ScrH()*0.08, 45, 135, true)
local rightCenter = draw.DrawCircle(ScrW()*0.5 + (ScrH() * 0.05), ScrH()*0.5, ScrH()*0.075, nil, true)


hook.Add("HUDPaint", "HUD.ixRadialMenu", function()
    local activemenu = sie_radial.menuBinds
    if !activemenu then return end

    if sie_radial.isOpen then
        sie_radial.menuFade = math.Approach(sie_radial.menuFade, 1, FrameTime() / fadetime)
    else
        sie_radial.menuFade = math.Approach(sie_radial.menuFade, 0, FrameTime() / fadetime)
    end

    local a = sie_radial.menuFade * 255

    if a <= 0 then return end

    ix.util.DrawBlurAt(0, 0, scrw, scrh)

    local ss = ScreenScale(1)

    local col_fg = Color(255, 255, 255, a)
    local col_fg_h = Color(25, 25, 25, a)

    local segments = table.Count(activemenu)

    local x = ScrW() / 2
    local y = ScrH() / 2

    -- surface.SetDrawColor(3, 3, 3, a * 0.45)
    -- surface.DrawRect(0, 0, ScrW(), ScrH())

    -- draw.DrawCircle(x, y, 50, 200)

    draw.NoTexture() -- materials conflict with my polys :(

    -- health
    local ang = 360

    surface.SetDrawColor(0, 0, 0, 157)
    draw.DrawArc(x, y, scrw * 0.18, 0, ang)
    surface.SetDrawColor(37, 37, 37)
    draw.DrawArc(x, y, 65, 0, ang)
    surface.SetDrawColor(68, 68, 68)
    draw.DrawArc(x, y, 45, 0, ang)

    -- ammo bar

    -- local startAng = (CurTime() * 18 ) % 360
    local startAng = sie_radial.mouseAng - 135 % 360
    surface.SetDrawColor(255, 255, 255)
    draw.DrawRing(scrw*0.5, scrh*0.5, scrh*0.08, scrh*0.05, startAng + 180, startAng + 270, midSpinRing)

    -- draw.DrawRing(topCenter, topArc)
    -- draw.DrawRing(leftCenter, leftArc)
    -- draw.DrawRing(bottomCenter, bottomArc)
    -- draw.DrawRing(rightCenter, rightArc)

    draw.SimpleText("ЛКМ - Выбрать опцию", "interval_ui.Medium", 35, 25, Color( 255, 255, 255, a * 0.1 ), TEXT_ALIGN_LEFT)
    if sie_radial.level > 1 then
        draw.SimpleText("ПКМ - Вернуться назад", "interval_ui.Medium", 35, 55, Color( 255, 255, 255, a * 0.1 ), TEXT_ALIGN_LEFT)
    else
        draw.SimpleText("ПКМ - Закрыть меню", "interval_ui.Medium", 35, 55, Color( 255, 255, 255, a * 0.1 ), TEXT_ALIGN_LEFT)
    end

    local rad = ss * 75
    if segments > 0 then
        -- draw each segment
        local arc = 360 / segments

        for i = 1, segments do
            local angle = (i * arc) - 90

            local d = (sie_radial.mouseAng - angle + 180 + 360) % 360 - 180
            d = math.abs(d)

            local selected = d <= arc / 2

            if sie_radial.mouseRad == 0 then
                selected = false
            end

            if !activemenu[i] then continue end

            activemenu[i].segment = activemenu[i].segment or 0

            local size = rad * (1 + (activemenu[i].segment * 0))
            local inf_x, inf_y = RadiusSpoke(x, y, math.rad(angle), size)

            if selected then
                sie_radial.selectedOption = i
                activemenu[i].segment = math.Approach(activemenu[i].segment, 1, FrameTime() / segmenttime)
            else
                activemenu[i].segment = math.Approach(activemenu[i].segment, 0, FrameTime() / segmenttime)
            end

            ----------
            -- TEXT --
            ----------

            local pick_x, pick_y = RadiusSpoke(x, y, math.rad(sie_radial.mouseAng), sie_radial.mouseRad)
            local pick_s = ss * 3
            -- surface.DrawLine(x, y, pick_x, pick_y)

            -- surface.SetMaterial(mat_ring)
            -- surface.SetDrawColor(255, 255, 255, a)
            -- surface.DrawTexturedRect(pick_x - (pick_s / 2), pick_y - (pick_s / 2), pick_s, pick_s)
            -- draw.RoundedBox(128, pick_x - (pick_s / 2), pick_y - (pick_s / 2), pick_s, pick_s, ColorAlpha(Color(255, 255, 255), 25))

            local inf_w, inf_h = 74, 74
            local tb_w = inf_w + (ss * 14)

            draw.SimpleText(activemenu[i].name, "interval_ui.Medium", inf_x, inf_y - 40, Color( 255, 255, 255, sie_radial.selectedOption ~= i and a * 0.1 or a * 1 ), TEXT_ALIGN_CENTER)

            local icon = Material("error")

            icon = ix.util.GetMaterial(activemenu[i].icon)

            if icon then


                if icon:IsError() then
                    icon = ix.util.GetMaterial("icon16/" .. activemenu[i].icon .. ".png")
                    print(icon)
                end

                surface.SetDrawColor( 255, 255, 255, a * (selected and 0.8 or 0.3) )
                surface.SetMaterial(icon)
                surface.DrawTexturedRect(inf_x - (inf_w / 2), inf_y, inf_w, inf_h)
            end
        end
    end
end)

hook.Add("PlayerButtonDown", "sie_radial.PlayerButtonDown", function(client, button)
    if not IsFirstTimePredicted() then return end
    if not sie_radial.isOpen then return end
    local activemenu = sie_radial.menuBinds
    local selection = activemenu[sie_radial.selectedOption]
    if not selection then return end

    if (button == MOUSE_LEFT) then
        if selection.callback then
            selection.callback()

            if not selection.newmenu then
                sie_radial.oldBinds = {}
                sie_radial.level = 1
                sie_radial.isOpen = false
            else
                sie_radial.level = (sie_radial.level or 0) + 1
            end
        end
    elseif (button == MOUSE_RIGHT) then
        if sie_radial.level - 1 <= 0 then
            sie_radial.isOpen = false
            sie_radial.level = 1
            sie_radial.oldBinds = {}
            return 
        end

        if sie_radial.oldBinds[sie_radial.level - 1] then
            sie_radial.menuBinds = table.Copy(sie_radial.oldBinds[sie_radial.level - 1])
            sie_radial.level = math.max(0, (sie_radial.level or 1) - 1)
        end
    elseif (button ~= KEY_E and button ~= MOUSE_RIGHT) then
        sie_radial.oldBinds = {}
        sie_radial.level = 1
        sie_radial.isOpen = false
    end
end)

hook.Add("PlayerBindPress", "sie_radial.BindPress", function(client, bind, bPressed)
    if sie_radial.isOpen and bPressed then return true end
end)

hook.Add("ShouldPopulateEntityInfo", "sie_radial.ShouldPopulateEntityInfo", function(entity)
    if sie_radial.isOpen then return false end
end)

hook.Add("InputMouseApply", "sie_radial.menuBinds_Mouse", function(cmd, x, y, ang)
    if !sie_radial.isOpen then return end

    if math.abs(x) + math.abs(y) <= 0 then return end

    cmd:SetMouseX( 0 )
    cmd:SetMouseY( 0 )

    local mousex = math.cos(math.rad(sie_radial.mouseAng)) * sie_radial.mouseRad
    local mousey = math.sin(math.rad(sie_radial.mouseAng)) * sie_radial.mouseRad

    mousex = mousex + x
    mousey = mousey + y

    local newang = math.deg(math.atan2(mousey, mousex))
    local newrad = math.sqrt(math.pow(mousex, 2) + math.pow(mousey, 2))

    newrad = math.min(newrad, ScreenScale(100))

    sie_radial.mouseRad = newrad
    sie_radial.mouseAng = newang

    return true
end)