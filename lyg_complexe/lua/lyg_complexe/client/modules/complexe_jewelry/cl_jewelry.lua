--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_jewelry/cl_jewelry.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:70: in main chunk
]]

LYGComplexe.Jewelry = LYGComplexe.Jewelry or {}
LYGComplexe.Jewelry.InMission = false

-- ═══════════════════════════════════════════════════════════
-- Palette de couleurs
-- ═══════════════════════════════════════════════════════════
local colors = {
    accent          = EPLIB.Colors.Get("orange") or color_white,
    accentDim       = Color(140, 0, 255, 30),

    danger          = Color(220, 40, 40),
    dangerDim       = Color(220, 40, 40, 20),
    dangerMuted     = Color(180, 60, 60),

    success         = Color(72, 223, 147),

    timer           = Color(255, 152, 0),

    bgOverlay       = Color(12, 12, 14),
    bgDark          = Color(20, 20, 22),
    bgCard          = Color(45, 45, 52),
    bgBar           = Color(40, 40, 40),
    bgScrollbar     = Color(50, 50, 55, 150),
    bgInfo          = Color(55, 55, 60, 100),

    textLight       = Color(200, 200, 200),
    textMuted       = Color(150, 150, 150),
    textDim         = Color(120, 120, 120),
}

local jewelryMenuFrame = nil

-- ═══════════════════════════════════════════════════════════
-- Réception du menu de lancement
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:JewelryMenu", function()
    local onCooldown = net.ReadBool()
    local cooldownTime = 0
    if onCooldown then
        cooldownTime = net.ReadFloat()
    end
    local screenEnt = net.ReadEntity()
    local playerCount = net.ReadUInt(8)
    local complexePlayers = {}
    for i = 1, playerCount do
        local p = net.ReadEntity()
        if IsValid(p) then
            table.insert(complexePlayers, p)
        end
    end

    LYGComplexe:ShowJewelryMenu(onCooldown, cooldownTime, screenEnt, complexePlayers)
end)

-- ═══════════════════════════════════════════════════════════
-- Menu de lancement du braquage bijouterie
-- ═══════════════════════════════════════════════════════════
function LYGComplexe:ShowJewelryMenu(onCooldown, cooldownTime, screenEnt, complexePlayers)
    if IsValid(jewelryMenuFrame) then jewelryMenuFrame:Remove() end

    local cfg = LYGComplexe.Config.Jewelry
    local enoughPlayers = #complexePlayers >= cfg.MinPlayers

    local frame = vgui.Create("LYG:Panel")
    jewelryMenuFrame = frame
    frame:SetHeader("Braquage Bijouterie")
    frame:SetFrameSize(460, 420)

    -- Cooldown
    if onCooldown then
        local cdPanel = vgui.Create("DPanel", frame)
        cdPanel:SetPos(ss(20), ss(50))
        cdPanel:SetSize(ss(420), ss(80))
        cdPanel.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, colors.dangerDim)
            draw.RoundedBoxEx(6, 0, 0, w, ss(3), colors.danger, true, true, false, false)
            draw.SimpleText("Braquage en cooldown", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, ss(25), colors.danger, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText(math.ceil(cooldownTime) .. "s restantes", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, ss(50), colors.dangerMuted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        return
    end

    -- Section prix + statut
    local infoPanel = vgui.Create("DPanel", frame)
    infoPanel:SetPos(ss(20), ss(50))
    infoPanel:SetSize(ss(420), ss(65))
    infoPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, colors.bgCard)
        draw.RoundedBoxEx(6, 0, 0, w, ss(3), colors.accent, true, true, false, false)

        draw.SimpleText("Coût du lancement", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(15), ss(18), colors.textMuted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(string.Comma(cfg.Price) .. "$", EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(15), ss(40), colors.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        local statusCol = enoughPlayers and colors.success or colors.danger
        draw.SimpleText("Joueurs requis", EPLIB.Fonts.Get(6, "Gotham Bold", true), w - ss(15), ss(18), colors.textMuted, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
        draw.SimpleText(#complexePlayers .. " / " .. cfg.MinPlayers, EPLIB.Fonts.Get(8, "Gotham Bold", true), w - ss(15), ss(40), statusCol, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end

    -- Section participants
    local teamLabel = vgui.Create("DLabel", frame)
    teamLabel:SetPos(ss(20), ss(125))
    teamLabel:SetSize(ss(420), ss(20))
    teamLabel:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    teamLabel:SetTextColor(color_white)
    teamLabel:SetText("Participants dans le complexe")

    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:SetPos(ss(20), ss(148))
    scroll:SetSize(ss(420), ss(150))

    local sbar = scroll:GetVBar()
    sbar:SetWide(ss(4))
    sbar.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, colors.bgScrollbar) end
    sbar.btnGrip.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, colors.accent) end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end

    if #complexePlayers == 0 then
        local emptyLbl = vgui.Create("DLabel", scroll)
        emptyLbl:SetPos(0, ss(40))
        emptyLbl:SetSize(ss(420), ss(20))
        emptyLbl:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
        emptyLbl:SetTextColor(colors.textDim)
        emptyLbl:SetText("Aucun joueur dans le complexe")
        emptyLbl:SetContentAlignment(5)
    else
        local yPos = 0
        for _, ply in ipairs(complexePlayers) do
            if IsValid(ply) then
                local panel = vgui.Create("DPanel", scroll)
                panel:SetPos(0, yPos)
                panel:SetSize(ss(410), ss(35))
                panel.Paint = function(self, w, h)
                    draw.RoundedBox(4, 0, 0, w, h, colors.bgCard)
                    draw.SimpleText(ply:Nick(), EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(12), h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                    draw.SimpleText(ply:getDarkRPVar("job") or "", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w - ss(12), h / 2, colors.textDim, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
                end
                yPos = yPos + ss(40)
            end
        end
    end

    -- Info
    local infoBox = vgui.Create("DPanel", frame)
    infoBox:SetPos(ss(20), ss(305))
    infoBox:SetSize(ss(420), ss(45))
    infoBox.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, colors.bgInfo)
        draw.SimpleText("Récupérez les bijoux et ramenez-les au receleur.", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w / 2, h / 2, colors.textMuted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    -- Bouton de lancement
    local launchBtn = vgui.Create("LYG:Button", frame)
    launchBtn:SetPos(ss(20), ss(360))
    launchBtn:SetSize(ss(420), ss(45))
    launchBtn:SetLabel("LANCER LE BRAQUAGE")
    launchBtn:SetButtonStyle("primary")
    launchBtn:SetEnabled(enoughPlayers)

    if not enoughPlayers then
        launchBtn:SetTooltip("Pas assez de joueurs dans le complexe")
    end

    launchBtn.DoClick = function()
        if not enoughPlayers then return end

        net.Start("LYGComplexe:JewelryAction")
        net.WriteUInt(1, 4)
        net.SendToServer()

        if IsValid(jewelryMenuFrame) then jewelryMenuFrame:Close() end
    end
end

-- ═══════════════════════════════════════════════════════════
-- Cinématique de lancement
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:JewelryCinematic", function()
    local count = net.ReadUInt(8)
    local participants = {}
    for i = 1, count do
        local p = net.ReadEntity()
        if IsValid(p) then
            table.insert(participants, p)
        end
    end

    LYGComplexe:PlayJewelryCinematic(participants)
end)

function LYGComplexe:PlayJewelryCinematic(participants)
    if IsValid(jewelryMenuFrame) then jewelryMenuFrame:Remove() end

    local startTime = CurTime()
    local duration = 5.5
    LYGComplexe.Jewelry.InMission = true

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

        draw.RoundedBox(0, 0, 0, w, h, ColorAlpha(colors.bgOverlay, alpha))

        local bw = ss(4)
        draw.RoundedBox(0, 0, 0, w, bw, ColorAlpha(colors.accent, alpha))
        draw.RoundedBox(0, 0, h - bw, w, bw, ColorAlpha(colors.accent, alpha))

        if elapsed > 0.5 and elapsed < duration - 0.5 then
            textAlpha = Lerp(FrameTime() * 6, textAlpha, 255)
        else
            textAlpha = Lerp(FrameTime() * 6, textAlpha, 0)
        end

        draw.SimpleText("BRAQUAGE BIJOUTERIE", EPLIB and EPLIB.Fonts.Get(14, "Gotham Bold", true) or "DermaLarge", w / 2, h * 0.3, ColorAlpha(colors.accent, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.SimpleText("RÉCUPÉREZ LES BIJOUX", EPLIB and EPLIB.Fonts.Get(28, "Gotham Bold", true) or "DermaLarge", w / 2, h * 0.42, ColorAlpha(color_white, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local nameY = h * 0.55
        for i, p in ipairs(participants) do
            if IsValid(p) then
                draw.SimpleText(p:Nick(), EPLIB and EPLIB.Fonts.Get(12, "Gotham Bold", true) or "DermaDefault", w / 2, nameY + (i - 1) * ss(22), ColorAlpha(colors.textLight, textAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end

        barProgress = Lerp(FrameTime() * 2, barProgress, math.Clamp((elapsed - 0.5) / (duration - 1.5), 0, 1))
        local barW = ss(400)
        local barH = ss(6)
        local barX = w / 2 - barW / 2
        local barY = h * 0.78
        draw.RoundedBox(3, barX, barY, barW, barH, ColorAlpha(colors.bgBar, textAlpha))
        draw.RoundedBox(3, barX, barY, barW * barProgress, barH, ColorAlpha(colors.accent, textAlpha))

        if elapsed >= duration then
            self:Remove()
        end
    end

    surface.PlaySound("lyg_complexe/opendoor.mp3")
end

-- ═══════════════════════════════════════════════════════════
-- Mission démarrée
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:JewelryStart", function()
    LYGComplexe.Jewelry.InMission = true
    LYGComplexe.Jewelry.StartTime = CurTime()
    notification.AddLegacy("Vous avez reçu un sac ! Allez braquer la bijouterie !", NOTIFY_GENERIC, 5)
end)

-- ═══════════════════════════════════════════════════════════
-- Fin de mission
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:JewelryEnd", function()
    local success = net.ReadBool()

    LYGComplexe.Jewelry.InMission = false
    LYGComplexe.Jewelry.StartTime = nil

    if success then
        notification.AddLegacy("Braquage bijouterie terminé !", NOTIFY_GENERIC, 5)
    else
        notification.AddLegacy("Braquage bijouterie échoué...", NOTIFY_ERROR, 5)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- HUD pendant la mission
-- ═══════════════════════════════════════════════════════════
hook.Add("PostDrawHUD", "LYGComplexe:JewelryHUD", function()
    if not LYGComplexe.Jewelry.InMission then return end

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local bags = lp:GetEPLibNWVar("bags", 0)
    local x = ScrW() / 2
    local y = ss(50)
    local w = ss(320)
    local h = ss(70)

    draw.RoundedBoxEx(8, x - w / 2, y, w, h, ColorAlpha(colors.bgDark, 210), false, false, true, true)
    draw.RoundedBoxEx(8, x - w / 2, y, w, ss(4), colors.accent, true, true, false, false)

    draw.SimpleText("BIJOUTERIE", EPLIB and EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefault", x, y + ss(18), colors.accent, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    local statusText
    if bags > 0 then
        statusText = "Sacs : " .. bags .. "  •  Ramenez au complexe"
    else
        statusText = "Récupérez les bijoux !"
    end

    draw.SimpleText(statusText, EPLIB and EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", x, y + ss(38), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    -- Timer + Multiplicateur
    if LYGComplexe.Jewelry.StartTime then
        local cfg = LYGComplexe.Config.Jewelry
        local elapsed = CurTime() - LYGComplexe.Jewelry.StartTime
        local duration = cfg.Duration or 900
        local grace = cfg.GraceDuration or 600
        local maxMul = cfg.MaxMultiplier or 2.0
        local minMul = cfg.MinMultiplier or 0.5

        -- Calcul du multiplicateur
        local multiplier
        if elapsed <= duration then
            local frac = elapsed / duration
            multiplier = maxMul + (1.0 - maxMul) * frac
        else
            local overtime = elapsed - duration
            local frac = math.min(overtime / grace, 1)
            multiplier = 1.0 + (minMul - 1.0) * frac
        end

        -- Couleur du multiplicateur : vert si > 1, orange si = 1, rouge si < 1
        local mulCol
        if multiplier > 1.05 then
            mulCol = colors.success
        elseif multiplier < 0.95 then
            mulCol = colors.danger
        else
            mulCol = colors.timer
        end

        local remaining = math.max(0, duration - elapsed)
        local mins = math.floor(remaining / 60)
        local secs = math.floor(remaining % 60)
        local timerText = string.format("%02d:%02d", mins, secs)
        local mulText = string.format("x%.2f", multiplier)

        if remaining > 0 then
            draw.SimpleText(timerText .. "  •  " .. mulText, EPLIB and EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", x, y + ss(58), mulCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        else
            draw.SimpleText("DÉPASSEMENT  •  " .. mulText, EPLIB and EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", x, y + ss(58), colors.danger, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end
end)
