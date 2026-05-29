--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/modules/camera/cl_menu.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:6: in function 'ClientFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:46: in main chunk
]]


local cameras = {}
local isConnected = false
local connectedCamera = nil

local cameraAngleOffset = Angle(0, 0, 0)
local cameraFOV = 90
local CAMERA_FOV_MIN = 20
local CAMERA_FOV_MAX = 120
local CAMERA_ANGLE_SPEED = 1
local CAMERA_ZOOM_SPEED = 2
local CAMERA_PITCH_LIMIT = 45  
local CAMERA_YAW_LIMIT = 60   

local mapMat = Material("materials/lyg_complexe/rp_rockford_v2b.png")
local mapMin = Vector(-15205, -15215, 0)
local mapMax = Vector(14600, 15215, 0)
local mapSize = mapMax - mapMin
local MAP_ASPECT = math.max(0.0001, (mapMax.x - mapMin.x) / math.max(1, (mapMax.y - mapMin.y)))

local PAD = ss and ss(8) or 8
local BORDER_R = ss and ss(6) or 10
local CAM_SIZE = ss and ss(24) or 24
local LBL_FONT = EPLIB and EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaLarge"

local staticNoise = Material("pp/texturize")

local function DrawTVStatic()
    local screenWidth, screenHeight = ScrW(), ScrH()
    
    surface.SetDrawColor(0, 0, 0, 255)
    surface.DrawRect(0, 0, screenWidth, screenHeight)
    
    local time = CurTime() * 50
    for i = 0, screenHeight, 2 do
        local noise = math.sin(i * 0.5 + time) * 0.5 + 0.5
        local intensity = math.random(0, 255) * noise
        surface.SetDrawColor(intensity, intensity, intensity, 200)
        surface.DrawRect(0, i, screenWidth, 1)
    end
    
    for i = 0, screenWidth, 4 do
        local noise = math.random(0, 100)
        if noise > 80 then
            surface.SetDrawColor(255, 255, 255, math.random(20, 80))
            surface.DrawRect(i, 0, 2, screenHeight)
        end
    end
    
    local bandCount = math.random(2, 5)
    for i = 1, bandCount do
        local y = math.random(0, screenHeight)
        local h = math.random(5, 30)
        surface.SetDrawColor(255, 255, 255, math.random(50, 150))
        surface.DrawRect(0, y, screenWidth, h)
    end
    
    local font = EPLIB and EPLIB.Fonts.Get(20, "Gotham Bold", true) or "DermaLarge"
    local text = "HORS SERVICE"
    
    local offsetX = math.sin(CurTime() * 20) * 3
    local offsetY = math.cos(CurTime() * 15) * 2
    
    draw.SimpleText(text, font, screenWidth / 2 + 2 + offsetX, screenHeight / 2 + 2 + offsetY, Color(0, 0, 0, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    
    local alpha = math.abs(math.sin(CurTime() * 3)) * 255
    draw.SimpleText(text, font, screenWidth / 2 + offsetX, screenHeight / 2 + offsetY, Color(255, 50, 50, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    
    for y = 0, screenHeight, 3 do
        surface.SetDrawColor(0, 0, 0, 50)
        surface.DrawRect(0, y, screenWidth, 1)
    end
end

local function ComputeMapRect(w, h)
    local innerW, innerH = w - PAD * 2, h - PAD * 2
    if innerW <= 0 or innerH <= 0 then
        return { x = PAD, y = PAD, w = 0, h = 0 }
    end

    local texAspect = MAP_ASPECT
    local drawW, drawH

    if innerW / innerH > texAspect then
        drawH = innerH
        drawW = innerH * texAspect
    else
        drawW = innerW
        drawH = innerW / texAspect
    end

    local x = (w - drawW) * 0.5
    local y = (h - drawH) * 0.5
    return { x = x, y = y, w = drawW, h = drawH }
end

local function WorldToRect(pos, rect)
    local nx = (pos.x - mapMin.x) / math.max(1e-6, mapSize.x)
    local ny = (pos.y - mapMin.y) / math.max(1e-6, mapSize.y)

    nx = math.Clamp(nx, 0, 1)
    ny = math.Clamp(ny, 0, 1)

    local x = rect.x + nx * rect.w
    local y = rect.y + (1 - ny) * rect.h
    return x, y
end

local function ConnectToCamera(camData)
    if not camData or not IsValid(camData.ent) then return end
    
    net.Start("LYGGM:CameraConnect")
    net.WriteEntity(camData.ent)
    net.SendToServer()
    
    isConnected = true
    connectedCamera = camData
    
    cameraAngleOffset = Angle(0, 0, 0)
    cameraFOV = 90
end

local function DisconnectFromCamera()
    net.Start("LYGGM:CameraDisconnect")
    net.SendToServer()
    
    isConnected = false
    connectedCamera = nil
    
    cameraAngleOffset = Angle(0, 0, 0)
    cameraFOV = 90
end

LYGGMEP = LYGGMEP or {}
LYGGMEP.CameraFrame = LYGGMEP.CameraFrame or nil

local function OpenCameraMap()
    if not (IsValid(LocalPlayer()) and LocalPlayer():isCP()) then return end

    if isConnected then
        DisconnectFromCamera()
        if IsValid(LYGGMEP.CameraFrame) then
            LYGGMEP.CameraFrame:Remove()
        end
        return
    end

    if IsValid(LYGGMEP.CameraFrame) then
        LYGGMEP.CameraFrame:Remove()
        return
    end

    net.Start("LYGGM:GM")
    net.WriteUInt(4, 6) 
    net.SendToServer()
end

local function CreateCameraMapUI()
    if IsValid(LYGGMEP.CameraFrame) then
        LYGGMEP.CameraFrame:Remove()
    end

    local frame = vgui.Create("LYG:Panel")
    LYGGMEP.CameraFrame = frame
    frame:SetHeader("Caméras de surveillance")
    frame:SetFrameSize(ss and ss(1600) or 1600, ss and ss(900) or 900)
    frame:Center()
    frame:MakePopup()

    local root = vgui.Create("DPanel", frame)
    root:Dock(FILL)
    root:DockMargin(PAD, PAD, PAD, PAD)
    root.Paint = nil

    local banner = vgui.Create("DPanel", root)
    banner:Dock(TOP)
    banner:SetTall(ss and ss(36) or 36)
    banner:DockMargin(0, 0, 0, ss and ss(6) or 6)
    banner.Paint = function(self, w, h)
        draw.RoundedBox(BORDER_R, 0, 0, w, h, EPLIB and EPLIB.Colors.Get("orange") or Color(255, 140, 0))
        draw.SimpleText(#cameras .. " caméra(s) détectée(s)", LBL_FONT, w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    local mapPanel = vgui.Create("DPanel", root)
    mapPanel:Dock(FILL)

    local hoveredCam = nil
    local mapRect = { x = 0, y = 0, w = 0, h = 0 }

    mapPanel.Paint = function(self, w, h)
        mapRect = ComputeMapRect(w, h)

        surface.SetMaterial(mapMat)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRectUV(mapRect.x, mapRect.y, mapRect.w, mapRect.h, 0, 0, 1, 1)

        surface.SetDrawColor(255, 255, 255, 20)
        surface.DrawOutlinedRect(mapRect.x, mapRect.y, mapRect.w, mapRect.h, 2)

        local mx, my = self:LocalCursorPos()
        hoveredCam = nil

        for i, cam in ipairs(cameras) do
            local x, y = WorldToRect(cam.pos, mapRect)
            local size = CAM_SIZE
            local isHovered = mx >= x - size and mx <= x + size and my >= y - size and my <= y + size
            
            local isDisabled = IsValid(cam.ent) and cam.ent:GetCameraDisabled()

            if isHovered then
                hoveredCam = cam
                size = CAM_SIZE * 1.4
            end

            -- Couleur et icône selon l'état
            local iconName, iconCol
            if isDisabled then
                iconName = "videocam-off-outline.png"
                iconCol = Color(255, 80, 80)
            else
                iconName = "videocam-outline.png"
                iconCol = isHovered and Color(255, 220, 100) or Color(100, 255, 150)
            end
            
            -- Dessiner l'icône avec LYGLIB
            surface.SetDrawColor(iconCol)
            LYGLIB.DrawMaterial(iconName, x - size / 2, y - size / 2, size, size)

            -- Nom au-dessus si survolé
            if isHovered then
                local nameCol = isDisabled and Color(255, 100, 100) or color_white
                local statusText = isDisabled and " (HS)" or ""
                draw.SimpleText(cam.name .. statusText, EPLIB and EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaDefault", x, y - size / 2 - 8, nameCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
            end
        end
    end

    mapPanel.OnMousePressed = function(self, mc)
        if mc == MOUSE_LEFT and hoveredCam then
            ConnectToCamera(hoveredCam)
            frame:Remove()
        end
    end

    frame.OnClose = function()
        LYGGMEP.CameraFrame = nil
    end
end

hook.Add("HUDPaint", "LYGGM:CameraHUD", function()
    if not isConnected or not connectedCamera then return end
    
    local camEnt = connectedCamera.ent
    if IsValid(camEnt) and camEnt:GetCameraDisabled() then
        DrawTVStatic()
        
        local font2 = EPLIB and EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefault"
        draw.SimpleText("Appuyez sur ECHAP ou E pour quitter", font2, ScrW() / 2, ScrH() - 50, Color(200, 200, 200, 150), TEXT_ALIGN_CENTER)
        return
    end

    local margin = 155
    local borderWidth = 15
    local screenWidth, screenHeight = ScrW(), ScrH()
    local cornerSize = 50

    surface.SetDrawColor(255, 255, 255)

    surface.DrawRect(margin, margin, cornerSize, borderWidth)
    surface.DrawRect(margin, margin, borderWidth, cornerSize)
    surface.DrawRect(screenWidth - cornerSize - margin, margin, cornerSize, borderWidth)
    surface.DrawRect(screenWidth - borderWidth - margin, margin, borderWidth, cornerSize)
    surface.DrawRect(margin, screenHeight - borderWidth - margin, cornerSize, borderWidth)
    surface.DrawRect(margin, screenHeight - cornerSize - margin, borderWidth, cornerSize)
    surface.DrawRect(screenWidth - cornerSize - margin, screenHeight - borderWidth - margin, cornerSize, borderWidth)
    surface.DrawRect(screenWidth - borderWidth - margin, screenHeight - cornerSize - margin, borderWidth, cornerSize)

    local currentTime = os.date("%H:%M:%S - %d/%m/%Y")
    local font = EPLIB and EPLIB.Fonts.Get(15, "Gotham Bold", true) or "DermaLarge"
    surface.SetFont(font)
    local textWidth, _ = surface.GetTextSize(currentTime)

    surface.SetTextColor(255, 255, 255)
    surface.SetTextPos((screenWidth - textWidth) / 2, margin)
    surface.DrawText(currentTime)

    local camName = connectedCamera.name or "Caméra"
    local font2 = EPLIB and EPLIB.Fonts.Get(10, "Gotham Bold", true) or "DermaDefault"
    surface.SetFont(font2)
    local nameWidth, _ = surface.GetTextSize(camName)
    surface.SetTextPos((screenWidth - nameWidth) / 2, screenHeight - margin - 30)
    surface.DrawText(camName)

    local showDot = math.floor(CurTime() * 2) % 2 == 0
    if showDot then
        draw.RoundedBox(6, screenWidth - margin - 80, margin + 50, 30, 30, Color(255, 0, 0))
    end
    
    -- Afficher le zoom actuel
    local zoomPercent = math.floor(((CAMERA_FOV_MAX - cameraFOV) / (CAMERA_FOV_MAX - CAMERA_FOV_MIN)) * 100)
    local font3 = EPLIB and EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefault"
    draw.SimpleText("ZOOM: " .. zoomPercent .. "%", font3, margin + 20, margin + 80, Color(255, 255, 255, 200), TEXT_ALIGN_LEFT)
    
    -- Afficher les contrôles en bas à gauche
    local controlsY = screenHeight - margin - 140
    local controlsX = margin + 20
    local font4 = EPLIB and EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault"
    
    draw.RoundedBox(4, controlsX - 10, controlsY - 10, 180, 100, Color(0, 0, 0, 150))
    draw.SimpleText("CONTRÔLES", font4, controlsX, controlsY, Color(255, 200, 0), TEXT_ALIGN_LEFT)
    draw.SimpleText("← → : Rotation horizontale", font4, controlsX, controlsY + 18, Color(200, 200, 200), TEXT_ALIGN_LEFT)
    draw.SimpleText("Z S : Rotation verticale", font4, controlsX, controlsY + 36, Color(200, 200, 200), TEXT_ALIGN_LEFT)
    draw.SimpleText("↑ ↓ : Zoom", font4, controlsX, controlsY + 54, Color(200, 200, 200), TEXT_ALIGN_LEFT)
    draw.SimpleText("R : Réinitialiser", font4, controlsX, controlsY + 72, Color(200, 200, 200), TEXT_ALIGN_LEFT)

    draw.SimpleText("Appuyez sur ECHAP ou E pour quitter", font2, screenWidth / 2, screenHeight - margin - 60, Color(200, 200, 200), TEXT_ALIGN_CENTER)
end)

hook.Add("ShouldDrawLocalPlayer", "LYGGM:CameraDrawPlayer", function()
    if isConnected then
        return true
    end
end)

hook.Add("Move", "LYGGM:CameraClientMove", function(ply, mv)
    if isConnected then
        mv:SetVelocity(Vector(0, 0, 0))
        return true
    end
end)

-- Gestion des touches pour quitter
hook.Add("PlayerButtonDown", "LYGGM:CameraExit", function(ply, btn)
    if not isConnected then return end
    
    if btn == KEY_ESCAPE or btn == KEY_E then
        DisconnectFromCamera()
    end
end)

-- Gestion des contrôles de la caméra (rotation et zoom)
hook.Add("Think", "LYGGM:CameraControls", function()
    if not isConnected or not connectedCamera then return end
    
    -- Vérifier si la caméra est désactivée (pas de contrôle si HS)
    local camEnt = connectedCamera.ent
    if IsValid(camEnt) and camEnt:GetCameraDisabled() then return end
    
    local frameTime = FrameTime() * 60 -- Normaliser pour 60 FPS
    
    -- Rotation horizontale (gauche/droite)
    if input.IsKeyDown(KEY_LEFT) then
        cameraAngleOffset.y = math.Clamp(cameraAngleOffset.y + CAMERA_ANGLE_SPEED * frameTime, -CAMERA_YAW_LIMIT, CAMERA_YAW_LIMIT)
    elseif input.IsKeyDown(KEY_RIGHT) then
        cameraAngleOffset.y = math.Clamp(cameraAngleOffset.y - CAMERA_ANGLE_SPEED * frameTime, -CAMERA_YAW_LIMIT, CAMERA_YAW_LIMIT)
    end
    
    -- Rotation verticale (haut/bas avec ZQSD ou molette)
    if input.IsKeyDown(KEY_Z) or input.IsKeyDown(KEY_W) then
        cameraAngleOffset.p = math.Clamp(cameraAngleOffset.p - CAMERA_ANGLE_SPEED * frameTime, -CAMERA_PITCH_LIMIT, CAMERA_PITCH_LIMIT)
    elseif input.IsKeyDown(KEY_S) then
        cameraAngleOffset.p = math.Clamp(cameraAngleOffset.p + CAMERA_ANGLE_SPEED * frameTime, -CAMERA_PITCH_LIMIT, CAMERA_PITCH_LIMIT)
    end
    
    -- Zoom (haut/bas flèches)
    if input.IsKeyDown(KEY_UP) then
        cameraFOV = math.Clamp(cameraFOV - CAMERA_ZOOM_SPEED * frameTime, CAMERA_FOV_MIN, CAMERA_FOV_MAX)
    elseif input.IsKeyDown(KEY_DOWN) then
        cameraFOV = math.Clamp(cameraFOV + CAMERA_ZOOM_SPEED * frameTime, CAMERA_FOV_MIN, CAMERA_FOV_MAX)
    end
    
    -- Reset avec R
    if input.IsKeyDown(KEY_R) then
        cameraAngleOffset = Angle(0, 0, 0)
        cameraFOV = 90
    end
end)

-- CalcView pour appliquer la rotation et le zoom
hook.Add("CalcView", "LYGGM:CameraView", function(ply, pos, angles, fov)
    if not isConnected or not connectedCamera then return end
    
    local camEnt = connectedCamera.ent
    if not IsValid(camEnt) then return end
    
    -- Si caméra désactivée, ne pas modifier la vue (l'effet TV static s'affiche par-dessus)
    if camEnt:GetCameraDisabled() then return end
    
    -- Calculer les angles finaux
    local baseAngles = camEnt:GetAngles()
    local finalAngles = Angle(
        baseAngles.p + cameraAngleOffset.p,
        baseAngles.y + cameraAngleOffset.y,
        baseAngles.r
    )
    
    local view = {
        origin = camEnt:GetPos(),
        angles = finalAngles,
        fov = cameraFOV,
        drawviewer = true
    }
    
    return view
end)

net.Receive("LYGGM:CameraList", function()
    cameras = {}
    local count = net.ReadUInt(8)
    
    for i = 1, count do
        local ent = net.ReadEntity()
        local pos = net.ReadVector()
        local ang = net.ReadAngle()
        local name = net.ReadString()
        
        table.insert(cameras, {
            ent = ent,
            pos = pos,
            ang = ang,
            name = name
        })
    end
    
    print("[LYGGM Camera] Reçu " .. #cameras .. " caméras")
    
    CreateCameraMapUI()
end)

net.Receive("LYGGM:CameraView", function()
    OpenCameraMap()
end)

concommand.Add("lyg_gm_camera", OpenCameraMap)





