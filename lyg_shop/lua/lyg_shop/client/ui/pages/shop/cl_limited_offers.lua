--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/shop/cl_limited_offers.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:66: in main chunk
]]

-- Page des offres limitées dans la boutique
LYGShop.LimitedOffers = LYGShop.LimitedOffers or {}
LYGShop.LimitedOffers.cache = {}

net.Receive("LYGShop:LimitedOffers:Sync", function()
    LYGShop.LimitedOffers.cache = net.ReadTable()
    
    print("[LYGShop Client] Offres limitées reçues: " .. table.Count(LYGShop.LimitedOffers.cache) .. " offre(s)")
    for id, offer in pairs(LYGShop.LimitedOffers.cache) do
        print("[LYGShop Client]   -> ID=" .. tostring(id) .. " item=" .. tostring(offer.item_id) .. " qty=" .. tostring(offer.quantity))
    end
    
    -- Rafraîchir l'UI si elle est ouverte (sans redemander les données)
    if IsValid(LYGShop.LimitedOffers.currentPanel) then
        LYGShop.LimitedOffers.RefreshUI()
    end
end)

function LYGShop.UI.OpenLimitedOffers(dataPanel)
    dataPanel:Clear()
    LYGShop.LimitedOffers.currentPanel = dataPanel
    
    -- Demander les données au serveur
    net.Start("LYGShop:LimitedOffers:Fetch")
    net.SendToServer()
    
    -- Afficher l'UI avec les données en cache
    LYGShop.LimitedOffers.RefreshUI()
end

function LYGShop.LimitedOffers.RefreshUI()
    local dataPanel = LYGShop.LimitedOffers.currentPanel
    if not IsValid(dataPanel) then return end
    
    dataPanel:Clear()
    
    local cardW, cardH = ss(210), ss(260)
    local spacing = ss(20) 
    
    local scroll = vgui.Create("DScrollPanel", dataPanel)
    scroll:Dock(FILL)
    scroll:DockMargin(ss(10), ss(10), ss(10), ss(10))
    
    local sbar = scroll:GetVBar()
    sbar:SetHideButtons(true)
    sbar.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(30, 30, 30))
    end
    sbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
    end
    
    -- Header
    local headerPnl = vgui.Create("DPanel", scroll)
    headerPnl:Dock(TOP)
    headerPnl:SetTall(ss(60))
    headerPnl:DockMargin(0, 0, 0, ss(15))
    headerPnl.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(39, 39, 39))
        
        -- Titre avec effet pulsé
        local pulse = math.abs(math.sin(CurTime() * 2))
        draw.SimpleText("OFFRES LIMITÉES", EPLIB.Fonts.Get(8, "Gotham Bold", true), ss(20), h/2, Color(255, 100 + pulse * 50, 100), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("Quantités limitées - Premier arrivé, premier servi!", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w - ss(20), h/2, Color(200, 200, 200), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end
    
    local offers = LYGShop.LimitedOffers.cache
    
    -- Si pas d'offres
    if table.Count(offers) == 0 then
        local noOfferPnl = vgui.Create("DPanel", scroll)
        noOfferPnl:Dock(TOP)
        noOfferPnl:SetTall(ss(200))
        noOfferPnl.Paint = function(self, w, h)
            draw.SimpleText("Aucune offre limitée disponible", EPLIB.Fonts.Get(7, "Gotham Bold", true), w/2, h/2 - ss(15), Color(150, 150, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("Revenez plus tard!", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2 + ss(15), Color(100, 100, 100), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        return
    end
    
    local layout = vgui.Create("DIconLayout", scroll)
    layout:Dock(TOP)
    layout:SetSpaceX(spacing)
    layout:SetSpaceY(spacing)
    layout:SetBorder(0)
    
    -- Trier les offres par ID
    local sortedOffers = {}
    for id, offer in pairs(offers) do
        table.insert(sortedOffers, offer)
    end
    table.sort(sortedOffers, function(a, b) return a.id < b.id end)
    
    for _, offer in ipairs(sortedOffers) do
        local item = LYGShop.config.items[offer.item_id]
        if not item then continue end
        
        local card = LYGShop.LimitedOffers.CreateOfferCard(layout, offer, item, cardW, cardH)
        layout:Add(card)
    end
end

function LYGShop.LimitedOffers.CreateOfferCard(parent, offer, item, cardW, cardH)
    local rarity = LYGShop.config.rarity[item.rarity]
    local rarityColor = item.color or (rarity and rarity.color) or Color(80, 80, 80)
    
    local card = vgui.Create("DPanel", parent)
    card:SetSize(cardW, cardH)
    
    -- Pourcentage restant
    local percentLeft = (offer.quantity / offer.max_quantity) * 100
    local urgencyColor = Color(58, 209, 121) -- Vert
    if percentLeft <= 25 then
        urgencyColor = Color(255, 50, 50) -- Rouge
    elseif percentLeft <= 50 then
        urgencyColor = Color(255, 165, 0) -- Orange
    end
    
    local typeLabels = {
        ["camo"] = { text = "Camouflage", color = Color(0, 150, 200) },
        ["deathcard"] = { text = "Carte de Mort", color = Color(200, 50, 50) },
        ["dance"] = { text = "Danse", color = Color(200, 100, 255) },
        ["car"] = { text = "Véhicule", color = Color(255, 180, 0) },
        ["box"] = { text = "Box", color = Color(255, 130, 50) },
        ["other"] = { text = "Autre", color = Color(150, 150, 150) },
    }
    local typeBadge = typeLabels[item.type] or { text = "Autre", color = Color(150, 150, 150) }
    card:SetTooltip(typeBadge.text)

    card.Paint = function(self, w, h)
        -- Fond principal
        draw.RoundedBox(8, 0, 8, w, h - 8, rarityColor)
        draw.RoundedBox(8, 0, 0, w, h - 2, Color(46, 46, 46))
        
        -- Gradient de rareté
        EPLIB.UI.drawRoundedMaterial(0, 0, w, h - 2, 8, Material("gui/gradient_up"), ColorAlpha(rarityColor, 60), w, h - 2)
        
        -- Badge de quantité restante
        local badgeW = ss(90)
        draw.RoundedBox(4, w - badgeW - ss(8), ss(8), badgeW, ss(20), Color(0, 0, 0, 180))
        draw.SimpleText(offer.quantity .. "/" .. offer.max_quantity, EPLIB.Fonts.Get(4, "Gotham Bold", true), w - badgeW/2 - ss(8), ss(18), urgencyColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        -- Barre de progression
        local barW = w - ss(16)
        local barH = ss(6)
        local barX = ss(8)
        local barY = h - ss(50)
        
        draw.RoundedBox(3, barX, barY, barW, barH, Color(30, 30, 30))
        draw.RoundedBox(3, barX, barY, barW * (percentLeft / 100), barH, urgencyColor)
        
        -- Nom de l'item
        draw.SimpleText(item.name or "Item", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h - ss(75), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        -- Rareté
        local rarityName = rarity and rarity.name or "Commun"
        draw.SimpleText(rarityName, EPLIB.Fonts.Get(3.5, "Gotham Bold", true), w / 2, h - ss(62), rarityColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        -- Prix
        draw.RoundedBox(4, ss(8), ss(8), ss(80), ss(20), Color(0, 0, 0, 180))
        surface.SetDrawColor(color_white)
        LYGLIB.DrawMaterial("lygcoin32.png", ss(12), ss(10), ss(16), ss(16))
        draw.SimpleText(string.Comma(offer.price), EPLIB.Fonts.Get(4, "Gotham Bold", true), ss(32), ss(18), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    
    if item.type == "deathcard" and item.gif and item.gif ~= "" then
        local gifW, gifH = ss(140), ss(140)
        local html = vgui.Create("DHTML", card)
        html:SetSize(gifW, gifH)
        html:SetPos((cardW - gifW) / 2, ss(35))
        html:SetHTML([[
            <html>
            <head>
                <style>
                    * { margin: 0; padding: 0; overflow: hidden; }
                    body { background: transparent; width: 100%; height: 100%; }
                    img { width: 100%; height: 100%; object-fit: cover; border-radius: 6px; }
                </style>
            </head>
            <body>
                <img src="]] .. item.gif .. [[" />
            </body>
            </html>
        ]])
        html:SetMouseInputEnabled(false)
        html:SetKeyboardInputEnabled(false)
        
    elseif item.type == "camo" and item.mat and item.mat ~= "" then
        local camoPreview = vgui.Create("DPanel", card)
        camoPreview:SetSize(ss(90), ss(90))
        camoPreview:SetPos((cardW - ss(90)) / 2, ss(40))
        camoPreview.Paint = function(self, w, h)
            local mat = Material(item.mat)
            if mat then
                EPLIB.UI.drawRoundedMaterial(0, 0, w, h, 8, mat, Color(200, 200, 200), w, h)
            end
        end
        
    elseif item.type == "dance" then
        local mdlPanel = vgui.Create("DModelPanel", card)
        mdlPanel:SetSize(ss(110), ss(100))
        mdlPanel:SetPos((cardW - ss(110)) / 2, ss(35))
        local playerModel = LocalPlayer():GetModel() or "models/player/wiltos.mdl"
        mdlPanel:SetModel(playerModel)
        mdlPanel:SetAnimated(false)
        
        local cam = item.cam or {pos = Vector(60, 0, 65), ang = Angle(15, 180, 0), fov = 60}
        mdlPanel:SetCamPos(cam.pos)
        mdlPanel:SetLookAng(cam.ang)
        mdlPanel:SetFOV(cam.fov)
        mdlPanel:SetMouseInputEnabled(false)
        mdlPanel:SetKeyboardInputEnabled(false)
        
        local danceAnim = (item.preview and item.preview.anim and item.preview.anim ~= "") and item.preview.anim or item.iddance
        card.isHovering = false
        
        function mdlPanel:LayoutEntity(ent)
            if not card.isHovering then return end
            local seq = ent:GetSequence()
            local dur = ent:SequenceDuration(seq)
            if dur and dur > 0 then
                ent:SetCycle((CurTime() % dur) / dur)
            end
        end
        
        local oldThink = card.Think
        card.Think = function(self)
            if oldThink then oldThink(self) end
            local isHovered = self:IsHovered() or (IsValid(mdlPanel) and mdlPanel:IsHovered())
            if isHovered and not self.isHovering then
                self.isHovering = true
                if IsValid(mdlPanel) and IsValid(mdlPanel.Entity) and danceAnim and danceAnim ~= "" then
                    mdlPanel.Entity:ResetSequence(danceAnim)
                    mdlPanel.Entity:SetCycle(0)
                end
            elseif not isHovered and self.isHovering then
                self.isHovering = false
            end
        end
        
    elseif (item.type == "car" or item.type == "other" or item.type == "box") and (item.mdl or item.model) then
        local mdlPanel = vgui.Create("DModelPanel", card)
        mdlPanel:SetSize(ss(110), ss(100))
        mdlPanel:SetPos((cardW - ss(110)) / 2, ss(35))
        mdlPanel:SetModel(item.preview and item.preview.mdl or item.mdl or item.model)
        
        local cam = item.cam or {pos = Vector(50, 50, 30), ang = Angle(20, 220, 0), fov = 50}
        mdlPanel:SetCamPos(cam.pos)
        mdlPanel:SetLookAng(cam.ang)
        mdlPanel:SetFOV(cam.fov)
        mdlPanel:SetAnimated(false)
        mdlPanel:SetMouseInputEnabled(false)
        mdlPanel:SetKeyboardInputEnabled(false)
        
        function mdlPanel:LayoutEntity(ent) end
    end
    
    -- Bouton Acheter
    local buyBtn = vgui.Create("DButton", card)
    buyBtn:SetSize(cardW - ss(16), ss(28))
    buyBtn:SetPos(ss(8), cardH - ss(38))
    buyBtn:SetText("")
    
    local canBuy = offer.quantity > 0
    
    buyBtn.Paint = function(self, w, h)
        local bgColor
        if not canBuy then
            bgColor = Color(80, 80, 80)
        elseif self:IsHovered() then
            bgColor = Color(45, 180, 100)
        else
            bgColor = Color(58, 209, 121)
        end
        
        draw.RoundedBox(4, 0, 2, w, h, ColorAlpha(bgColor, 150))
        draw.RoundedBox(4, 0, 0, w, h - 2, bgColor)
        
        local text = canBuy and "ACHETER" or "ÉPUISÉ"
        draw.SimpleText(text, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h / 2 - 1, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    buyBtn.DoClick = function()
        if not canBuy then
            LYGUI.sendNotification("Cette offre est épuisée!", EPLIB.Colors.Get("red"))
            return
        end
        
        -- Popup de confirmation
        local confirmFrame = LYGLIB.OpenTemplateFrame("Confirmation d'achat")
        confirmFrame:SetFrameSize(420, 200)
        confirmFrame:Center()
        confirmFrame:MakePopup()
        
        local messageLabel = vgui.Create("DLabel", confirmFrame)
        messageLabel:SetPos(ss(20), ss(50))
        messageLabel:SetSize(ss(380), ss(60))
        messageLabel:SetText("Êtes-vous sûr de vouloir acheter\n" .. (item.name or "cet item") .. " pour " .. string.Comma(offer.price) .. " LYG Coins ?")
        messageLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
        messageLabel:SetTextColor(Color(200, 200, 200))
        messageLabel:SetContentAlignment(5)
        
        -- Info stock
        local stockLabel = vgui.Create("DLabel", confirmFrame)
        stockLabel:SetPos(ss(20), ss(105))
        stockLabel:SetSize(ss(380), ss(20))
        stockLabel:SetText("Stock restant: " .. offer.quantity .. "/" .. offer.max_quantity)
        stockLabel:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
        stockLabel:SetTextColor(urgencyColor)
        stockLabel:SetContentAlignment(5)
        
        local cancelBtn = vgui.Create("DButton", confirmFrame)
        cancelBtn:SetSize(ss(120), ss(35))
        cancelBtn:SetPos(ss(60), ss(135))
        cancelBtn:SetText("")
        
        function cancelBtn:Paint(w, h)
            local bgColor = self:IsHovered() and Color(80, 80, 80) or Color(60, 60, 60)
            draw.RoundedBox(6, 0, 0, w, h, bgColor)
            draw.SimpleText("Annuler", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        function cancelBtn:DoClick()
            confirmFrame:Close()
        end
        
        local confirmBtn = vgui.Create("DButton", confirmFrame)
        confirmBtn:SetSize(ss(120), ss(35))
        confirmBtn:SetPos(ss(240), ss(135))
        confirmBtn:SetText("")
        
        function confirmBtn:Paint(w, h)
            local bgColor = self:IsHovered() and Color(45, 180, 100) or Color(58, 209, 121)
            draw.RoundedBox(6, 0, 0, w, h, bgColor)
            draw.SimpleText("Confirmer", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        function confirmBtn:DoClick()
            confirmFrame:Close()
            
            net.Start("LYGShop:LimitedOffers:Buy")
            net.WriteUInt(offer.id, 32)
            net.SendToServer()
            timer.Simple(0.1, function()
                net.Start("LYGShop:LimitedOffers:Fetch")
                net.SendToServer()
            end)
        end
    end
    
    return card
end
