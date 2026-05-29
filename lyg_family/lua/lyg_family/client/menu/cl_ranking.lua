--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/client/menu/cl_ranking.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:9: in function 'ClientFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:38: in main chunk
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


function LYGFM.CreateStats(contentArea)
    for k, v in pairs(contentArea:GetChildren()) do
        v:Remove()
    end

    local scrollPanel = vgui.Create("DScrollPanel", contentArea)
    scrollPanel:SetPos(0, 0)
    scrollPanel:SetSize(contentArea:GetWide() - ss(10), contentArea:GetTall())
    local container = vgui.Create("DPanel", scrollPanel:GetCanvas())
    container:SetWide(scrollPanel:GetWide())
    container:SetTall(ss(1))
    container.Paint = function() end

    local vbar = scrollPanel:GetVBar()
    vbar:SetWide(ss(10))
    function vbar:Paint(w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, Color(45, 45, 45, 150))
    end
    function vbar.btnUp:Paint(w, h) end
    function vbar.btnDown:Paint(w, h) end
    function vbar.btnGrip:Paint(w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, COLORS.primary or Color(207,119,47))
    end


    local container = vgui.Create("DPanel", scrollPanel)
    container:SetSize(scrollPanel:GetWide(), ss(800))
    container.Paint = function() end

    local loadingLabel = vgui.Create("DLabel", container)
    loadingLabel:SetPos(ss(50), ss(50))
    loadingLabel:SetSize(ss(300), ss(30))
    loadingLabel:SetText("Chargement du classement...")
    loadingLabel:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
    loadingLabel:SetTextColor(COLORS.text_secondary)

    LYGFM.fetchFamilies(function(data, err)
        if loadingLabel and IsValid(loadingLabel) then
            loadingLabel:Remove()
        end

        if err or not data then
            local errorLabel = vgui.Create("DLabel", container)
            errorLabel:SetPos(ss(50), ss(50))
            errorLabel:SetSize(ss(400), ss(30))
            errorLabel:SetText("Erreur: " .. (err or "Données non disponibles"))
            errorLabel:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
            errorLabel:SetTextColor(COLORS.danger)
            return
        end

        LYGFM.BuildStatsContent(container, data)
    end)
end

function LYGFM.BuildStatsContent(container, data)
    local yPos = ss(20)

    local headerCard = vgui.Create("DPanel", container)
    headerCard:SetPos(ss(20), yPos)
    headerCard:SetSize(container:GetWide() - ss(40), ss(80))
    headerCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(51, 51, 51, 197))
        
        local gradient = Material("vgui/gradient-u")

        EPLIB.UI.drawRoundedMaterial(0, 0, w, h, ss(6), gradient, Color(158, 158, 158, 12), w, h/2)
    end
    

    local headerTitle = vgui.Create("DLabel", headerCard)
    headerTitle:SetPos(ss(30), ss(25))
    headerTitle:SetSize(ss(400), ss(30))
    headerTitle:SetText("Classement des Familles")
    headerTitle:SetFont(EPLIB.Fonts.Get(12, "Gotham Bold", true))
    headerTitle:SetTextColor(COLORS.text_primary)

    yPos = yPos + ss(100)

    local families = data.families or data or {}
    
    if #families == 0 then
        local noDataLabel = vgui.Create("DLabel", container)
        noDataLabel:SetPos(ss(50), yPos)
        noDataLabel:SetSize(container:GetWide() - ss(100), ss(50))
        noDataLabel:SetText("Aucune famille trouvée")
        noDataLabel:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
        noDataLabel:SetTextColor(COLORS.text_secondary)
        noDataLabel:SetContentAlignment(5)
        return
    end

    table.sort(families, function(a, b)
        return (a.points or 0) > (b.points or 0)
    end)

    for i, family in ipairs(families) do
        if i <= 10 then
            local rankCard = vgui.Create("DPanel", container)
            rankCard:SetPos(ss(20), yPos)
            rankCard:SetSize(container:GetWide() - ss(40), ss(70))
            
            local bgColor = COLORS.card_bg
            if i == 1 then
                bgColor = Color(255, 217, 0, 50)
            elseif i == 2 then
                bgColor = Color(192, 192, 192, 50)
            elseif i == 3 then
                bgColor = Color(205, 127, 50, 50)
            end
            
            rankCard.Paint = function(s, w, h)
                draw.RoundedBox(ss(6), 0, 0, w, h, bgColor)
            end

            local rankIcon = vgui.Create("DPanel", rankCard)
            rankIcon:SetPos(ss(20), ss(15))
            rankIcon:SetSize(ss(40), ss(40))
            rankIcon.Paint = function(s, w, h)

                local rankText = tostring(i)
                if i == 1 then rankText = "1"
                elseif i == 2 then rankText = "2"
                elseif i == 3 then rankText = "3"
                end
                surface.SetDrawColor(color_white)
                -- LYGLIB.DrawMaterial(family.infra_img or "help-outline.png", 0, 0, w, h)
                EPLIB.UI.drawRoundedMaterial(0, 0, w, h, ss(6), LYGLIB.GetMaterial(family.infra_img or "help-outline.png") or Material("error"), color_white, w, h)
                
                draw.SimpleText(rankText, EPLIB.Fonts.Get(8, "Gotham Bold", true), w/2, h/2, COLORS.text_primary, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end

            local familyName = vgui.Create("DLabel", rankCard)
            familyName:SetPos(ss(80), ss(12))
            familyName:SetSize(ss(250), ss(25))
            familyName:SetText(family.name or "Famille " .. i)
            familyName:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
            familyName:SetTextColor(COLORS.text_primary)

            local familyLevel = vgui.Create("DLabel", rankCard)
            familyLevel:SetPos(ss(80), ss(38))
            familyLevel:SetSize(ss(200), ss(20))
            local fLvl = LYGFM.GetCachedLevel(family.id or "")
            local fLvlData = LYGFM.GetLevelData(fLvl)
            familyLevel:SetText((#family.members or 0) .. " membres - Niv." .. fLvl .. " " .. fLvlData.name)
            familyLevel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
            familyLevel:SetTextColor(fLvlData.color)

            local familyPoints = vgui.Create("DLabel", rankCard)
            familyPoints:SetPos(rankCard:GetWide() - ss(180), ss(22))
            familyPoints:SetSize(ss(150), ss(30))
            familyPoints:SetText((family.points * 100 or 0) .. " Points")
            familyPoints:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
            familyPoints:SetTextColor(color_white)
            familyPoints:SetContentAlignment(6)

            yPos = yPos + ss(80)
        end
    end

    container:SetTall(yPos + ss(50))
end