--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_robbery/cl_robbery.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:69: in main chunk
]]

LYGComplexe.Robbery = LYGComplexe.Robbery or {}
LYGComplexe.Robbery.LocalData = nil
LYGComplexe.Robbery.ActiveZones = {}

local robberyMenuFrame = nil

-- ═══════════════════════════════════════════════════════════
-- Réception du menu de lancement
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:RobberyMenu", function()
    local onCooldown = net.ReadBool()
    local cooldownTime = 0
    if onCooldown then
        cooldownTime = net.ReadFloat()
    end
    local screenEnt = net.ReadEntity()
    local nearbyCount = net.ReadUInt(8)
    local nearbyPlayers = {}
    for i = 1, nearbyCount do
        local p = net.ReadEntity()
        if IsValid(p) then
            table.insert(nearbyPlayers, p)
        end
    end

    LYGComplexe:ShowRobberyMenu(onCooldown, cooldownTime, screenEnt, nearbyPlayers)
end)

-- ═══════════════════════════════════════════════════════════
-- Menu de lancement du braquage
-- ═══════════════════════════════════════════════════════════
function LYGComplexe:ShowRobberyMenu(onCooldown, cooldownTime, screenEnt, nearbyPlayers)
    if IsValid(robberyMenuFrame) then robberyMenuFrame:Remove() end

    local cfg = LYGComplexe.Config.Robbery
    local selectedPlayers = {}
    local enoughPlayers = #nearbyPlayers >= (cfg.MinPlayers or 1)
    local accentCol = Color(255, 152, 0)
    local accentDim = Color(255, 152, 0, 30)

    local frame = vgui.Create("LYG:Panel")
    robberyMenuFrame = frame
    frame:SetHeader("Préparation du braquage")
    frame:SetFrameSize(ss(460), ss(450))

    -- Cooldown
    if onCooldown then
        local cdPanel = vgui.Create("DPanel", frame)
        cdPanel:SetPos(ss(20), ss(50))
        cdPanel:SetSize(ss(420), ss(80))
        cdPanel.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, Color(220, 40, 40, 20))
            draw.RoundedBoxEx(6, 0, 0, w, ss(3), Color(220, 40, 40), true, true, false, false)
            draw.SimpleText("Braquage en cooldown", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, ss(25), Color(220, 40, 40), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText(math.ceil(cooldownTime) .. "s restantes", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, ss(50), Color(180, 60, 60), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        return
    end

    -- Section prix + statut
    local infoPanel = vgui.Create("DPanel", frame)
    infoPanel:SetPos(ss(20), ss(50))
    infoPanel:SetSize(ss(420), ss(65))
    infoPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(45, 45, 52))
        draw.RoundedBoxEx(6, 0, 0, w, ss(3), accentCol, true, true, false, false)

        draw.SimpleText("Coût du lancement", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(15), ss(18), Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(string.Comma(cfg.Price) .. "$", EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(15), ss(40), accentCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        local statusCol = enoughPlayers and Color(72, 223, 147) or Color(220, 40, 40)
        draw.SimpleText("Joueurs requis", EPLIB.Fonts.Get(6, "Gotham Bold", true), w - ss(15), ss(18), Color(150, 150, 150), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        draw.SimpleText(#nearbyPlayers .. " / " .. (cfg.MinPlayers or 1), EPLIB.Fonts.Get(8, "Gotham Bold", true), w - ss(15), ss(40), statusCol, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end

    -- Section participants
    local teamLabel = vgui.Create("DLabel", frame)
    teamLabel:SetPos(ss(20), ss(125))
    teamLabel:SetSize(ss(420), ss(20))
    teamLabel:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    teamLabel:SetTextColor(color_white)
    teamLabel:SetText("Sélectionner les participants")

    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:SetPos(ss(20), ss(148))
    scroll:SetSize(ss(420), ss(170))

    local sbar = scroll:GetVBar()
    sbar:SetWide(ss(4))
    sbar.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(50, 50, 55, 150)) end
    sbar.btnGrip.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, accentCol) end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end

    if #nearbyPlayers == 0 then
        local emptyLbl = vgui.Create("DLabel", scroll)
        emptyLbl:SetPos(0, ss(50))
        emptyLbl:SetSize(ss(420), ss(20))
        emptyLbl:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
        emptyLbl:SetTextColor(Color(120, 120, 120))
        emptyLbl:SetText("Aucun joueur à proximité")
        emptyLbl:SetContentAlignment(5)
    else
        local yPos = 0
        for _, ply in ipairs(nearbyPlayers) do
            if IsValid(ply) then
                local panel = vgui.Create("DPanel", scroll)
                panel:SetPos(0, yPos)
                panel:SetSize(ss(410), ss(40))
                panel._selected = false
                panel._hoverAlpha = 0

                panel.Paint = function(self, w, h)
                    self._hoverAlpha = Lerp(FrameTime() * 8, self._hoverAlpha, (self:IsHovered() or self._selected) and 1 or 0)
                    local bgCol = self._selected and Color(255, 152, 0, 25) or Color(45, 45, 52)
                    draw.RoundedBox(6, 0, 0, w, h, bgCol)

                    if self._selected then
                        draw.RoundedBox(6, 0, 0, ss(3), h, accentCol)
                    end

                    draw.SimpleText(ply:Nick(), EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(15), ss(12), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                    draw.SimpleText(ply:getDarkRPVar("job") or "", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(15), ss(28), Color(120, 120, 120), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

                    local checkCol = self._selected and accentCol or Color(80, 80, 85)
                    draw.RoundedBox(3, w - ss(28), ss(10), ss(20), ss(20), checkCol)
                    if self._selected then
                        draw.SimpleText("✓", EPLIB.Fonts.Get(7, "Gotham Bold", true), w - ss(18), ss(20), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                    end
                end

                local selectBtn = vgui.Create("DButton", panel)
                selectBtn:SetPos(0, 0)
                selectBtn:SetSize(ss(410), ss(40))
                selectBtn:SetText("")
                selectBtn.Paint = function() end
                selectBtn.DoClick = function()
                    panel._selected = not panel._selected
                    if panel._selected then
                        selectedPlayers[ply] = true
                    else
                        selectedPlayers[ply] = nil
                    end
                end

                yPos = yPos + ss(45)
            end
        end
    end

    -- Info
    local infoBox = vgui.Create("DPanel", frame)
    infoBox:SetPos(ss(20), ss(325))
    infoBox:SetSize(ss(420), ss(35))
    infoBox.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(55, 55, 60, 100))
        draw.SimpleText("Validez les objectifs sur le HUD avant la fin du temps.", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w / 2, h / 2, Color(150, 150, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    -- Bouton de lancement
    local launchBtn = vgui.Create("LYG:Button", frame)
    launchBtn:SetPos(ss(20), ss(370))
    launchBtn:SetSize(ss(420), ss(45))
    launchBtn:SetLabel("LANCER LE BRAQUAGE")
    launchBtn:SetButtonStyle("primary")
    launchBtn:SetEnabled(enoughPlayers)

    if not enoughPlayers then
        launchBtn:SetTooltip("Pas assez de joueurs à proximité")
    end

    launchBtn.DoClick = function()
        if not enoughPlayers then return end

        local participants = {}
        for p, _ in pairs(selectedPlayers) do
            if IsValid(p) then
                table.insert(participants, p)
            end
        end

        net.Start("LYGComplexe:RobberyAction")
        net.WriteUInt(1, 4)
        net.WriteUInt(#participants, 8)
        for _, p in ipairs(participants) do
            net.WriteEntity(p)
        end
        net.SendToServer()

        if IsValid(robberyMenuFrame) then robberyMenuFrame:Close() end
    end
end

-- ═══════════════════════════════════════════════════════════
-- Cinématique de lancement
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:RobberyCinematic", function()
    local targetName = net.ReadString()
    local count = net.ReadUInt(8)
    local participants = {}
    for i = 1, count do
        local p = net.ReadEntity()
        if IsValid(p) then
            table.insert(participants, p)
        end
    end

    LYGComplexe:PlayRobberyCinematic(targetName, participants)
end)

function LYGComplexe:PlayRobberyCinematic(targetName, participants)
    if IsValid(robberyMenuFrame) then robberyMenuFrame:Remove() end

    local startTime = CurTime()
    local duration = 5.5

    local overlay = vgui.Create("DPanel")
    overlay:SetSize(ScrW(), ScrH())
    overlay:SetPos(0, 0)
    overlay:MakePopup()
    overlay:SetKeyboardInputEnabled(false)

    local alpha = 0
    local textAlpha = 0
    local barProgress = 0

    overlay.Paint = function(self, w, h)
        local elapsed = CurTime() - startTime

        if elapsed < 0.5 then
            alpha = Lerp(elapsed / 0.5, 0, 230)
        elseif elapsed > duration - 0.8 then
            alpha = Lerp((duration - elapsed) / 0.8, 230, 0)
        else
            alpha = 230
        end

        draw.RoundedBox(0, 0, 0, w, h, Color(12, 12, 14, alpha))

        local bw = ss(4)
        draw.RoundedBox(0, 0, 0, w, bw, Color(255, 152, 0, alpha))
        draw.RoundedBox(0, 0, h - bw, w, bw, Color(255, 152, 0, alpha))

        if elapsed > 0.5 and elapsed < duration - 0.5 then
            textAlpha = Lerp(FrameTime() * 6, textAlpha, 255)
        else
            textAlpha = Lerp(FrameTime() * 6, textAlpha, 0)
        end

        draw.SimpleText("PRÉPARATION DU BRAQUAGE", EPLIB and EPLIB.Fonts.Get(14, "Gotham Bold", true) or "DermaLarge", w / 2, h * 0.3, Color(255, 152, 0, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.SimpleText(string.upper(targetName), EPLIB and EPLIB.Fonts.Get(28, "Gotham Bold", true) or "DermaLarge", w / 2, h * 0.42, Color(255, 255, 255, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local nameY = h * 0.55
        for i, p in ipairs(participants) do
            if IsValid(p) then
                draw.SimpleText(p:Nick(), EPLIB and EPLIB.Fonts.Get(12, "Gotham Bold", true) or "DermaDefault", w / 2, nameY + (i - 1) * ss(22), Color(200, 200, 200, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end

        barProgress = Lerp(FrameTime() * 2, barProgress, math.Clamp((elapsed - 0.5) / (duration - 1.5), 0, 1))
        local barW = ss(400)
        local barH = ss(6)
        local barX = w / 2 - barW / 2
        local barY = h * 0.78
        draw.RoundedBox(3, barX, barY, barW, barH, Color(40, 40, 40, textAlpha))
        draw.RoundedBox(3, barX, barY, barW * barProgress, barH, Color(255, 152, 0, textAlpha))

        if elapsed >= duration then
            self:Remove()
        end
    end

    surface.PlaySound("lyg_complexe/opendoor.mp3")
end

-- ═══════════════════════════════════════════════════════════
-- Mission démarrée
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:RobberyStart", function()
    local targetIdx = net.ReadUInt(8)
    LYGComplexe:InitRobberyZones(targetIdx)
end)

function LYGComplexe:InitRobberyZones(targetIdx)
    for zoneID, _ in pairs(LYGComplexe.Robbery.ActiveZones) do
        LYGComplexe.RemoveZone(zoneID)
    end
    LYGComplexe.Robbery.ActiveZones = {}

    local target = LYGComplexe.Config.Robbery.Targets[targetIdx]
    if not target then return end

    LYGComplexe.Robbery.LocalData = {
        targetIdx = targetIdx,
        targetName = target.name,
        completedPoints = {},
        totalPoints = #target.pos,
        startTime = CurTime(),
    }

    for pointIndex, pointData in ipairs(target.pos) do
        local zoneID = LYGComplexe.CreateZone(pointData.pos, pointData.radius, function(ply)
            if not IsValid(ply) or ply ~= LocalPlayer() then return end
            if not LYGComplexe.Robbery.LocalData then return end
            if LYGComplexe.Robbery.LocalData.completedPoints[pointIndex] then return end

            LYGComplexe.Robbery.LocalData.completedPoints[pointIndex] = true

            net.Start("LYGComplexe:RobberyPointValidated")
            net.WriteUInt(pointIndex, 8)
            net.SendToServer()
        end)

        if zoneID then
            LYGComplexe.Robbery.ActiveZones[pointIndex] = zoneID
        end
    end
end

-- ═══════════════════════════════════════════════════════════
-- Point validé
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:RobberyPointConfirmed", function()
    local pointIndex = net.ReadUInt(8)
    if not LYGComplexe.Robbery.LocalData then return end
    LYGComplexe.Robbery.LocalData.completedPoints[pointIndex] = true

    if LYGComplexe.Robbery.ActiveZones[pointIndex] then
        LYGComplexe.RemoveZone(LYGComplexe.Robbery.ActiveZones[pointIndex])
        LYGComplexe.Robbery.ActiveZones[pointIndex] = nil
    end

    notification.AddLegacy("Point " .. pointIndex .. "/" .. LYGComplexe.Robbery.LocalData.totalPoints .. " validé !", NOTIFY_GENERIC, 3)
    surface.PlaySound("buttons/button15.wav")
end)

-- ═══════════════════════════════════════════════════════════
-- Fin du braquage
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:RobberyEnd", function()
    local success = net.ReadBool()

    for zoneID, _ in pairs(LYGComplexe.Robbery.ActiveZones) do
        LYGComplexe.RemoveZone(zoneID)
    end
    LYGComplexe.Robbery.ActiveZones = {}
    LYGComplexe.Robbery.LocalData = nil

    if success then
        notification.AddLegacy("Braquage réussi ! Récompenses récupérées.", NOTIFY_GENERIC, 5)
    else
        notification.AddLegacy("Braquage échoué...", NOTIFY_ERROR, 5)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- HUD pendant la mission
-- ═══════════════════════════════════════════════════════════
hook.Add("PostDrawHUD", "LYGComplexe:RobberyHUD", function()
    if not LYGComplexe.Robbery.LocalData then return end
    local data = LYGComplexe.Robbery.LocalData

    local completed = table.Count(data.completedPoints)
    local total = data.totalPoints
    local elapsed = CurTime() - data.startTime
    local remaining = math.max(0, LYGComplexe.Config.Robbery.Duration - elapsed)

    local x = ScrW() / 2
    local y = ss(80)
    local w = ss(320)
    local h = ss(70)

    draw.RoundedBox(8, x - w / 2, y, w, h, Color(20, 20, 22, 210))
    draw.RoundedBoxEx(8, x - w / 2, y, w, ss(4), Color(255, 152, 0), true, true, false, false)

    local mins = math.floor(remaining / 60)
    local secs = math.floor(remaining % 60)
    local timeStr = string.format("%02d:%02d", mins, secs)

    draw.SimpleText("BRAQUAGE", EPLIB and EPLIB.Fonts.Get(10, "Gotham Bold", true) or "DermaDefault", x, y + ss(18), Color(255, 152, 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    local statusText = completed .. "/" .. total .. "  •  " .. timeStr
    draw.SimpleText(statusText, EPLIB and EPLIB.Fonts.Get(11, "Gotham Bold", true) or "DermaDefault", x, y + ss(42), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    -- Barre de progression
    local barW = ss(260)
    local barH = ss(4)
    local barX = x - barW / 2
    local barY = y + ss(58)
    draw.RoundedBox(2, barX, barY, barW, barH, Color(40, 40, 40, 200))
    draw.RoundedBox(2, barX, barY, barW * (completed / math.max(total, 1)), barH, Color(255, 152, 0))
end)
