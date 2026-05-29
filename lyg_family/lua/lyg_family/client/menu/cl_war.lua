--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/client/menu/cl_war.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:9: in function 'ClientFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:41: in main chunk
]]

local COLORS = {
    primary = EPLIB.Colors.Get("orange"),
    secondary = Color(207, 119, 47),
    background = Color(45, 45, 45),
    card_bg = Color(36, 36, 40),
    text_primary = Color(240, 240, 240),
    text_secondary = Color(180, 180, 180),
    success = Color(46, 204, 113),
    warning = Color(241, 196, 15),
    danger = Color(231, 76, 60),
    info = Color(52, 152, 219),
    input_bg = Color(50, 50, 55),
    button_bg = Color(70, 70, 75),
    button_hover = Color(80, 80, 85)
}

LYGFM.WarData = LYGFM.WarData or nil

net.Receive("LYGFM:WarStart", function()
    local f1 = net.ReadString()
    local f2 = net.ReadString()
    local duration = net.ReadUInt(16)
    LYGFM.WarData = {
        family1 = f1,
        family2 = f2,
        score1 = 0,
        score2 = 0,
        remaining = duration,
        startedAt = CurTime(),
        duration = duration,
    }
    chat.AddText(Color(255, 80, 80), "[GUERRE] ", Color(255, 255, 255), "La guerre entre ", Color(255, 200, 50), f1, Color(255, 255, 255), " et ", Color(255, 200, 50), f2, Color(255, 255, 255), " a commence!")
end)

net.Receive("LYGFM:WarUpdate", function()
    if not LYGFM.WarData then return end
    LYGFM.WarData.score1 = net.ReadUInt(16)
    LYGFM.WarData.score2 = net.ReadUInt(16)
    LYGFM.WarData.remaining = net.ReadUInt(16)
    LYGFM.WarData.startedAt = CurTime()
end)

net.Receive("LYGFM:SyncWar", function()
    local f1 = net.ReadString()
    local f2 = net.ReadString()
    local s1 = net.ReadUInt(16)
    local s2 = net.ReadUInt(16)
    local remaining = net.ReadUInt(16)
    if remaining <= 0 then
        LYGFM.WarData = nil
        return
    end
    LYGFM.WarData = {
        family1 = f1,
        family2 = f2,
        score1 = s1,
        score2 = s2,
        remaining = remaining,
        startedAt = CurTime(),
        duration = remaining,
    }
end)

net.Receive("LYGFM:WarEnd", function()
    local winner = net.ReadString()
    local f1 = net.ReadString()
    local f2 = net.ReadString()
    local s1 = net.ReadUInt(16)
    local s2 = net.ReadUInt(16)
    LYGFM.WarData = nil
    if winner == "draw" then
        chat.AddText(Color(255, 200, 50), "[GUERRE] ", Color(255, 255, 255), "La guerre entre ", Color(255, 200, 50), f1, Color(255, 255, 255), " et ", Color(255, 200, 50), f2, Color(255, 255, 255), " est un match nul! (", tostring(s1), " - ", tostring(s2), ")")
    else
        local loser = (winner == f1) and f2 or f1
        chat.AddText(Color(255, 80, 80), "[GUERRE] ", Color(255, 200, 50), winner, Color(255, 255, 255), " a remporte la guerre contre ", Color(255, 200, 50), loser, Color(255, 255, 255), "! (", tostring(s1), " - ", tostring(s2), ")")
    end
end)

net.Receive("LYGFM:WarRequest", function()
    local fromFamily = net.ReadString()
    local fromPlayer = net.ReadString()
    LYGFM.ShowWarRequest(fromFamily, fromPlayer)
end)

net.Receive("LYGFM:WarDeny", function()
    chat.AddText(Color(255, 80, 80), "[GUERRE] ", Color(255, 255, 255), "Votre demande de guerre a ete refusee.")
end)

function LYGFM.ShowWarRequest(fromFamily, fromPlayer)
    if IsValid(LYGFM.WarRequestFrame) then LYGFM.WarRequestFrame:Remove() end

    local frame = vgui.Create("DPanel")
    frame:SetSize(ss(350), ss(160))
    frame:Center()
    frame:MakePopup()
    frame.Paint = function(s, w, h)
        draw.RoundedBox(ss(10), 0, 0, w, h, Color(30, 30, 35, 250))
        draw.RoundedBox(ss(10), 0, 0, w, ss(4), Color(244, 67, 54))
    end
    LYGFM.WarRequestFrame = frame

    local title = vgui.Create("DLabel", frame)
    title:SetPos(ss(20), ss(15))
    title:SetSize(ss(310), ss(25))
    title:SetText("DECLARATION DE GUERRE")
    title:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
    title:SetTextColor(Color(244, 67, 54))

    local desc = vgui.Create("DLabel", frame)
    desc:SetPos(ss(20), ss(45))
    desc:SetSize(ss(310), ss(40))
    desc:SetText(fromPlayer .. " (" .. fromFamily .. ") vous declare la guerre!\n5% des points de classement en jeu.")
    desc:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    desc:SetTextColor(COLORS.text_secondary)
    desc:SetWrap(true)

    local acceptBtn = vgui.Create("DButton", frame)
    acceptBtn:SetPos(ss(20), ss(105))
    acceptBtn:SetSize(ss(140), ss(40))
    acceptBtn:SetText("Accepter")
    acceptBtn:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    acceptBtn:SetTextColor(Color(255, 255, 255))
    acceptBtn.Paint = function(s, w, h)
        local bg = s:IsHovered() and Color(56, 224, 123) or COLORS.success
        draw.RoundedBox(ss(6), 0, 0, w, h, bg)
    end
    acceptBtn.DoClick = function()
        net.Start("LYGFM:AcceptWar")
        net.SendToServer()
        frame:Remove()
    end

    local declineBtn = vgui.Create("DButton", frame)
    declineBtn:SetPos(ss(180), ss(105))
    declineBtn:SetSize(ss(140), ss(40))
    declineBtn:SetText("Refuser")
    declineBtn:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    declineBtn:SetTextColor(Color(255, 255, 255))
    declineBtn.Paint = function(s, w, h)
        local bg = s:IsHovered() and Color(251, 96, 80) or COLORS.danger
        draw.RoundedBox(ss(6), 0, 0, w, h, bg)
    end
    declineBtn.DoClick = function()
        net.Start("LYGFM:DeclineWar")
        net.SendToServer()
        frame:Remove()
    end

    timer.Simple(60, function()
        if IsValid(frame) then frame:Remove() end
    end)
end

hook.Add("HUDPaint", "LYGFM::WarHUD", function()
    if not LYGFM.WarData then return end
    local w = LYGFM.WarData
    local elapsed = CurTime() - w.startedAt
    local remaining = math.max(0, w.remaining - elapsed)
    if remaining <= 0 then return end

    local myFamily = LYGFM.getFamilyId(LocalPlayer())
    if myFamily ~= w.family1 and myFamily ~= w.family2 then return end

    local barW = ss(500)
    local barH = ss(35)
    local barX = (ScrW() - barW) / 2
    local barY = ss(15)
    local totalScore = w.score1 + w.score2
    local ratio = totalScore > 0 and (w.score1 / totalScore) or 0.5

    draw.RoundedBox(ss(6), barX - ss(2), barY - ss(2), barW + ss(4), barH + ss(4), Color(0, 0, 0, 200))
    draw.RoundedBox(ss(4), barX, barY, barW, barH, Color(40, 40, 45))

    local f1Width = math.Clamp(ratio, 0.05, 0.95) * barW
    draw.RoundedBoxEx(ss(4), barX, barY, f1Width, barH, Color(76, 175, 80, 200), true, false, true, false)
    draw.RoundedBoxEx(ss(4), barX + f1Width, barY, barW - f1Width, barH, Color(244, 67, 54, 200), false, true, false, true)

    draw.SimpleText(w.family1 .. " [" .. w.score1 .. "]", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), barX + ss(10), barY + barH / 2, Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    draw.SimpleText("[" .. w.score2 .. "] " .. w.family2, EPLIB.Fonts.Get(5.5, "Gotham Bold", true), barX + barW - ss(10), barY + barH / 2, Color(255, 255, 255), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

    local minutes = math.floor(remaining / 60)
    local seconds = math.floor(remaining % 60)
    local timeStr = string.format("%02d:%02d", minutes, seconds)
    draw.SimpleText(timeStr, EPLIB.Fonts.Get(6, "Gotham Bold", true), ScrW() / 2, barY + barH / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    draw.SimpleText("GUERRE DE FAMILLE", EPLIB.Fonts.Get(5, "Gotham Bold", true), ScrW() / 2, barY + barH + ss(5), Color(255, 80, 80, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end)

hook.Add("InitPostEntity", "LYGFM::RequestWar", function()
    timer.Simple(5, function()
        net.Start("LYGFM:RequestWar")
        net.SendToServer()
    end)
end)

function LYGFM.CreateWar(contentArea)
    for k, v in pairs(contentArea:GetChildren()) do
        v:Remove()
    end

    local scrollPanel = vgui.Create("DScrollPanel", contentArea)
    scrollPanel:SetSize(contentArea:GetWide(), contentArea:GetTall())
    scrollPanel:SetPos(0, 0)

    local container = vgui.Create("DPanel", scrollPanel)
    container:SetSize(scrollPanel:GetWide(), ss(800))
    container.Paint = function() end

    local yPos = ss(20)

    local headerCard = vgui.Create("DPanel", container)
    headerCard:SetPos(ss(20), yPos)
    headerCard:SetSize(container:GetWide() - ss(40), ss(120))
    headerCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(51, 51, 51, 197))
        local gradient = Material("vgui/gradient-u")
        EPLIB.UI.drawRoundedMaterial(0, 0, w, h, ss(6), gradient, Color(158, 158, 158, 12), w, h / 2)
    end

    local warIcon = vgui.Create("DPanel", headerCard)
    warIcon:SetPos(ss(30), ss(30))
    warIcon:SetSize(ss(60), ss(60))
    warIcon.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(244, 67, 54))
        surface.SetDrawColor(255, 255, 255, 200)
        LYGLIB.DrawMaterial("flame.png", ss(10), ss(10), ss(40), ss(40))
    end

    local warTitle = vgui.Create("DLabel", headerCard)
    warTitle:SetPos(ss(110), ss(25))
    warTitle:SetSize(ss(400), ss(35))
    warTitle:SetText("Guerre de Famille")
    warTitle:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
    warTitle:SetTextColor(COLORS.text_primary)

    local warDesc = vgui.Create("DLabel", headerCard)
    warDesc:SetPos(ss(110), ss(65))
    warDesc:SetSize(ss(500), ss(25))
    warDesc:SetText("Declarez la guerre a une autre famille - 5% des points en jeu - Niveau 4 requis")
    warDesc:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    warDesc:SetTextColor(Color(255, 255, 255, 200))

    yPos = yPos + ss(140)

    if LYGFM.WarData then
        local w = LYGFM.WarData
        local activeCard = vgui.Create("DPanel", container)
        activeCard:SetPos(ss(20), yPos)
        activeCard:SetSize(container:GetWide() - ss(40), ss(180))
        activeCard.Paint = function(s, cw, h)
            draw.RoundedBox(ss(8), 0, 0, cw, h, COLORS.card_bg)
            draw.RoundedBox(ss(8), 0, 0, cw, ss(4), Color(244, 67, 54))
        end

        local activeTitle = vgui.Create("DLabel", activeCard)
        activeTitle:SetPos(ss(20), ss(15))
        activeTitle:SetSize(ss(400), ss(25))
        activeTitle:SetText("GUERRE EN COURS")
        activeTitle:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
        activeTitle:SetTextColor(Color(244, 67, 54))

        local vsLabel = vgui.Create("DLabel", activeCard)
        vsLabel:SetPos(ss(20), ss(50))
        vsLabel:SetSize(ss(500), ss(30))
        vsLabel:SetText(w.family1 .. "  VS  " .. w.family2)
        vsLabel:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
        vsLabel:SetTextColor(COLORS.text_primary)

        local scoreLabel = vgui.Create("DLabel", activeCard)
        scoreLabel:SetPos(ss(20), ss(90))
        scoreLabel:SetSize(ss(400), ss(25))
        scoreLabel:SetText("Score: " .. w.score1 .. " - " .. w.score2)
        scoreLabel:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
        scoreLabel:SetTextColor(COLORS.warning)

        local elapsed = CurTime() - w.startedAt
        local remaining = math.max(0, w.remaining - elapsed)
        local minutes = math.floor(remaining / 60)
        local seconds = math.floor(remaining % 60)

        local timeLabel = vgui.Create("DLabel", activeCard)
        timeLabel:SetPos(ss(20), ss(125))
        timeLabel:SetSize(ss(400), ss(25))
        timeLabel:SetText("Temps restant: " .. string.format("%02d:%02d", minutes, seconds))
        timeLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
        timeLabel:SetTextColor(COLORS.text_secondary)

        container:SetTall(yPos + ss(200))
        return
    end

    local rulesCard = vgui.Create("DPanel", container)
    rulesCard:SetPos(ss(20), yPos)
    rulesCard:SetSize(container:GetWide() - ss(40), ss(150))
    rulesCard.Paint = function(s, cw, h)
        draw.RoundedBox(ss(8), 0, 0, cw, h, COLORS.card_bg)
    end

    local rulesTitle = vgui.Create("DLabel", rulesCard)
    rulesTitle:SetPos(ss(20), ss(10))
    rulesTitle:SetSize(ss(300), ss(25))
    rulesTitle:SetText("Regles de guerre")
    rulesTitle:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    rulesTitle:SetTextColor(COLORS.text_primary)

    local rules = {
        "Duree: 1 heure",
        "5% des points de classement en jeu",
        "Chaque mort adverse = +1 point",
        "La famille avec le plus de kills gagne",
        "Maximum 1 guerre par jour",
        "Niveau 4 minimum requis",
    }

    for i, rule in ipairs(rules) do
        local ruleLabel = vgui.Create("DLabel", rulesCard)
        ruleLabel:SetPos(ss(20), ss(30) + (i - 1) * ss(18))
        ruleLabel:SetSize(ss(500), ss(18))
        ruleLabel:SetText("• " .. rule)
        ruleLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
        ruleLabel:SetTextColor(COLORS.text_secondary)
    end

    yPos = yPos + ss(170)

    local declareCard = vgui.Create("DPanel", container)
    declareCard:SetPos(ss(20), yPos)
    declareCard:SetSize(container:GetWide() - ss(40), ss(230))
    declareCard.Paint = function(s, cw, h)
        draw.RoundedBox(ss(8), 0, 0, cw, h, COLORS.card_bg)
    end

    local declareTitle = vgui.Create("DLabel", declareCard)
    declareTitle:SetPos(ss(20), ss(15))
    declareTitle:SetSize(ss(300), ss(25))
    declareTitle:SetText("Declarer la guerre")
    declareTitle:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    declareTitle:SetTextColor(COLORS.text_primary)

    local selectLabel = vgui.Create("DLabel", declareCard)
    selectLabel:SetPos(ss(20), ss(45))
    selectLabel:SetSize(ss(300), ss(20))
    selectLabel:SetText("Selectionnez une famille cible:")
    selectLabel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    selectLabel:SetTextColor(COLORS.text_secondary)

    local selectedTarget = nil

    local listContainer = vgui.Create("DScrollPanel", declareCard)
    listContainer:SetPos(ss(20), ss(70))
    listContainer:SetSize(declareCard:GetWide() - ss(40), ss(110))

    local loadingLabel = vgui.Create("DLabel", listContainer)
    loadingLabel:SetPos(0, 0)
    loadingLabel:SetSize(ss(300), ss(20))
    loadingLabel:SetText("Chargement...")
    loadingLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
    loadingLabel:SetTextColor(COLORS.text_secondary)

    local declareBtn = vgui.Create("DButton", declareCard)
    declareBtn:SetPos(ss(20), ss(178))
    declareBtn:SetSize(ss(200), ss(35))
    declareBtn:SetText("Declarer la guerre")
    declareBtn:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    declareBtn:SetTextColor(Color(255, 255, 255))
    declareBtn.Paint = function(s, bw, h)
        local bg = s:IsHovered() and Color(255, 90, 70) or Color(244, 67, 54)
        if not selectedTarget then bg = Color(80, 80, 80) end
        draw.RoundedBox(ss(6), 0, 0, bw, h, bg)
    end
    declareBtn.DoClick = function()
        if not selectedTarget then
            LYGFM.ShowNotification("Erreur", "Selectionnez une famille cible.", COLORS.danger)
            return
        end
        net.Start("LYGFM:DeclareWar")
        net.WriteString(selectedTarget)
        net.SendToServer()
        LYGFM.ShowNotification("Guerre", "Demande de guerre envoyee!", COLORS.warning)
    end

    LYGFM.fetchFamilies(function(data, err)
        if IsValid(loadingLabel) then loadingLabel:Remove() end
        if err or not data then return end
        local allFamilies = data.families or data or {}
        local myFamily = LYGFM.getFamilyId(LocalPlayer())
        local xOff = 0
        local yOff = 0
        local btnW = ss(180)
        local maxPerRow = math.floor((listContainer:GetWide()) / (btnW + ss(10)))
        local idx = 0
        for _, fam in ipairs(allFamilies) do
            if tostring(fam.id) == tostring(myFamily) then continue end
            local col = idx % maxPerRow
            local row = math.floor(idx / maxPerRow)
            local famBtn = vgui.Create("DButton", listContainer)
            famBtn:SetPos(col * (btnW + ss(10)), row * ss(35))
            famBtn:SetSize(btnW, ss(30))
            famBtn:SetText(fam.name or fam.id)
            famBtn:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
            famBtn:SetTextColor(COLORS.text_primary)
            famBtn._famId = fam.id
            famBtn._selected = false
            famBtn.Paint = function(s, bw, h)
                local bg = COLORS.button_bg
                if s._selected then bg = Color(244, 67, 54, 150) end
                if s:IsHovered() and not s._selected then bg = COLORS.button_hover end
                draw.RoundedBox(ss(4), 0, 0, bw, h, bg)
            end
            famBtn.DoClick = function()
                for _, child in ipairs(listContainer:GetCanvas():GetChildren()) do
                    if child._selected ~= nil then child._selected = false end
                end
                famBtn._selected = true
                selectedTarget = fam.id
            end
            idx = idx + 1
        end
    end)

    container:SetTall(yPos + ss(220))
end
