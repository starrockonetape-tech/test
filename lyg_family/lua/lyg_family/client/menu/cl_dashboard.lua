--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/client/menu/cl_dashboard.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:9: in function 'ClientFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:37: in main chunk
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
    info = Color(52, 152, 219)
}

function LYGFM.CreateDashboard(contentArea, familyId)
    
    for k, v in pairs(contentArea:GetChildren()) do
        v:Remove()
    end

    local scrollPanel = vgui.Create("DScrollPanel", contentArea)
    scrollPanel:SetSize(contentArea:GetWide(), contentArea:GetTall())
    scrollPanel:SetPos(0, 0)

    local container = vgui.Create("DPanel", scrollPanel)
    container:SetSize(scrollPanel:GetWide(), ss(1000))
    container.Paint = function() end

    local loadingLabel = vgui.Create("DLabel", container)
    loadingLabel:SetPos(ss(50), ss(50))
    loadingLabel:SetSize(ss(300), ss(30))
    loadingLabel:SetText("Chargement des données familiales...")
    loadingLabel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    loadingLabel:SetTextColor(COLORS.text_secondary)

    LYGFM.getFamilyDataById(familyId, function(familyData, err)
        if loadingLabel and IsValid(loadingLabel) then
            loadingLabel:Remove()
        end
        
        if familyData then
            PrintTable(familyData)
        end
        
        if err or not familyData then
            local errorLabel = vgui.Create("DLabel", container)
            errorLabel:SetPos(ss(50), ss(50))
            errorLabel:SetSize(ss(400), ss(30))
            errorLabel:SetText("Erreur: " .. (err or "Données non disponibles"))
            errorLabel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
            errorLabel:SetTextColor(COLORS.danger)
            
            local debugLabel = vgui.Create("DLabel", container)
            debugLabel:SetPos(ss(50), ss(80))
            debugLabel:SetSize(ss(600), ss(200))
            debugLabel:SetText("Famille cherchée: '" .. tostring(familyId) .. "'")
            debugLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
            debugLabel:SetTextColor(COLORS.text_secondary)
            
            LYGFM.fetchFamilies(function(data)
                if data then
                    local families = data.families or data
                    local debugText = "Familles disponibles:\n"
                    for i, fam in ipairs(families) do
                        debugText = debugText .. i .. ". ID: '" .. tostring(fam.id) .. "' - Nom: '" .. tostring(fam.name) .. "'\n"
                    end
                    debugLabel:SetText(debugText)
                    
                    if #families > 0 then
                        local testLabel = vgui.Create("DLabel", container)
                        testLabel:SetPos(ss(50), ss(300))
                        testLabel:SetSize(ss(400), ss(30))
                        testLabel:SetText("Affichage de la première famille...")
                        testLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
                        testLabel:SetTextColor(COLORS.warning)
                        
                        timer.Simple(2, function()
                            if IsValid(container) then
                                LYGFM.BuildDashboardContent(container, families[1])
                            end
                        end)
                    end
                end
            end)
            return
        end

        LYGFM.BuildDashboardContent(container, familyData)
    end)
end

function LYGFM.BuildDashboardContent(container, data)
    local yPos = ss(20)

    local headerCard = vgui.Create("DPanel", container)
    headerCard:SetPos(ss(20), yPos)
    headerCard:SetSize(container:GetWide() - ss(40), ss(120))
    headerCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(51, 51, 51, 197))
        
        local gradient = Material("vgui/gradient-u")

        EPLIB.UI.drawRoundedMaterial(0, 0, w, h, ss(6), gradient, Color(158, 158, 158, 12), w, h/2)
    end

    local familyIcon = vgui.Create("DPanel", headerCard)
    familyIcon:SetPos(ss(30), ss(30))
    familyIcon:SetSize(ss(60), ss(60))
    familyIcon.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, COLORS.secondary)
        
        surface.SetDrawColor(255, 255, 255, 255)
        LYGLIB.DrawMaterial(data.infra_img, 0, 0, w, h)
    end

    local familyName = vgui.Create("DLabel", headerCard)
    familyName:SetPos(ss(110), ss(25))
    familyName:SetSize(ss(400), ss(35))
    familyName:SetText(data.name or "Famille Inconnue")
    familyName:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
    familyName:SetTextColor(COLORS.text_primary)

    local familyDesc = vgui.Create("DLabel", headerCard)
    familyDesc:SetPos(ss(110), ss(65))
    familyDesc:SetSize(ss(400), ss(25))
    local membersCount = data.members and #data.members or 0
    local familyLevel = LYGFM.GetCachedLevel(data.id or "")
    local levelData = LYGFM.GetLevelData(familyLevel)
    familyDesc:SetText(string.format("%.2f points - %d membres - Niv.%d %s", data.points * 100 or 0, membersCount, familyLevel, levelData.name))
    familyDesc:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    familyDesc:SetTextColor(Color(255, 255, 255, 200))

    local levelBadge = vgui.Create("DPanel", headerCard)
    levelBadge:SetPos(headerCard:GetWide() - ss(160), ss(35))
    levelBadge:SetSize(ss(140), ss(50))
    levelBadge.Paint = function(s, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, Color(levelData.color.r, levelData.color.g, levelData.color.b, 80))
        draw.SimpleText("Niveau " .. familyLevel, EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, ss(8), levelData.color, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        draw.SimpleText(levelData.name, EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, ss(30), Color(255, 255, 255, 180), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    end

    yPos = yPos + ss(140)

    local membersCount = data.members and #data.members or 0
    local bossCount = 0
    local membersByClass = {0, 0, 0, 0}
    
    if data.members then
        for _, member in ipairs(data.members) do
            local class = member.class or 4
            if class >= 1 and class <= 4 then
                membersByClass[class] = membersByClass[class] + 1
                if class == 1 then bossCount = bossCount + 1 end
            end
        end
    end

    local statsCards = {
        {title = "Total Membres", value = tostring(membersCount), icon = "people.png", color = COLORS.info},
        {title = "Membre en ligne", value = tostring((function()
            if not data.members then return 0 end
            local sameJobCount = 0
            local localPlyJob = LocalPlayer():getJobTable()
            if not localPlyJob then return 0 end
            for _, member in ipairs(data.members) do
            if member.steamid then
                local ply = player.GetBySteamID64(member.steamid)
                if IsValid(ply) and ply:getJobTable() and ply:getJobTable().command == localPlyJob.command then
                sameJobCount = sameJobCount + 1
                end
            end
            end
            return sameJobCount
        end)()), icon = "accessibility.png", color = COLORS.warning},
        {title = "Points Classement", value = string.format("%.1f", data.points * 100 or 0), icon = "albums.png", color = COLORS.success},
        {title = "Argent Familial", value = "€" .. string.Comma(data.money or 0), icon = "cash.png", color = COLORS.secondary},
    }

    local cardWidth = (container:GetWide() - ss(80)) / 4
    for i, stat in ipairs(statsCards) do
        local card = vgui.Create("DPanel", container)
        card:SetPos(ss(20) + (i-1) * (cardWidth + ss(15)), yPos)
        card:SetSize(cardWidth - ss(5), ss(120))
        card.Paint = function(s, w, h)
            draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card_bg)
            draw.RoundedBox(ss(8), 0, h-ss(4), w, ss(4), stat.color)
        end

        local iconPanel = vgui.Create("DPanel", card)
        iconPanel:SetPos((card:GetWide() - ss(24)) / 2, ss(15))
        iconPanel:SetSize(ss(24), ss(24))
        iconPanel.Paint = function(s, w, h)
            surface.SetDrawColor(255, 255, 255, 200)
            LYGLIB.DrawMaterial(stat.icon, 0, 0, w, h)
        end

        local valueLabel = vgui.Create("DLabel", card)
        valueLabel:SetPos(0, ss(50))
        valueLabel:SetSize(card:GetWide(), ss(25))
        valueLabel:SetText(stat.value)
        valueLabel:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
        valueLabel:SetTextColor(COLORS.text_primary)
        valueLabel:SetContentAlignment(5)

        local titleLabel = vgui.Create("DLabel", card)
        titleLabel:SetPos(0, ss(80))
        titleLabel:SetSize(card:GetWide(), ss(20))
        titleLabel:SetText(stat.title)
        titleLabel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
        titleLabel:SetTextColor(COLORS.text_secondary)
        titleLabel:SetContentAlignment(5)
    end

    yPos = yPos + ss(140)

    local activityCard = vgui.Create("DPanel", container)
    activityCard:SetPos(ss(20), yPos)
    activityCard:SetSize((container:GetWide() - ss(60)) / 2, ss(200))
    activityCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card_bg)
    end

    local activityIconPanel = vgui.Create("DPanel", activityCard)
    activityIconPanel:SetPos(ss(20), ss(15))
    activityIconPanel:SetSize(ss(20), ss(20))
    activityIconPanel.Paint = function(s, w, h)
        surface.SetDrawColor(255, 255, 255, 200)
        LYGLIB.DrawMaterial("cube.png", 0, 0, w, h)
    end

    local activityTitle = vgui.Create("DLabel", activityCard)
    activityTitle:SetPos(ss(50), ss(15))
    activityTitle:SetSize(ss(150), ss(25))
    activityTitle:SetText("Activité Récente")
    activityTitle:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    activityTitle:SetTextColor(COLORS.text_primary)

    local activities = {
        string.format("%.2f points au classement", data.points * 100 or 0),
        string.format("%d membres actifs", membersCount),
        string.format("%s dans le coffre", string.Comma(data.money or 0)),
        "Derniere activite: " .. (data.lastchange or "Inconnue"),
        string.format("%d chef(s) dans la famille", bossCount)
    }

    for i, activity in ipairs(activities) do
        if i <= 5 then
            local activityItem = vgui.Create("DLabel", activityCard)
            activityItem:SetPos(ss(20), ss(45) + (i-1) * ss(25))
            activityItem:SetSize(activityCard:GetWide() - ss(40), ss(20))
            activityItem:SetText("• " .. activity)
            activityItem:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
            activityItem:SetTextColor(COLORS.text_secondary)
        end
    end

    local membersCard = vgui.Create("DPanel", container)
    membersCard:SetPos(ss(40) + (container:GetWide() - ss(60)) / 2, yPos)
    membersCard:SetSize((container:GetWide() - ss(60)) / 2, ss(200))
    membersCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card_bg)
    end

    local membersIconPanel = vgui.Create("DPanel", membersCard)
    membersIconPanel:SetPos(ss(20), ss(15))
    membersIconPanel:SetSize(ss(20), ss(20))
    membersIconPanel.Paint = function(s, w, h)
        surface.SetDrawColor(255, 255, 255, 200)
        LYGLIB.DrawMaterial("person.png", 0, 0, w, h)
    end

    local membersTitle = vgui.Create("DLabel", membersCard)
    membersTitle:SetPos(ss(50), ss(15))
    membersTitle:SetSize(ss(150), ss(25))
    membersTitle:SetText("Membres en ligne")
    membersTitle:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    membersTitle:SetTextColor(COLORS.text_primary)

    local classNames = {
        [1] = "Chef",
        [2] = "Classe 1", 
        [3] = "Classe 2",
        [4] = "Membre"
    }

    local sortedMembers = {}
    if data.members then
        for i, member in ipairs(data.members) do
            table.insert(sortedMembers, member)
        end
        
        table.sort(sortedMembers, function(a, b)
            return (a.class or 4) < (b.class or 4)
        end)
    else
        -- no debug
    end

        local visibleIndex = 0
        for i, member in ipairs(sortedMembers) do
            local playerName = "Inconnu"
            if member.steamid then
                local ply = player.GetBySteamID64(member.steamid)
                if IsValid(ply) then
                    playerName = ply:Name()
                else
                    continue 
                end
            end
            
            visibleIndex = visibleIndex + 1
            if visibleIndex <= 16 then
                local memberItem = vgui.Create("DPanel", membersCard)
                memberItem:SetPos(ss(15), ss(45) + (visibleIndex-1) * ss(25))
                memberItem:SetSize(membersCard:GetWide() - ss(30), ss(20))
                memberItem.Paint = function(s, w, h)
                    if member.class == 1 then
                        draw.RoundedBox(ss(4), 0, 0, w, h, Color(255, 215, 0, 50))
                    elseif member.class == 2 then
                        draw.RoundedBox(ss(4), 0, 0, w, h, Color(192, 192, 192, 30))
                    end
                end

                local memberName = vgui.Create("DLabel", memberItem)
                memberName:SetPos(ss(5), 0)
                memberName:SetSize(ss(200), ss(20))
                memberName:SetText(playerName)
                memberName:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
                memberName:SetTextColor(COLORS.text_primary)

                local memberRank = vgui.Create("DLabel", memberItem)
                memberRank:SetPos(memberItem:GetWide() - ss(80), 0)
                memberRank:SetSize(ss(75), ss(20))
                memberRank:SetText(classNames[member.class] or "Membre")
                memberRank:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
                memberRank:SetTextColor(COLORS.text_secondary)
                memberRank:SetContentAlignment(6)
            end
        end

    container:SetTall(yPos + ss(220))

    local levelInfoCard = vgui.Create("DPanel", container)
    levelInfoCard:SetPos(ss(20), yPos + ss(220))
    levelInfoCard:SetSize(container:GetWide() - ss(40), ss(200))
    levelInfoCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card_bg)
    end

    local levelInfoTitle = vgui.Create("DLabel", levelInfoCard)
    levelInfoTitle:SetPos(ss(20), ss(10))
    levelInfoTitle:SetSize(ss(300), ss(25))
    levelInfoTitle:SetText("Bonus de Niveau")
    levelInfoTitle:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    levelInfoTitle:SetTextColor(COLORS.text_primary)

    local bonuses = {
        {lvl = 2, text = "Niv.2 - Famille organisee: -10% cout spawn", color = Color(76, 175, 80)},
        {lvl = 3, text = "Niv.3 - Gang influent: -20% cout spawn", color = Color(33, 150, 243)},
        {lvl = 4, text = "Niv.4 - Organisation criminelle: -40% cout spawn + Guerres", color = Color(156, 39, 176)},
        {lvl = 5, text = "Niv.5 - Cartel majeur: Spawn gratuit 1x/heure", color = Color(244, 67, 54)},
    }
    for i, b in ipairs(bonuses) do
        local bLabel = vgui.Create("DLabel", levelInfoCard)
        bLabel:SetPos(ss(20), ss(35) + (i - 1) * ss(25))
        bLabel:SetSize(ss(500), ss(22))
        local prefix = (familyLevel >= b.lvl) and "[ACTIF] " or ""
        bLabel:SetText(prefix .. b.text)
        bLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
        bLabel:SetTextColor((familyLevel >= b.lvl) and b.color or Color(100, 100, 100))
    end

    local spawnCost = LYGFM.GetSpawnCost(familyLevel)
    local costLabel = vgui.Create("DLabel", levelInfoCard)
    costLabel:SetPos(ss(20), ss(145))
    costLabel:SetSize(ss(400), ss(25))
    costLabel:SetText("Cout de spawn actuel: " .. string.Comma(spawnCost) .. " (base: 150,000)")
    costLabel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    costLabel:SetTextColor(COLORS.warning)

    container:SetTall(yPos + ss(440))
end

