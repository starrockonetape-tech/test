--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_satellite/cl_satellite.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:71: in main chunk
]]

local satelliteFrame = nil
local SATELLITE_COST = 100000
local SATELLITE_COOLDOWN = 600 -- 10 minutes
local INVISIBLE_COST = 500000
local CAMERA_DISABLE_COST = 300000
local CAMERA_DISABLE_MAX = 3

-- Tracking state
LYGComplexe.SatelliteTracking = LYGComplexe.SatelliteTracking or {}
-- { sid = string, name = string, startTime = number, duration = number }

-- Invisibility state
LYGComplexe.SatelliteInvisibleUntil = LYGComplexe.SatelliteInvisibleUntil or 0

-- Camera hack state
LYGComplexe.CameraHackCameras = LYGComplexe.CameraHackCameras or {}
LYGComplexe.CameraHackWatching = nil -- { ent, name, disabled }
LYGComplexe.CameraHackDisabledCount = 0
local cameraHackFrame = nil

-- Camera hack view controls
local hackCamAngleOffset = Angle(0, 0, 0)
local hackCamFOV = 90
local HACK_FOV_MIN = 20
local HACK_FOV_MAX = 120
local HACK_ANGLE_SPEED = 1
local HACK_ZOOM_SPEED = 2
local HACK_PITCH_LIMIT = 45
local HACK_YAW_LIMIT = 60

-- Map config (same as gendarmerie)
local hackMapMat = Material("materials/lyg_complexe/rp_rockford_v2b.png")
local hackMapMin = Vector(-15205, -15215, 0)
local hackMapMax = Vector(14600, 15215, 0)
local hackMapSize = hackMapMax - hackMapMin
local HACK_MAP_ASPECT = math.max(0.0001, (hackMapMax.x - hackMapMin.x) / math.max(1, (hackMapMax.y - hackMapMin.y)))

-- ═══════════════════════════════════════════════════════════
-- Net: receive tracking confirmation from server
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:SatelliteTrack", function()
    local sid = net.ReadString()
    local name = net.ReadString()
    local duration = net.ReadFloat()

    LYGComplexe.SatelliteTracking = {
        sid = sid,
        name = name,
        startTime = CurTime(),
        duration = duration,
    }
end)

net.Receive("LYGComplexe:SatelliteCooldown", function()
    local remaining = net.ReadFloat()
    if IsValid(satelliteFrame) then
        LYGSendNotification(LocalPlayer(), "Satellite en cooldown : " .. math.ceil(remaining) .. "s restantes.")
    end
end)

net.Receive("LYGComplexe:SatelliteInvisible", function()
    local duration = net.ReadFloat()
    LYGComplexe.SatelliteInvisibleUntil = CurTime() + duration
end)

net.Receive("LYGComplexe:CameraHack", function()
    local count = net.ReadUInt(8)

    local cams = {}
    for i = 1, count do
        cams[i] = {
            ent = net.ReadEntity(),
            pos = net.ReadVector(),
            ang = net.ReadAngle(),
            name = net.ReadString(),
            disabled = net.ReadBool(),
        }
    end
    LYGComplexe.CameraHackCameras = cams
    LYGComplexe.CameraHackDisabledCount = net.ReadUInt(4)

    -- Close satellite menu and open camera map
    if IsValid(satelliteFrame) then satelliteFrame:Close() end
    LYGComplexe:OpenCameraHackMap()
end)

net.Receive("LYGComplexe:CameraHackWatch", function()
    local watching = net.ReadBool()
    if watching then
        local ent = net.ReadEntity()
        local pos = net.ReadVector()
        local ang = net.ReadAngle()
        local name = net.ReadString()
        local disabled = net.ReadBool()
        LYGComplexe.CameraHackWatching = { ent = ent, pos = pos, ang = ang, name = name, disabled = disabled }
        hackCamAngleOffset = Angle(0, 0, 0)
        hackCamFOV = 90
    end
end)

net.Receive("LYGComplexe:CameraHackDisconnect", function()
    LYGComplexe.CameraHackWatching = nil
end)

-- ═══════════════════════════════════════════════════════════
-- Satellite search menu
-- ═══════════════════════════════════════════════════════════
function LYGComplexe:OpenSatelliteMenu()
    if not LYGComplexe.inComplexe then return end
    if not LYGComplexe.pData then return end
    if not LYGComplexe:HasUpgradeCl(16) then return end
    if IsValid(satelliteFrame) then satelliteFrame:Remove() end

    local frame = vgui.Create("LYG:Panel")
    satelliteFrame = frame
    frame:SetHeader("Satellite de Surveillance")
    frame:SetFrameSize(500, 620)

    local content = vgui.Create("DPanel", frame)
    content:Dock(FILL)
    content:DockMargin(ss(15), ss(10), ss(15), ss(15))
    content.Paint = function() end

    -- Info header
    local infoPanel = vgui.Create("DPanel", content)
    infoPanel:Dock(TOP)
    infoPanel:DockMargin(0, 0, 0, ss(10))
    infoPanel:SetTall(ss(60))
    infoPanel.Paint = function(self, w, h)
        draw.RoundedBox(8, 0, 0, w, h, Color(30, 30, 35))

        local iconS = ss(28)
        surface.SetDrawColor(51, 113, 228, 200)
        LYGLIB.DrawMaterial("search-outline.png", ss(15), h / 2 - iconS / 2, iconS, iconS)

        draw.SimpleText("Localiser un joueur", EPLIB.Fonts.Get(7.5, "Gotham Bold", true), ss(55), h / 2 - ss(18), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Coût : " .. DarkRP.formatMoney(SATELLITE_COST) .. " · Cooldown : 10 min", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(55), h / 2 + ss(6), Color(130, 130, 135), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    -- Invisibility button
    local invisBtn = vgui.Create("DButton", content)
    invisBtn:Dock(TOP)
    invisBtn:DockMargin(0, 0, 0, ss(10))
    invisBtn:SetTall(ss(50))
    invisBtn:SetText("")
    invisBtn.Paint = function(self, w, h)
        local isActive = LYGComplexe.SatelliteInvisibleUntil > CurTime()
        local bg = self:IsHovered() and Color(38, 38, 44) or Color(30, 30, 35)
        draw.RoundedBox(8, 0, 0, w, h, bg)

        local iconS = ss(24)
        local iconCol = isActive and Color(46, 204, 113) or Color(51, 113, 228, 200)
        surface.SetDrawColor(iconCol)
        LYGLIB.DrawMaterial("eye-off-outline.png", ss(15), h / 2 - iconS / 2, iconS, iconS)

        if isActive then
            local remaining = LYGComplexe.SatelliteInvisibleUntil - CurTime()
            local mins = math.floor(remaining / 60)
            local secs = math.floor(remaining % 60)
            draw.SimpleText("Invisible au satellite", EPLIB.Fonts.Get(6.5, "Gotham Bold", true), ss(50), h / 2 - ss(14), Color(46, 204, 113), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            draw.SimpleText(string.format("Actif encore %02d:%02d", mins, secs), EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(50), h / 2 + ss(4), Color(130, 130, 135), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        else
            draw.SimpleText("Devenir invisible", EPLIB.Fonts.Get(6.5, "Gotham Bold", true), ss(50), h / 2 - ss(14), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            draw.SimpleText("Protection 1h · " .. DarkRP.formatMoney(INVISIBLE_COST), EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(50), h / 2 + ss(4), Color(130, 130, 135), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            draw.SimpleText(DarkRP.formatMoney(INVISIBLE_COST), EPLIB.Fonts.Get(6, "Gotham Bold", true), w - ss(15), h / 2, Color(51, 113, 228), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        end
    end
    invisBtn.DoClick = function()
        if LYGComplexe.SatelliteInvisibleUntil > CurTime() then return end
        net.Start("LYGComplexe:Complexe")
        net.WriteUInt(9, 6)
        net.SendToServer()
    end

    -- Camera hack button (requires upgrade 256)
    if LYGComplexe:HasUpgradeCl(256) then
        local hackBtn = vgui.Create("DButton", content)
        hackBtn:Dock(TOP)
        hackBtn:DockMargin(0, 0, 0, ss(10))
        hackBtn:SetTall(ss(50))
        hackBtn:SetText("")
        hackBtn.Paint = function(self, w, h)
            local bg = self:IsHovered() and Color(38, 38, 44) or Color(30, 30, 35)
            draw.RoundedBox(8, 0, 0, w, h, bg)

            local iconS = ss(24)
            surface.SetDrawColor(220, 50, 50)
            LYGLIB.DrawMaterial("videocam-off-outline.png", ss(15), h / 2 - iconS / 2, iconS, iconS)

            draw.SimpleText("Hack caméras", EPLIB.Fonts.Get(6.5, "Gotham Bold", true), ss(50), h / 2 - ss(14), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            draw.SimpleText("Espionner gratuitement · Désactiver " .. DarkRP.formatMoney(CAMERA_DISABLE_COST) .. "/cam", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(50), h / 2 + ss(4), Color(130, 130, 135), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        end
        hackBtn.DoClick = function()
            net.Start("LYGComplexe:Complexe")
            net.WriteUInt(10, 6)
            net.SendToServer()
        end
    end

    -- Search bar
    local searchEntry = vgui.Create("LYG:TextEntry", content)
    searchEntry:Dock(TOP)
    searchEntry:DockMargin(0, 0, 0, ss(10))
    searchEntry:SetTall(ss(40))
    searchEntry:SetPlaceholder("Rechercher un joueur...")

    -- Player list
    local scroll = vgui.Create("DScrollPanel", content)
    scroll:Dock(FILL)

    local sbar = scroll:GetVBar()
    sbar:SetWide(ss(3))
    sbar.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(50, 50, 55, 100)) end
    sbar.btnGrip.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(51, 113, 228, 180)) end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end

    local playerCards = {}

    local function BuildPlayerList(filter)
        for _, card in ipairs(playerCards) do
            if IsValid(card) then card:Remove() end
        end
        playerCards = {}

        local lp = LocalPlayer()
        for _, ply in ipairs(player.GetAll()) do
            if ply == lp then continue end

            local name = ply:Nick()
            local job = ply:getDarkRPVar("job") or ""

            if filter and filter ~= "" then
                local lowerFilter = string.lower(filter)
                if not string.find(string.lower(name), lowerFilter, 1, true) and
                   not string.find(string.lower(job), lowerFilter, 1, true) then
                    continue
                end
            end

            local card = vgui.Create("DButton", scroll)
            card:Dock(TOP)
            card:DockMargin(0, 0, 0, ss(4))
            card:SetTall(ss(55))
            card:SetText("")

            local targetPly = ply
            card.Paint = function(self, w, h)
                local bg = self:IsHovered() and Color(38, 38, 44) or Color(30, 30, 35)
                draw.RoundedBox(6, 0, 0, w, h, bg)

                -- Left accent
                draw.RoundedBoxEx(6, 0, 0, ss(3), h, Color(51, 113, 228), true, false, true, false)

                -- Avatar placeholder
                draw.RoundedBox(4, ss(14), ss(8), ss(38), ss(38), Color(45, 45, 52))

                -- Name + job
                local tx = ss(62)
                local n = IsValid(targetPly) and targetPly:Nick() or name
                local j = IsValid(targetPly) and (targetPly:getDarkRPVar("job") or "") or job
                draw.SimpleText(n, EPLIB.Fonts.Get(7, "Gotham Bold", true), tx, ss(10), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                draw.SimpleText(j, EPLIB.Fonts.Get(5, "Gotham Bold", true), tx, ss(30), Color(130, 130, 135), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

                -- Price on right
                draw.SimpleText(DarkRP.formatMoney(SATELLITE_COST), EPLIB.Fonts.Get(6, "Gotham Bold", true), w - ss(15), h / 2, Color(51, 113, 228), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            end

            -- Avatar
            local avatar = vgui.Create("AvatarImage", card)
            avatar:SetPos(ss(14), ss(8))
            avatar:SetSize(ss(38), ss(38))
            avatar:SetPlayer(ply, 64)
            avatar:SetMouseInputEnabled(false)

            local targetSid = ply:SteamID64()
            card.DoClick = function()
                if not IsValid(targetPly) then return end

                net.Start("LYGComplexe:Complexe")
                net.WriteUInt(8, 6)
                net.WriteString(targetSid)
                net.SendToServer()

                if IsValid(satelliteFrame) then satelliteFrame:Close() end
            end

            playerCards[#playerCards + 1] = card
        end
    end

    BuildPlayerList("")

    searchEntry.OnValueChange = function(self, val)
        BuildPlayerList(val)
    end
end

-- ═══════════════════════════════════════════════════════════
-- HUD: tracked player marker on screen (world-space indicator)
-- ═══════════════════════════════════════════════════════════
local pulseRT = 0

hook.Add("HUDPaint", "LYGComplexe:SatelliteHUD", function()
    local track = LYGComplexe.SatelliteTracking
    if not track or not track.sid then return end

    -- Expiry check
    local elapsed = CurTime() - track.startTime
    if elapsed > track.duration then
        LYGComplexe.SatelliteTracking = {}
        return
    end

    local remaining = track.duration - elapsed
    pulseRT = pulseRT + FrameTime()

    -- Find tracked player
    local target = nil
    for _, ply in ipairs(player.GetAll()) do
        if ply:SteamID64() == track.sid then
            target = ply
            break
        end
    end

    if not IsValid(target) then return end

    local lp = LocalPlayer()
    local targetPos = target:GetPos() + Vector(0, 0, 80)
    local screenPos = targetPos:ToScreen()
    local dist = lp:GetPos():Distance(target:GetPos())

    local scrW, scrH = ScrW(), ScrH()
    local pulse = math.sin(pulseRT * 3) * 0.3 + 0.7
    local accentCol = Color(51, 113, 228)

    if screenPos.visible then
        -- ─── On-screen marker ───
        local sx, sy = screenPos.x, screenPos.y

        -- Outer pulsating ring
        local ringRadius = ss(22) * pulse + ss(8)
        local ringSegments = 48
        surface.SetDrawColor(accentCol.r, accentCol.g, accentCol.b, math.floor(120 * pulse))
        for i = 0, ringSegments - 1 do
            local a1 = (i / ringSegments) * math.pi * 2
            local a2 = ((i + 1) / ringSegments) * math.pi * 2
            surface.DrawLine(
                sx + math.cos(a1) * ringRadius, sy + math.sin(a1) * ringRadius,
                sx + math.cos(a2) * ringRadius, sy + math.sin(a2) * ringRadius
            )
        end

        -- Inner solid circle
        draw.NoTexture()
        local innerR = ss(6)
        local poly = {}
        for i = 0, 24 do
            local a = (i / 24) * math.pi * 2
            poly[#poly + 1] = {x = sx + math.cos(a) * innerR, y = sy + math.sin(a) * innerR}
        end
        surface.SetDrawColor(accentCol.r, accentCol.g, accentCol.b, 255)
        draw.NoTexture()
        surface.DrawPoly(poly)

        -- Rotating scanner lines
        local scanAngle = pulseRT * 2
        for i = 0, 3 do
            local a = scanAngle + (i * math.pi / 2)
            local lineLen = ss(18) * pulse
            local ox, oy = math.cos(a) * lineLen, math.sin(a) * lineLen
            surface.SetDrawColor(accentCol.r, accentCol.g, accentCol.b, math.floor(80 * pulse))
            surface.DrawLine(sx, sy, sx + ox, sy + oy)
        end

        -- Name tag
        local tagY = sy - ss(38)
        draw.SimpleText(track.name, EPLIB.Fonts.Get(6.5, "Gotham Bold", true), sx, tagY, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)

        -- Distance
        local distText = math.floor(dist) .. "m"
        draw.SimpleText(distText, EPLIB.Fonts.Get(5, "Gotham Bold", true), sx, tagY + ss(4), Color(accentCol.r, accentCol.g, accentCol.b, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

        -- Timer bar
        local barW, barH = ss(60), ss(3)
        local barX, barY = sx - barW / 2, tagY + ss(18)
        draw.RoundedBox(2, barX, barY, barW, barH, Color(40, 40, 45, 180))
        local fracLeft = remaining / track.duration
        draw.RoundedBox(2, barX, barY, barW * fracLeft, barH, accentCol)
    else
        -- ─── Off-screen edge indicator ───
        local cx, cy = scrW / 2, scrH / 2
        local dx, dy = screenPos.x - cx, screenPos.y - cy
        local angle = math.atan2(dy, dx)

        local margin = ss(40)
        local edgeX = math.Clamp(cx + math.cos(angle) * (scrW / 2 - margin), margin, scrW - margin)
        local edgeY = math.Clamp(cy + math.sin(angle) * (scrH / 2 - margin), margin, scrH - margin)

        -- Arrow triangle
        local arrowSize = ss(10)
        local a1 = angle
        local a2 = angle + 2.5
        local a3 = angle - 2.5
        surface.SetDrawColor(accentCol.r, accentCol.g, accentCol.b, math.floor(200 * pulse))
        draw.NoTexture()
        surface.DrawPoly({
            {x = edgeX + math.cos(a1) * arrowSize, y = edgeY + math.sin(a1) * arrowSize},
            {x = edgeX + math.cos(a2) * arrowSize * 0.5, y = edgeY + math.sin(a2) * arrowSize * 0.5},
            {x = edgeX + math.cos(a3) * arrowSize * 0.5, y = edgeY + math.sin(a3) * arrowSize * 0.5},
        })

        -- Name near edge
        local textOffX = math.cos(angle + math.pi) * ss(20)
        local textOffY = math.sin(angle + math.pi) * ss(20)
        draw.SimpleText(track.name, EPLIB.Fonts.Get(5.5, "Gotham Bold", true), edgeX + textOffX, edgeY + textOffY, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText(math.floor(dist) .. "m", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), edgeX + textOffX, edgeY + textOffY + ss(14), accentCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- Map entity: special marker for tracked player
-- ═══════════════════════════════════════════════════════════
hook.Add("PostDrawTranslucentRenderables", "LYGComplexe:SatelliteMapMarker", function()
    local track = LYGComplexe.SatelliteTracking
    if not track or not track.sid then return end

    local elapsed = CurTime() - track.startTime
    if elapsed > track.duration then return end

    local target = nil
    for _, ply in ipairs(player.GetAll()) do
        if ply:SteamID64() == track.sid then
            target = ply
            break
        end
    end

    if not IsValid(target) then return end

    -- Draw a beam above the tracked player's head
    local pos = target:GetPos()
    local pulse = math.sin(CurTime() * 3) * 0.3 + 0.7
    local col = Color(51, 113, 228, math.floor(60 * pulse))

    -- Vertical beam
    render.SetColorMaterial()
    local beamBottom = pos + Vector(0, 0, 0)
    local beamTop = pos + Vector(0, 0, 500)

    render.DrawBeam(beamBottom, beamTop, 12 * pulse, 0, 1, col)

    -- Ground ring
    local ringCol = Color(51, 113, 228, math.floor(100 * pulse))
    local ringRadius = 40 + math.sin(CurTime() * 2) * 10
    cam.Start3D2D(pos + Vector(0, 0, 2), Angle(0, 0, 0), 1)
        draw.NoTexture()
        surface.SetDrawColor(ringCol)
        local segments = 48
        for i = 0, segments - 1 do
            local a1 = (i / segments) * math.pi * 2
            local a2 = ((i + 1) / segments) * math.pi * 2
            surface.DrawLine(
                math.cos(a1) * ringRadius, math.sin(a1) * ringRadius,
                math.cos(a2) * ringRadius, math.sin(a2) * ringRadius
            )
        end
    cam.End3D2D()
end)

-- ═══════════════════════════════════════════════════════════
-- Camera Hack: Map UI
-- ═══════════════════════════════════════════════════════════
local function HackComputeMapRect(w, h)
    local pad = ss(8)
    local innerW, innerH = w - pad * 2, h - pad * 2
    if innerW <= 0 or innerH <= 0 then
        return { x = pad, y = pad, w = 0, h = 0 }
    end

    local drawW, drawH
    if innerW / innerH > HACK_MAP_ASPECT then
        drawH = innerH
        drawW = innerH * HACK_MAP_ASPECT
    else
        drawW = innerW
        drawH = innerW / HACK_MAP_ASPECT
    end

    return { x = (w - drawW) * 0.5, y = (h - drawH) * 0.5, w = drawW, h = drawH }
end

local function HackWorldToRect(pos, rect)
    local nx = (pos.x - hackMapMin.x) / math.max(1e-6, hackMapSize.x)
    local ny = (pos.y - hackMapMin.y) / math.max(1e-6, hackMapSize.y)
    nx = math.Clamp(nx, 0, 1)
    ny = math.Clamp(ny, 0, 1)
    return rect.x + nx * rect.w, rect.y + (1 - ny) * rect.h
end

function LYGComplexe:OpenCameraHackMap()
    if IsValid(cameraHackFrame) then cameraHackFrame:Remove() end

    local cams = LYGComplexe.CameraHackCameras
    if not cams or #cams == 0 then return end

    local frame = vgui.Create("LYG:Panel")
    cameraHackFrame = frame
    frame:SetHeader("Hack — Caméras de surveillance")
    frame:SetFrameSize(700, 500)

    local root = vgui.Create("DPanel", frame)
    root:Dock(FILL)
    root:DockMargin(ss(8), ss(8), ss(8), ss(8))
    root.Paint = function() end

    -- Info banner
    local banner = vgui.Create("DPanel", root)
    banner:Dock(TOP)
    banner:SetTall(ss(32))
    banner:DockMargin(0, 0, 0, ss(6))
    banner.Paint = function(self, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(220, 50, 50))
        local disableInfo = LYGComplexe.CameraHackDisabledCount .. "/" .. CAMERA_DISABLE_MAX .. " désactivée(s)"
        draw.SimpleText(#cams .. " caméra(s) — Espionner gratuit · Désactiver " .. DarkRP.formatMoney(CAMERA_DISABLE_COST) .. " (" .. disableInfo .. ")",
            EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    -- Map panel
    local mapPanel = vgui.Create("DPanel", root)
    mapPanel:Dock(FILL)

    local hoveredCam = nil
    local mapRect = { x = 0, y = 0, w = 0, h = 0 }
    local camIconSize = ss(24)

    mapPanel.Paint = function(self, w, h)
        mapRect = HackComputeMapRect(w, h)

        -- Draw map
        surface.SetMaterial(hackMapMat)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRectUV(mapRect.x, mapRect.y, mapRect.w, mapRect.h, 0, 0, 1, 1)

        -- Map border
        surface.SetDrawColor(220, 50, 50, 40)
        surface.DrawOutlinedRect(mapRect.x, mapRect.y, mapRect.w, mapRect.h, 2)

        local mx, my = self:LocalCursorPos()
        hoveredCam = nil

        for _, cam in ipairs(cams) do
            local x, y = HackWorldToRect(cam.pos, mapRect)
            local size = camIconSize
            local isHovered = mx and mx >= x - size and mx <= x + size and my >= y - size and my <= y + size

            -- Check live disabled state
            local isDisabled = cam.disabled
            if IsValid(cam.ent) then
                isDisabled = cam.ent:GetCameraDisabled()
            end

            if isHovered then
                hoveredCam = cam
                size = camIconSize * 1.4
            end

            local iconName, iconCol
            if isDisabled then
                iconName = "videocam-off-outline.png"
                iconCol = Color(255, 80, 80, 150)
            else
                iconName = "videocam-outline.png"
                iconCol = isHovered and Color(255, 220, 100) or Color(72, 223, 147)
            end

            surface.SetDrawColor(iconCol)
            LYGLIB.DrawMaterial(iconName, x - size / 2, y - size / 2, size, size)

            -- Name on hover
            if isHovered then
                local nameCol = isDisabled and Color(255, 100, 100) or color_white
                local statusText = isDisabled and " (HS)" or ""
                draw.SimpleText(cam.name .. statusText, EPLIB.Fonts.Get(6, "Gotham Bold", true),
                    x, y - size / 2 - ss(6), nameCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
            end
        end
    end

    mapPanel.OnMousePressed = function(self, mc)
        if mc ~= MOUSE_LEFT or not hoveredCam then return end

        -- Open context menu for this camera
        local dmenu = DermaMenu()

        local isDisabled = hoveredCam.disabled
        if IsValid(hoveredCam.ent) then
            isDisabled = hoveredCam.ent:GetCameraDisabled()
        end

        local selectedCam = hoveredCam

        -- Watch option
        dmenu:AddOption("Espionner", function()
            if not IsValid(selectedCam.ent) then return end
            net.Start("LYGComplexe:Complexe")
            net.WriteUInt(11, 6)
            net.WriteEntity(selectedCam.ent)
            net.SendToServer()
            if IsValid(cameraHackFrame) then cameraHackFrame:Close() end
        end):SetIcon("icon16/camera.png")

        -- Disable option
        if not isDisabled then
            local remaining = CAMERA_DISABLE_MAX - LYGComplexe.CameraHackDisabledCount
            local disableLabel = "Désactiver (" .. DarkRP.formatMoney(CAMERA_DISABLE_COST) .. " · " .. remaining .. " restante(s))"
            local opt = dmenu:AddOption(disableLabel, function()
                if not IsValid(selectedCam.ent) then return end
                net.Start("LYGComplexe:Complexe")
                net.WriteUInt(12, 6)
                net.WriteEntity(selectedCam.ent)
                net.SendToServer()
            end)
            opt:SetIcon("icon16/cancel.png")
        else
            dmenu:AddOption("Hors service", function() end):SetIcon("icon16/exclamation.png")
        end

        dmenu:Open()
    end

    frame.OnClose = function()
        cameraHackFrame = nil
    end
end

-- ═══════════════════════════════════════════════════════════
-- Camera Hack: TV Static effect for disabled cameras
-- ═══════════════════════════════════════════════════════════
local function DrawHackTVStatic()
    local sw, sh = ScrW(), ScrH()

    surface.SetDrawColor(0, 0, 0, 255)
    surface.DrawRect(0, 0, sw, sh)

    local time = CurTime() * 50
    for i = 0, sh, 2 do
        local noise = math.sin(i * 0.5 + time) * 0.5 + 0.5
        local intensity = math.random(0, 255) * noise
        surface.SetDrawColor(intensity, intensity, intensity, 200)
        surface.DrawRect(0, i, sw, 1)
    end

    for i = 0, sw, 4 do
        if math.random(0, 100) > 80 then
            surface.SetDrawColor(255, 255, 255, math.random(20, 80))
            surface.DrawRect(i, 0, 2, sh)
        end
    end

    local bandCount = math.random(2, 5)
    for i = 1, bandCount do
        local y = math.random(0, sh)
        local bh = math.random(5, 30)
        surface.SetDrawColor(255, 255, 255, math.random(50, 150))
        surface.DrawRect(0, y, sw, bh)
    end

    local text = "HORS SERVICE"
    local font = EPLIB.Fonts.Get(20, "Gotham Bold", true)
    local ox = math.sin(CurTime() * 20) * 3
    local oy = math.cos(CurTime() * 15) * 2
    draw.SimpleText(text, font, sw / 2 + 2 + ox, sh / 2 + 2 + oy, Color(0, 0, 0, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    local alpha = math.abs(math.sin(CurTime() * 3)) * 255
    draw.SimpleText(text, font, sw / 2 + ox, sh / 2 + oy, Color(255, 50, 50, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    for y = 0, sh, 3 do
        surface.SetDrawColor(0, 0, 0, 50)
        surface.DrawRect(0, y, sw, 1)
    end
end

-- ═══════════════════════════════════════════════════════════
-- Camera Hack: HUD overlay when watching a camera
-- ═══════════════════════════════════════════════════════════
hook.Add("HUDPaint", "LYGComplexe:CameraHackHUD", function()
    local watch = LYGComplexe.CameraHackWatching
    if not watch then return end

    -- If camera is disabled, show static
    if IsValid(watch.ent) and watch.ent:GetCameraDisabled() then
        DrawHackTVStatic()
        local font2 = EPLIB.Fonts.Get(8, "Gotham Bold", true)
        draw.SimpleText("Appuyez sur E pour quitter", font2, ScrW() / 2, ScrH() - ss(40), Color(200, 200, 200, 150), TEXT_ALIGN_CENTER)
        return
    end

    local sw, sh = ScrW(), ScrH()
    local margin = ss(60)
    local borderWidth = ss(3)
    local cornerSize = ss(25)

    -- Green hacker-style corners
    local cornerCol = Color(72, 223, 147)
    surface.SetDrawColor(cornerCol)

    -- Top left
    surface.DrawRect(margin, margin, cornerSize, borderWidth)
    surface.DrawRect(margin, margin, borderWidth, cornerSize)
    -- Top right
    surface.DrawRect(sw - cornerSize - margin, margin, cornerSize, borderWidth)
    surface.DrawRect(sw - borderWidth - margin, margin, borderWidth, cornerSize)
    -- Bottom left
    surface.DrawRect(margin, sh - borderWidth - margin, cornerSize, borderWidth)
    surface.DrawRect(margin, sh - cornerSize - margin, borderWidth, cornerSize)
    -- Bottom right
    surface.DrawRect(sw - cornerSize - margin, sh - borderWidth - margin, cornerSize, borderWidth)
    surface.DrawRect(sw - borderWidth - margin, sh - cornerSize - margin, borderWidth, cornerSize)

    -- Timestamp
    local currentTime = os.date("%H:%M:%S - %d/%m/%Y")
    local font = EPLIB.Fonts.Get(12, "Gotham Bold", true)
    draw.SimpleText(currentTime, font, sw / 2, margin + ss(5), cornerCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    -- Camera name
    local camName = watch.name or "Caméra"
    local font2 = EPLIB.Fonts.Get(9, "Gotham Bold", true)
    draw.SimpleText(camName, font2, sw / 2, sh - margin - ss(25), cornerCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)

    -- "HACK" tag top-left
    local hackFont = EPLIB.Fonts.Get(7, "Gotham Bold", true)
    draw.RoundedBox(4, margin + ss(5), margin + cornerSize + ss(10), ss(60), ss(22), Color(220, 50, 50, 200))
    draw.SimpleText("HACK", hackFont, margin + ss(35), margin + cornerSize + ss(21), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    -- Blinking recording dot (red)
    local showDot = math.floor(CurTime() * 2) % 2 == 0
    if showDot then
        draw.RoundedBox(ss(6), sw - margin - ss(30), margin + ss(25), ss(12), ss(12), Color(255, 0, 0))
    end

    -- Zoom display
    local zoomPercent = math.floor(((HACK_FOV_MAX - hackCamFOV) / (HACK_FOV_MAX - HACK_FOV_MIN)) * 100)
    local font3 = EPLIB.Fonts.Get(7, "Gotham Bold", true)
    draw.SimpleText("ZOOM: " .. zoomPercent .. "%", font3, margin + ss(10), margin + cornerSize + ss(40), Color(72, 223, 147, 200), TEXT_ALIGN_LEFT)

    -- Scanline effect
    for y = 0, sh, 3 do
        surface.SetDrawColor(0, 0, 0, 15)
        surface.DrawRect(0, y, sw, 1)
    end

    -- Controls
    local ctrlY = sh - margin - ss(130)
    local ctrlX = margin + ss(10)
    local font4 = EPLIB.Fonts.Get(5.5, "Gotham Bold", true)
    draw.RoundedBox(4, ctrlX - ss(5), ctrlY - ss(5), ss(170), ss(95), Color(0, 0, 0, 150))
    draw.SimpleText("CONTRÔLES", font4, ctrlX, ctrlY, Color(72, 223, 147), TEXT_ALIGN_LEFT)
    draw.SimpleText("← → : Rotation horizontale", font4, ctrlX, ctrlY + ss(14), Color(200, 200, 200), TEXT_ALIGN_LEFT)
    draw.SimpleText("Z S : Rotation verticale", font4, ctrlX, ctrlY + ss(28), Color(200, 200, 200), TEXT_ALIGN_LEFT)
    draw.SimpleText("↑ ↓ : Zoom", font4, ctrlX, ctrlY + ss(42), Color(200, 200, 200), TEXT_ALIGN_LEFT)
    draw.SimpleText("R : Réinitialiser", font4, ctrlX, ctrlY + ss(56), Color(200, 200, 200), TEXT_ALIGN_LEFT)
    draw.SimpleText("E : Quitter", font4, ctrlX, ctrlY + ss(70), Color(200, 200, 200), TEXT_ALIGN_LEFT)
end)

-- ═══════════════════════════════════════════════════════════
-- Camera Hack: CalcView for watching
-- ═══════════════════════════════════════════════════════════
hook.Add("CalcView", "LYGComplexe:CameraHackView", function(ply, pos, angles, fov)
    local watch = LYGComplexe.CameraHackWatching
    if not watch then return end

    -- Use entity pos/angles if valid, otherwise fallback to stored values
    local camPos = watch.pos
    local camAng = watch.ang
    if IsValid(watch.ent) then
        camPos = watch.ent:GetPos()
        camAng = watch.ent:GetAngles()
        if watch.ent:GetCameraDisabled() then return end
    end

    local finalAngles = Angle(
        camAng.p + hackCamAngleOffset.p,
        camAng.y + hackCamAngleOffset.y,
        camAng.r
    )

    return {
        origin = camPos,
        angles = finalAngles,
        fov = hackCamFOV,
        drawviewer = true,
    }
end)

-- ═══════════════════════════════════════════════════════════
-- Camera Hack: Controls (rotation/zoom) + exit
-- ═══════════════════════════════════════════════════════════
hook.Add("Think", "LYGComplexe:CameraHackControls", function()
    local watch = LYGComplexe.CameraHackWatching
    if not watch then return end

    if IsValid(watch.ent) and watch.ent:GetCameraDisabled() then return end

    local ft = FrameTime() * 60

    if input.IsKeyDown(KEY_LEFT) then
        hackCamAngleOffset.y = math.Clamp(hackCamAngleOffset.y + HACK_ANGLE_SPEED * ft, -HACK_YAW_LIMIT, HACK_YAW_LIMIT)
    elseif input.IsKeyDown(KEY_RIGHT) then
        hackCamAngleOffset.y = math.Clamp(hackCamAngleOffset.y - HACK_ANGLE_SPEED * ft, -HACK_YAW_LIMIT, HACK_YAW_LIMIT)
    end

    if input.IsKeyDown(KEY_Z) or input.IsKeyDown(KEY_W) then
        hackCamAngleOffset.p = math.Clamp(hackCamAngleOffset.p - HACK_ANGLE_SPEED * ft, -HACK_PITCH_LIMIT, HACK_PITCH_LIMIT)
    elseif input.IsKeyDown(KEY_S) then
        hackCamAngleOffset.p = math.Clamp(hackCamAngleOffset.p + HACK_ANGLE_SPEED * ft, -HACK_PITCH_LIMIT, HACK_PITCH_LIMIT)
    end

    if input.IsKeyDown(KEY_UP) then
        hackCamFOV = math.Clamp(hackCamFOV - HACK_ZOOM_SPEED * ft, HACK_FOV_MIN, HACK_FOV_MAX)
    elseif input.IsKeyDown(KEY_DOWN) then
        hackCamFOV = math.Clamp(hackCamFOV + HACK_ZOOM_SPEED * ft, HACK_FOV_MIN, HACK_FOV_MAX)
    end

    if input.IsKeyDown(KEY_R) then
        hackCamAngleOffset = Angle(0, 0, 0)
        hackCamFOV = 90
    end
end)

hook.Add("PlayerButtonDown", "LYGComplexe:CameraHackExit", function(ply, btn)
    if not LYGComplexe.CameraHackWatching then return end

    if btn == KEY_E or btn == KEY_ESCAPE then
        net.Start("LYGComplexe:Complexe")
        net.WriteUInt(13, 6)
        net.SendToServer()
        LYGComplexe.CameraHackWatching = nil
    end
end)

hook.Add("ShouldDrawLocalPlayer", "LYGComplexe:CameraHackDrawPlayer", function()
    if LYGComplexe.CameraHackWatching then
        return true
    end
end)
