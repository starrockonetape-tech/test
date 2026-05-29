--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/client/menu/cl_core.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:9: in function 'ClientFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:35: in main chunk
]]

LYGFM.Frame = LYGFM.Frame or nil

local COLORS = {
    content_bg = Color(45, 45, 45),
    sidebar_bg = Color(25, 25, 30, 240),
    category_text = Color(255, 255, 255, 180),
    bigicon_bg = EPLIB.Colors.Get("orange"),
    title_text = Color(240, 240, 240),
    desc_text = Color(180, 180, 180),
    category_label = Color(255, 255, 255, 180),
    nav_default = Color(40, 40, 45, 100),
    nav_hover = Color(50, 50, 55, 120),
    nav_active = Color(126, 84, 45, 150),
    icon_bg = Color(60, 60, 70, 150),
    name_text = Color(230, 230, 230),
    desc_label = Color(160, 160, 160),
}

function LYGFM.OpenMenu()
    if IsValid(LYGFM.Frame) then 
        LYGFM.Frame:Remove() 
    end
    LYGFM.Frame = vgui.Create("LYG:Panel")
    LYGFM.Frame:SetHeader("Gestion Familles")
    LYGFM.Frame:SetFrameSize(1500, 900)

    local contentArea = vgui.Create("DPanel", LYGFM.Frame)
    contentArea:SetSize(LYGFM.Frame:GetWide() - ss(300), LYGFM.Frame:GetTall() - ss(50))
    contentArea:SetPos(ss(300), ss(40))
    contentArea.Paint = function(s, w, h)
        draw.RoundedBox(0, 0, 0, w, h, COLORS.content_bg)
    end

    local leftbar = vgui.Create("DPanel", LYGFM.Frame)
    leftbar:SetSize(ss(300), LYGFM.Frame:GetTall() - ss(50))
    leftbar:SetPos(ss(0), ss(40))
    leftbar.Paint = function(s, w, h)
        draw.RoundedBox(0, 0, 0, w, h, COLORS.sidebar_bg)
    end

    local navScroll = vgui.Create("DScrollPanel", leftbar)
    navScroll:SetSize(leftbar:GetWide(), leftbar:GetTall())
    navScroll:SetPos(0, 0)
    
    local navContainer = vgui.Create("DPanel", navScroll)
    navContainer:SetSize(navScroll:GetWide(), navScroll:GetTall())
    navContainer.Paint = function() end

    local yPos = ss(10)

    local familyName = vgui.Create("DLabel", navContainer)
    familyName:SetPos(ss(15), yPos)
    familyName:SetSize(navContainer:GetWide() - ss(30), ss(20))
    familyName:SetText(team.GetName(LocalPlayer():Team()) or LYGFM.getFamilyId(LocalPlayer()) or "Aucune famille")
    familyName:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true) or "DermaDefaultBold")
    familyName:SetTextColor(COLORS.category_text)
    yPos = yPos + ss(25)

    local navItems = {
        {
            id = "dashboard",
            category = "gestion",
            name = "Tableau de bord",
            description = "Vue d'ensemble des familles",
            icon = "woman-sharp.png",
            bigIcon = "woman-sharp.png"
        },
        {
            id = "stats",
            category = "stats",
            name = "Classement",
            description = "Statistiques et rankings",
            icon = "medal.png",
            bigIcon = "medal.png"
        },
        {
            id = "banque",
            category = "Familles",
            name = "Banque",
            description = "Ajouter des fonds dans votre banque",
            icon = "cash.png",
            bigIcon = "cash.png"
        },
        {
            id = "logs",
            category = "Familles",
            name = "Logs",
            description = "Consulter les logs de la banque",
            icon = "book.png",
            bigIcon = "book.png"
        },
        {
            id = "guerre",
            category = "Familles",
            name = "Guerre",
            description = "Declarer la guerre a une famille",
            icon = "flame.png",
            bigIcon = "flame.png"
        }
    }

    local function SetActiveContent(item)
        for k, v in pairs(contentArea:GetChildren()) do
            v:Remove()
        end

        local banner = vgui.Create("DPanel", contentArea)
        banner:SetSize(contentArea:GetWide() - ss(40), ss(87))
        banner:SetPos(ss(20), ss(20))

        banner.Paint = function(s, w, h)
            draw.RoundedBox(6, 0, 0, w, h, Color(88, 67, 50, 93))
        end
        
        local bigIcon = vgui.Create("DPanel", contentArea)
        bigIcon:SetSize(ss(64), ss(64))
        bigIcon:SetPos(ss(30), ss(30))
        bigIcon.Paint = function(s, w, h)
            draw.RoundedBox(ss(6), 0, 0, w, h, COLORS.bigicon_bg)
            surface.SetDrawColor(255, 255, 255, 200)
            LYGLIB.DrawMaterial(item.bigIcon, ss(10), ss(10), ss(44), ss(44))
        end

        local title = vgui.Create("DLabel", contentArea)
        title:SetPos(ss(110), ss(36))
        title:SetSize(contentArea:GetWide() - ss(140), ss(28))
        title:SetText(item.name)
        title:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefaultBold")
        title:SetTextColor(COLORS.title_text)

        local desc = vgui.Create("DLabel", contentArea)
        desc:SetPos(ss(110), ss(64))
        desc:SetSize(contentArea:GetWide() - ss(140), ss(18))
        desc:SetText(item.description)
        desc:SetFont(EPLIB.Fonts.Get(6, "Roboto", true) or "DermaDefault")
        desc:SetTextColor(COLORS.desc_text)

        if item.id == "dashboard" then
            LYGFM.CreateDashboard(contentArea, LYGFM.getFamilyId(LocalPlayer()))
        elseif item.id == "stats" then
            LYGFM.CreateStats(contentArea)
        elseif item.id == "banque" then
            LYGFM.CreateBank(contentArea)
        elseif item.id == "logs" then
            LYGFM.CreateLogs(contentArea)
        elseif item.id == "guerre" then
            LYGFM.CreateWar(contentArea)
        else
            local placeholder = vgui.Create("DLabel", contentArea)
            placeholder:SetPos(ss(50), ss(150))
            placeholder:SetSize(contentArea:GetWide() - ss(100), contentArea:GetTall() - ss(200))
            placeholder:SetText("Contenu à venir...")
            placeholder:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaDefaultBold")
            placeholder:SetTextColor(COLORS.category_text)
            placeholder:SetContentAlignment(5)
        end
    end

    local selectedItem = nil
    for i, item in ipairs(navItems) do
        if i > 1 and navItems[i-1].category ~= item.category then
            yPos = yPos + ss(12)
            local categoryLabel = vgui.Create("DLabel", navContainer)
            categoryLabel:SetPos(ss(15), yPos)
            categoryLabel:SetSize(navContainer:GetWide() - ss(30), ss(20))
            categoryLabel:SetText(item.category:upper())
            categoryLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true) or "DermaDefaultBold")
            categoryLabel:SetTextColor(COLORS.category_label)
            yPos = yPos + ss(25)
        end

        local navItem = vgui.Create("DPanel", navContainer)
        navItem:SetSize(navContainer:GetWide() - ss(15), ss(60))
        navItem:SetPos(ss(8), yPos)

        navItem.isHovered = false
        navItem.isSelected = (i == 1)

        navItem.Paint = function(s, w, h)
            local bgColor = COLORS.nav_default
            if s.isSelected then
                bgColor = COLORS.nav_active
            elseif s.isHovered then
                bgColor = COLORS.nav_hover
            end
            draw.RoundedBox(ss(8), 0, 0, w, h, bgColor)
        end

        local iconPanel = vgui.Create("DPanel", navItem)
        iconPanel:SetSize(ss(32), ss(32))
        iconPanel:SetPos(ss(12), ss(14))
        iconPanel.Paint = function(s, w, h)
            draw.RoundedBox(w/2, 0, 0, w, h, COLORS.icon_bg)
            surface.SetDrawColor(255, 255, 255, 200)
            LYGLIB.DrawMaterial(item.icon, ss(6), ss(6), ss(20), ss(20))
        end

        local nameLabel = vgui.Create("DLabel", navItem)
        nameLabel:SetPos(ss(55), ss(10))
        nameLabel:SetSize(navItem:GetWide() - ss(65), ss(24))
        nameLabel:SetText(item.name)
        nameLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefaultBold")
        nameLabel:SetTextColor(COLORS.name_text)

        local descLabel = vgui.Create("DLabel", navItem)
        descLabel:SetPos(ss(55), ss(32))
        descLabel:SetSize(navItem:GetWide() - ss(65), ss(14))
        descLabel:SetText(item.description)
        descLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham", true) or "DermaDefault")
        descLabel:SetTextColor(COLORS.desc_label)

        navItem.OnCursorEntered = function()
            navItem.isHovered = true
        end
        
        navItem.OnCursorExited = function()
            navItem.isHovered = false
        end

        navItem.OnMousePressed = function()
            if selectedItem and IsValid(selectedItem) then
                selectedItem.isSelected = false
            end
            navItem.isSelected = true
            selectedItem = navItem
            SetActiveContent(item)
        end

        yPos = yPos + ss(65)

        if i == 1 then
            selectedItem = navItem
            navItem.isSelected = true
            SetActiveContent(item)
        end
    end
end


hook.Add("OnPlayerChat", "LYGFM:ChatCommand", function(ply, text)
    if ply == LocalPlayer() and string.lower(text) == "!famille" then
        LYGFM.OpenMenu()
    end
end)
