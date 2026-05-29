--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_npc_buy/cl_seller.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:64: in main chunk
]]

local COLORS = {
    primary = EPLIB.Colors.Get("orange") or Color(255, 128, 0),
    background = Color(36, 36, 40),
    card = Color(45, 45, 50),
    card_light = Color(55, 55, 60),
    text = Color(240, 240, 240),
    text_muted = Color(180, 180, 180),
    success = Color(46, 204, 113),
    accent = Color(207, 119, 47),
    buy = Color(46, 204, 113),
    buy_hover = Color(56, 224, 133),
    dot_inactive = Color(80, 80, 85),
}

local CAROUSEL_IMAGES = {
    { mat = Material("materials/lyg_complexe/buy_img/complexe.png", "smooth"), label = "Le Complexe" },
    { mat = Material("materials/lyg_complexe/buy_img/armory.png", "smooth"),   label = "Armurerie" },
    { mat = Material("materials/lyg_complexe/buy_img/meth.png", "smooth"),     label = "Laboratoire" },
    { mat = Material("materials/lyg_complexe/buy_img/stock.png", "smooth"),    label = "Stockage" },
}

local FEATURES = {
    { icon = "icon16/star.png",       text = "Complexe permanent",             color = COLORS.primary },
    { icon = "icon16/book_open.png",  text = "Missions journalières",          color = Color(52, 152, 219) },
    { icon = "icon16/cart.png",       text = "Accès à un shop dédié",          color = Color(155, 89, 182) },
    { icon = "icon16/bomb.png",       text = "Munitions gratuites & illimitées", color = Color(231, 76, 60) },
    { icon = "icon16/lightning.png",  text = "Missions spéciales infinies",    color = Color(241, 196, 15) },
}

net.Receive("LYGComplexe:BuyComplexeMenu", function()
    LYGComplexe:OpenBuyComplexeMenu()
end)

function LYGComplexe:OpenBuyComplexeMenu()
    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Achat d'un complexe")
    frame:SetFrameSize(820, 860)

    local currentIndex = 1
    local animAlpha = 255
    local targetAlpha = 255

    -- Container scrollable
    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:Dock(FILL)
    scroll:DockMargin(ss(20), ss(10), ss(20), ss(20))

    local sbar = scroll:GetVBar()
    sbar:SetWide(0)
    sbar.Paint = function() end
    sbar.btnGrip.Paint = function() end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end

    -- ═══════════════════════════════════════
    -- CAROUSEL
    -- ═══════════════════════════════════════
    local carouselCard = vgui.Create("DPanel", scroll)
    carouselCard:Dock(TOP)
    carouselCard:SetTall(ss(320))
    carouselCard:DockMargin(0, 0, 0, ss(15))
    carouselCard.Paint = function(self, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card)
    end

    local imagePanel = vgui.Create("DPanel", carouselCard)
    imagePanel:Dock(FILL)
    imagePanel:DockMargin(ss(50), ss(12), ss(50), ss(12))

    imagePanel.Paint = function(self, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, COLORS.background)

        if currentIndex < 1 or currentIndex > #CAROUSEL_IMAGES then
            currentIndex = 1
        end

        animAlpha = Lerp(FrameTime() * 10, animAlpha, targetAlpha)

        local entry = CAROUSEL_IMAGES[currentIndex]
        local mat = entry and entry.mat

        if mat and type(mat) == "IMaterial" then
            surface.SetMaterial(mat)
            surface.SetDrawColor(255, 255, 255, animAlpha)
            surface.DrawTexturedRect(ss(8), ss(8), w - ss(16), h - ss(50))
        else
            draw.RoundedBox(ss(4), ss(8), ss(8), w - ss(16), h - ss(50), Color(60, 60, 65))
            draw.SimpleText("Image non disponible", EPLIB.Fonts.Get(6), w / 2, (h - ss(40)) / 2, COLORS.text_muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        -- Label
        if entry and entry.label then
            draw.SimpleText(entry.label, EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h - ss(32), Color(255, 255, 255, animAlpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        -- Dots
        local dotSize = ss(8)
        local dotSpacing = ss(16)
        local totalDotsW = (#CAROUSEL_IMAGES * dotSize) + ((#CAROUSEL_IMAGES - 1) * dotSpacing)
        local startX = (w - totalDotsW) / 2
        local dotY = h - ss(12)

        for i = 1, #CAROUSEL_IMAGES do
            local isActive = (i == currentIndex)
            local dotW = isActive and ss(20) or dotSize
            local col = isActive and COLORS.primary or COLORS.dot_inactive
            draw.RoundedBox(dotSize / 2, startX, dotY, dotW, dotSize, col)
            startX = startX + dotW + dotSpacing
        end
    end

    local function CreateCarouselNav(text, dock, clickFn)
        local btn = vgui.Create("LYG:Button", carouselCard)
        btn:Dock(dock)
        btn:SetWide(ss(40))
        btn:DockMargin(ss(6), ss(120), ss(6), ss(120))
        btn:SetLabel(text)
        btn:SetButtonStyle("secondary")
        btn.DoClick = function()
            animAlpha = 0
            targetAlpha = 255
            clickFn()
        end
        return btn
    end

    CreateCarouselNav("<", LEFT, function()
        currentIndex = currentIndex - 1
        if currentIndex < 1 then currentIndex = #CAROUSEL_IMAGES end
    end)

    CreateCarouselNav(">", RIGHT, function()
        currentIndex = currentIndex + 1
        if currentIndex > #CAROUSEL_IMAGES then currentIndex = 1 end
    end)

    -- ═══════════════════════════════════════
    -- FEATURES
    -- ═══════════════════════════════════════
    local featuresHeader = vgui.Create("DPanel", scroll)
    featuresHeader:Dock(TOP)
    featuresHeader:SetTall(ss(30))
    featuresHeader:DockMargin(0, 0, 0, ss(8))
    featuresHeader.Paint = function(self, w, h)
        draw.SimpleText("Ce que contient le complexe", EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(5), h / 2, COLORS.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    for i, feat in ipairs(FEATURES) do
        local featCard = vgui.Create("DPanel", scroll)
        featCard:Dock(TOP)
        featCard:SetTall(ss(40))
        featCard:DockMargin(0, 0, 0, ss(4))

        local hoverAnim = 0
        local featMat = Material(feat.icon, "smooth")

        featCard.Paint = function(self, w, h)
            hoverAnim = Lerp(FrameTime() * 8, hoverAnim, self:IsHovered() and 1 or 0)
            local bgAlpha = Lerp(hoverAnim, 180, 220)
            draw.RoundedBox(ss(6), 0, 0, w, h, Color(COLORS.card.r, COLORS.card.g, COLORS.card.b, bgAlpha))

            draw.RoundedBox(ss(3), 0, ss(6), ss(3), h - ss(12), feat.color)

            local iconSize = ss(16)
            local iconY = (h - iconSize) / 2
            if featMat and type(featMat) == "IMaterial" then
                surface.SetMaterial(featMat)
                surface.SetDrawColor(feat.color.r, feat.color.g, feat.color.b, 255)
                surface.DrawTexturedRect(ss(16), iconY, iconSize, iconSize)
            end

            draw.SimpleText(feat.text, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(42), h / 2, COLORS.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

            local checkX = w - ss(30)
            draw.RoundedBox(ss(8), checkX, (h - ss(16)) / 2, ss(16), ss(16), Color(feat.color.r, feat.color.g, feat.color.b, 40))
            draw.SimpleText("✓", EPLIB.Fonts.Get(6, "Gotham Bold", true), checkX + ss(8), h / 2, feat.color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    -- ═══════════════════════════════════════
    -- PRICE CARD
    -- ═══════════════════════════════════════
    local priceCard = vgui.Create("DPanel", scroll)
    priceCard:Dock(TOP)
    priceCard:SetTall(ss(50))
    priceCard:DockMargin(0, ss(15), 0, ss(10))

    priceCard.Paint = function(self, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card)
        draw.RoundedBox(ss(8), 0, h - ss(3), w, ss(3), COLORS.primary)

        draw.SimpleText("5.000.000 €", EPLIB.Fonts.Get(12, "Gotham Bold", true), w / 2, ss(8), COLORS.text, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    end

    -- ═══════════════════════════════════════
    -- BUY BUTTON
    -- ═══════════════════════════════════════
    local buyBtn = vgui.Create("LYG:Button", scroll)
    buyBtn:Dock(TOP)
    buyBtn:SetTall(ss(45))
    buyBtn:DockMargin(ss(60), 0, ss(60), 0)
    buyBtn:SetLabel("Acheter le complexe")
    buyBtn:SetButtonStyle("primary")
    buyBtn.DoClick = function()
        net.Start("LYGComplexe:Complexe")
            net.WriteUInt(1, 6)
        net.SendToServer()
        frame:Close()
    end
end


