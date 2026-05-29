--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_meth/cl_mission.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:67: in main chunk
]]

-- Stockage des données de mission pour le joueur local uniquement
LYGComplexe.LocalMissionData = LYGComplexe.LocalMissionData or {
    questData = nil,
    missionStartTime = 0,
    missionDuration = 0,
    activeZones = {},
    completedPoints = {},
    totalPoints = 0,
    serverStartTime = 0 -- Temps de début côté serveur pour synchronisation
}

local green = Color(99, 224, 99)

local function GetPlayerMissionData()
    local ply = LocalPlayer()
    if not IsValid(ply) then return nil end
    
    return LYGComplexe.LocalMissionData
end

local function ClearMission()
    local missionData = GetPlayerMissionData()
    if not missionData then return end
    
    for zoneID, _ in pairs(missionData.activeZones) do
        LYGComplexe.RemoveZone(zoneID)
    end
    
    -- Reset complet des données
    LYGComplexe.LocalMissionData = {
        questData = nil,
        missionStartTime = 0,
        missionDuration = 0,
        activeZones = {},
        completedPoints = {},
        totalPoints = 0,
        serverStartTime = 0
    }
end

local function CreateAllMissionZones()
    local missionData = GetPlayerMissionData()
    if not missionData or not missionData.questData then return end

    -- Nettoyer les anciennes zones avant de créer les nouvelles
    for zoneID, _ in pairs(missionData.activeZones) do
        LYGComplexe.RemoveZone(zoneID)
    end
    missionData.activeZones = {}

    for pointIndex, pointData in ipairs(missionData.questData.pos) do
        local zoneID = LYGComplexe.CreateZone(pointData.pos, pointData.radius, function(ply)
            if not IsValid(ply) or ply ~= LocalPlayer() then return end
            
            local currentMissionData = GetPlayerMissionData()
            if not currentMissionData or not currentMissionData.questData then return end
            
            -- Vérifier si le point n'est pas déjà marqué côté client (éviter les doublons)
            if currentMissionData.completedPoints[pointIndex] then return end
            
            -- Marquer temporairement comme complété côté client
            currentMissionData.completedPoints[pointIndex] = true
            
            -- Envoyer la validation au serveur
            net.Start("LYGComplexe:MethPointValidated")
            net.WriteUInt(pointIndex, 8)
            net.SendToServer()
            
            print("[LYG] Point " .. pointIndex .. " envoyé au serveur pour validation...")
        end)
        
        if zoneID then
            missionData.activeZones[pointIndex] = zoneID
        end
    end
end

net.Receive("LYGComplexe:MethMissionData", function()
    local id = net.ReadUInt(8)
    local typeM = net.ReadString()
    local serverStartTime = net.ReadFloat() -- Temps de début côté serveur

    local MData = LYGComplexe.Config.Meth.missions[typeM] and LYGComplexe.Config.Meth.missions[typeM][id]
    if not MData then return end

    -- Nettoyer les données précédentes
    ClearMission()

    local missionData = GetPlayerMissionData()
    if not missionData then return end

    missionData.questData = {
        id = id,
        typeM = typeM,
        pos = MData.pos,
        reward = MData.reward,
        time = MData.time
    }

    missionData.serverStartTime = serverStartTime
    missionData.missionStartTime = CurTime()
    missionData.missionDuration = MData.time
    missionData.completedPoints = {}
    missionData.totalPoints = #MData.pos

    CreateAllMissionZones()

    if typeM == "sell" then
        LYGUI.sendNotification("Vous venez de commencer une mission de vente de votre production. Rejoignez tous les points GPS dans le temps imparti.", green)
    elseif typeM == "buy" then
        LYGUI.sendNotification("Vous venez de lancer une mission de récupération de matières premières. Allez chercher votre cargaison sur tous les points.", green)
    else
        LYGUI.sendNotification("Mission reçue. Passez par tous les points GPS.", green)
    end
end)


net.Receive("LYGComplexe:MethPointConfirmed", function()
    local pointIndex = net.ReadUInt(8)
    local isValid = net.ReadBool()
    local completedCount = net.ReadUInt(8)
    local totalPoints = net.ReadUInt(8)
    
    local missionData = GetPlayerMissionData()
    if not missionData or not missionData.questData then return end
    
    if isValid then
        if missionData.activeZones[pointIndex] then
            LYGComplexe.RemoveZone(missionData.activeZones[pointIndex])
            missionData.activeZones[pointIndex] = nil
        end
        
        print("[LYG] Point " .. pointIndex .. "/" .. totalPoints .. " confirmé ! (" .. completedCount .. "/" .. totalPoints .. " complétés)")
    else
        missionData.completedPoints[pointIndex] = false
        print("[LYG] Point " .. pointIndex .. " rejeté par le serveur.")
    end
end)

net.Receive("LYGComplexe:MethMissionEnd", function()
    ClearMission()
    chat.AddText(Color(83, 218, 173), "[LYG] Mission terminée.")
end)

-- Supprimer l'ancien hook de nettoyage qui causait des problèmes
-- hook.Add("OnPlayerChat", "LYGComplexe:CleanupMissionData", function()
--     local ply = LocalPlayer()
--     if not IsValid(ply) then return end
--     
--     local currentSteamID = ply:SteamID64()
--     for steamID, _ in pairs(LYGComplexe.MethMissions) do
--         if steamID ~= currentSteamID then
--             LYGComplexe.MethMissions[steamID] = nil
--         end
--     end
-- end)

hook.Add("ShutDown", "LYGComplexe:CleanupOnDisconnect", function()
    ClearMission()
end)

hook.Add("HUDPaint", "LYGComplexe:MethMissionWorldIcon", function()
    local missionData = GetPlayerMissionData()
    if not missionData or not missionData.questData then return end

    local ply = LocalPlayer()
    
    for pointIndex, point in ipairs(missionData.questData.pos) do
        if not missionData.completedPoints[pointIndex] then
            local pos = point.pos + Vector(0, 0, 80)
            local screenPos = pos:ToScreen()
            
            if screenPos.visible then
            local dist = ply:GetPos():Distance(point.pos)
            local meters = math.floor(dist / 52.4934)

            local alpha = 220
            if dist <= point.radius then
                surface.SetDrawColor(99, 224, 99, alpha) 
            else
                surface.SetDrawColor(255, 255, 255, alpha) 
            end

            local iconW, iconH = 32, 32
            local totalHeight = iconH + 10 + 20 + 10 + 20 
            local baseY = screenPos.y - totalHeight / 2

            LYGLIB.DrawMaterial("gps.png", screenPos.x - iconW / 2, baseY, iconW, iconH)

            local pointText = "Point " .. pointIndex .. "/" .. missionData.totalPoints
            draw.SimpleTextOutlined(pointText, EPLIB.Fonts.Get(6, "Gotham Bold", true), screenPos.x, baseY + iconH + 10, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP, 1, Color(0,0,0,200))
            draw.SimpleTextOutlined(meters .. " m", EPLIB.Fonts.Get(8, "Gotham Bold", true), screenPos.x, baseY + iconH + 10 + 20 + 10, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP, 2, Color(0,0,0,200))
            end
        end
    end
end)

hook.Add("HUDPaint", "LYGComplexe:MethMission_HUD", function()
    local missionData = GetPlayerMissionData()
    if not missionData or not missionData.questData or missionData.serverStartTime == 0 or missionData.missionDuration == 0 then return end

    local serverElapsedTime = CurTime() - (missionData.missionStartTime - missionData.serverStartTime)
    local timeLeft = missionData.missionDuration - serverElapsedTime
    if timeLeft <= 0 then return end

    local progress = math.Clamp(serverElapsedTime / missionData.missionDuration, 0, 1)
    local barWidth = scaleSize(370) * (1 - progress)

    local y = scaleSize(800)
    local whiteColor = Color(255, 255, 255)

    draw.RoundedBox(6, scaleSize(1920 / 2) - scaleSize(390 / 2), y, scaleSize(390), scaleSize(70), Color(30, 30, 30, 200))
    draw.RoundedBox(4, scaleSize(1920 / 2) - scaleSize(370 / 2), y + scaleSize(40), scaleSize(370), scaleSize(20), Color(50, 50, 50, 180))
    draw.RoundedBox(4, scaleSize(1920 / 2) - scaleSize(370 / 2), y + scaleSize(40), barWidth, scaleSize(20), Color(98, 238, 168, 203))

    local minutes = math.floor(timeLeft / 60)
    local seconds = math.floor(timeLeft % 60)
    local timeString = string.format("%02d:%02d", minutes, seconds)

    draw.SimpleText("Temps restant " .. timeString, EPLIB.Fonts.Get(5, "Gotham Bold", true),
        scaleSize(1920 / 2), y + scaleSize(43), whiteColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

    local completedCount = 0
    for i = 1, missionData.totalPoints do
        if missionData.completedPoints[i] then
            completedCount = completedCount + 1
        end
    end
    
    local progressText = "Points complétés: " .. completedCount .. "/" .. missionData.totalPoints
    draw.SimpleText(progressText, EPLIB.Fonts.Get(8, "Gotham Bold", true),
        scaleSize(1920 / 2), y + scaleSize(10), whiteColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end)
