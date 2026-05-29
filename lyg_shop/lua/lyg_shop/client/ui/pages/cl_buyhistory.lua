--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_buyhistory.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:56: in main chunk
]]

local historyData = {}
local isLoading = false

local function ParseLogData(log)
    local formatted = {
        id = log.id,
        type = log.type,
        date = log.date,
        text = log.text,
        name = log.name or log.text or "Item inconnu",
        price = log.price or 0,
        status = log.status or "completed",
        rarity = log.rarity or "common"
    }
    
    -- Définir la rareté par défaut selon le type si non fournie
    if not log.rarity then
        if log.type == "vip_buy" then
            formatted.rarity = "legendary"
        elseif log.type == "car_buy" then
            formatted.rarity = "epic"
        elseif log.type == "pack_buy" or log.type == "box_buy" then
            formatted.rarity = "rare"
        elseif log.type == "box_open" or log.type == "camo_import" then
            formatted.rarity = "uncommon"
        else
            formatted.rarity = "common"
        end
    end
    
    -- Pour box_open, formater le nom si besoin
    if log.type == "box_open" and not log.name then
        local boxID, item = string.match(log.text, "(.+)=(.+)")
        if boxID and item then
            formatted.name = "Box " .. boxID .. " - " .. item
        end
    end
    
    -- Pour item_delete, forcer le statut à refunded
    if log.type == "item_delete" then
        formatted.status = "refunded"
        if not log.name then
            formatted.name = "Item supprimé #" .. log.text
        end
    end
    
    return formatted
end

net.Receive("LYGShop:GetLogs", function()
    local data = net.ReadTable()
    historyData = {}
    
    for _, log in ipairs(data) do
        table.insert(historyData, ParseLogData(log))
    end
    
    -- Trier par ID décroissant (derniers achats en premier)
    table.sort(historyData, function(a, b)
        return a.id > b.id
    end)
    
    isLoading = false
    
    if IsValid(LYGShop.historyFrame) then
        LYGShop.OpenBuyHistory(LYGShop.historyFrame)
    end
end)

local function GetStatusColor(status)
    if status == "completed" then
        return Color(84, 245, 132)
    elseif status == "refunded" then
        return Color(245, 84, 84)
    elseif status == "pending" then
        return Color(255, 165, 0)
    else
        return Color(150, 150, 150)
    end
end

local function GetStatusText(status)
    if status == "completed" then
        return "Terminé"
    elseif status == "refunded" then
        return "Remboursé"
    elseif status == "pending" then
        return "En attente"
    else
        return "Inconnu"
    end
end

local function GetTypeColor(itemType)
    if itemType == "box_buy" or itemType == "box_open" then
        return Color(255, 165, 0)
    elseif itemType == "car_buy" then
        return Color(52, 152, 219)
    elseif itemType == "vip_buy" then
        return Color(155, 89, 182)
    elseif itemType == "pack_buy" then
        return Color(46, 204, 113)
    elseif itemType == "camo_import" then
        return Color(231, 76, 60)
    elseif itemType == "dance_import" then
        return Color(241, 196, 15)
    elseif itemType == "item_delete" then
        return Color(231, 76, 60)
    else
        return Color(149, 165, 166)
    end
end

local function GetTypeText(itemType)
    if itemType == "box_buy" then
        return "ACHAT BOX"
    elseif itemType == "box_open" then
        return "OUVERTURE BOX"
    elseif itemType == "car_buy" then
        return "ACHAT VÉHICULE"
    elseif itemType == "vip_buy" then
        return "ACHAT VIP"
    elseif itemType == "pack_buy" then
        return "ACHAT PACK"
    elseif itemType == "camo_import" then
        return "CAMO IMPORTÉ"
    elseif itemType == "dance_import" then
        return "DANSE IMPORTÉE"
    elseif itemType == "item_delete" then
        return "ITEM SUPPRIMÉ"
    else
        return "AUTRE"
    end
end

local function CreateHistoryCard(parent, purchase, yPos)
    local cardH = ss(80)
    local card = vgui.Create("DPanel", parent)
    card:SetPos(0, yPos)
    card:SetSize(parent:GetWide(), cardH)
    
    local rarity = purchase.rarity and LYGShop.config.rarity and LYGShop.config.rarity[purchase.rarity] or {color = Color(80, 80, 80)}
    
    card.Paint = function(self, w, h)
        draw.RoundedBox(8, 0, 0, w, h, Color(60, 60, 65, 200))
        
        draw.RoundedBox(6, 0, 0, ss(6), h, rarity.color or Color(80, 80, 80))
        
        draw.RoundedBox(0, ss(15), h - ss(2), w - ss(30), ss(1), Color(80, 80, 80, 100))
    end
    
    local iconPanel = vgui.Create("DPanel", card)
    iconPanel:SetPos(ss(20), ss(15))
    iconPanel:SetSize(ss(50), ss(50))
    iconPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(70, 70, 75))
        
        surface.SetDrawColor(255, 255, 255, 180)
        if purchase.type == "box_buy" or purchase.type == "box_open" then
            LYGLIB.DrawMaterial("bag-check.png", ss(10), ss(10), ss(30), ss(30))
        elseif purchase.type == "car_buy" then
            LYGLIB.DrawMaterial("car-sport.png", ss(10), ss(10), ss(30), ss(30))
        elseif purchase.type == "vip_buy" then
            LYGLIB.DrawMaterial("bag-check.png", ss(10), ss(10), ss(30), ss(30))
        elseif purchase.type == "pack_buy" then
            LYGLIB.DrawMaterial("cube.png", ss(10), ss(10), ss(30), ss(30))
        elseif purchase.type == "camo_import" then
            LYGLIB.DrawMaterial("weapon_skin.png", ss(10), ss(10), ss(30), ss(30))
        elseif purchase.type == "dance_import" then
            LYGLIB.DrawMaterial("dance.png", ss(10), ss(10), ss(30), ss(30))
        else
            LYGLIB.DrawMaterial("medal.png", ss(10), ss(10), ss(30), ss(30))
        end
    end
    
    local nameLabel = vgui.Create("DLabel", card)
    nameLabel:SetPos(ss(85), ss(15))
    nameLabel:SetSize(ss(300), ss(25))
    nameLabel:SetText(purchase.name or "Item inconnu")
    nameLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    nameLabel:SetTextColor(Color(255, 255, 255))
    
    local idLabel = vgui.Create("DLabel", card)
    idLabel:SetPos(ss(85), ss(40))
    idLabel:SetSize(ss(300), ss(20))
    idLabel:SetText("ID: #" .. purchase.id .. " • " .. (purchase.date or "Date inconnue"))
    idLabel:SetFont(EPLIB.Fonts.Get(4.5, "Gotham Bold", true))
    idLabel:SetTextColor(Color(180, 180, 180))
    
    local typePanel = vgui.Create("DPanel", card)
    typePanel:SetPos(card:GetWide() - ss(400), ss(30))
    typePanel:SetSize(ss(130), ss(25))
    typePanel.Paint = function(self, w, h)
        local typeColor = GetTypeColor(purchase.type)
        draw.RoundedBox(4, 0, 0, w, h, ColorAlpha(typeColor, 30))
        draw.RoundedBox(4, 0, 0, w, ss(2), typeColor)
        draw.SimpleText(GetTypeText(purchase.type), EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, typeColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    -- Prix (si disponible)
    if purchase.price and purchase.price > 0 then
        local pricePanel = vgui.Create("DPanel", card)
        pricePanel:SetPos(card:GetWide() - ss(220), ss(30))
        pricePanel:SetSize(ss(120), ss(25))
        pricePanel.Paint = function(self, w, h)
            surface.SetDrawColor(255, 255, 255, 200)
            LYGLIB.DrawMaterial("lygcoin32.png", 0, ss(2), ss(20), ss(20))
            
            draw.SimpleText(string.Comma(purchase.price), EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(25), h / 2, Color(255, 215, 0), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end
    
    -- Statut
    local statusPanel = vgui.Create("DPanel", card)
    statusPanel:SetPos(card:GetWide() - ss(85), ss(30))
    statusPanel:SetSize(ss(70), ss(25))
    statusPanel.Paint = function(self, w, h)
        local statusColor = GetStatusColor(purchase.status or "completed")
        draw.RoundedBox(4, 0, 0, w, h, ColorAlpha(statusColor, 30))
        draw.RoundedBox(4, 0, 0, w, ss(2), statusColor)
        draw.SimpleText(GetStatusText(purchase.status or "completed"), EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, statusColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    card:SetCursor("hand")
    card.DoRightClick = function()
        local menu = DermaMenu()
        menu.Paint = function(self, w, h)
            draw.RoundedBox(4, 0, 0, w, h, Color(36, 36, 36, 245))
        end
        
        local details = menu:AddOption("Voir les détails")
        details:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
        details:SetTextColor(Color(255, 255, 255))
        details.Paint = function(self, w, h)
            local col = self:IsHovered() and Color(94, 142, 255) or Color(84, 132, 245)
            draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
            draw.SimpleText("Voir les détails", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        if (purchase.status or "completed") == "completed" then
            local support = menu:AddOption("Support")
            support:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
            support:SetTextColor(Color(255, 255, 255))
            support.Paint = function(self, w, h)
                local col = self:IsHovered() and Color(255, 165, 0) or Color(245, 155, 0)
                draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
                draw.SimpleText("Contacter le support", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
        
        menu:Open()
    end
    
    return cardH + ss(10) 
end

-- Convertir le choix du filtre en type de log
local function FilterChoiceToType(choice)
    if choice == "Achat Box" then return "box_buy"
    elseif choice == "Ouverture Box" then return "box_open"
    elseif choice == "Achat Véhicule" then return "car_buy"
    elseif choice == "Achat VIP" then return "vip_buy"
    elseif choice == "Achat Pack" then return "pack_buy"
    elseif choice == "Camo Importé" then return "camo_import"
    elseif choice == "Danse Importée" then return "dance_import"
    elseif choice == "Item Supprimé" then return "item_delete"
    end
    return nil
end

local function FilterChoiceToStatus(choice)
    if choice == "Terminé" then return "completed"
    elseif choice == "Remboursé" then return "refunded"
    elseif choice == "En attente" then return "pending"
    end
    return nil
end

local function FilterData(typeFilter, statusFilter)
    local filtered = {}
    
    for _, purchase in ipairs(historyData) do
        local matchType = (typeFilter == nil) or (purchase.type == typeFilter)
        local matchStatus = (statusFilter == nil) or ((purchase.status or "completed") == statusFilter)
        
        if matchType and matchStatus then
            table.insert(filtered, purchase)
        end
    end
    
    return filtered
end

function LYGShop.OpenBuyHistory(frame)
    if not IsValid(frame) then return end
    LYGShop.historyFrame = frame
    frame:Clear()
    
    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, ss(20), ss(10), ss(1305), ss(54), Color(39, 39, 39))
        draw.SimpleText("Historique d'achat", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(34), ss(27), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("Consultez l'historique de tous vos achats effectués sur la boutique", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(34), ss(45), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.RoundedBox(6, ss(20), ss(76), ss(1305), ss(725), Color(46, 46, 46))
    end
    
    if not isLoading and table.Count(historyData) == 0 then
        isLoading = true
        print("Requesting buy history logs...")
        net.Start("LYGShop:GetLogs")
        net.SendToServer()
    end
    
    local filterPanel = vgui.Create("DPanel", frame)
    filterPanel:SetPos(ss(35), ss(92))
    filterPanel:SetSize(ss(1275), ss(50))
    filterPanel.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(56, 56, 56))
        draw.SimpleText("Filtres:", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(15), h / 2, Color(200, 200, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    
    local scrollPanel = vgui.Create("DScrollPanel", frame)
    scrollPanel:SetPos(ss(35), ss(155))
    scrollPanel:SetSize(ss(1275), ss(575))
    scrollPanel.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(42, 42, 42))
    end
    
    local vbar = scrollPanel:GetVBar()
    vbar:SetWide(ss(8))
    vbar.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(30, 30, 30))
    end
    vbar.btnUp.Paint = function() end
    vbar.btnDown.Paint = function() end
    vbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(80, 80, 85))
    end
    
    local typeFilter = vgui.Create("DComboBox", filterPanel)
    typeFilter:SetPos(ss(80), ss(10))
    typeFilter:SetSize(ss(150), ss(30))
    typeFilter:SetValue("Tous les types")
    typeFilter:AddChoice("Tous les types")
    typeFilter:AddChoice("Achat Box")
    typeFilter:AddChoice("Ouverture Box")
    typeFilter:AddChoice("Achat Véhicule")
    typeFilter:AddChoice("Achat VIP")
    typeFilter:AddChoice("Achat Pack")
    typeFilter:AddChoice("Camo Importé")
    typeFilter:AddChoice("Danse Importée")
    typeFilter:AddChoice("Item Supprimé")
    typeFilter:SetColor(color_white)
    typeFilter:SetFont(EPLIB.Fonts.Get(6,"Gotham bold", true))
    typeFilter.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(70, 70, 75))
    end
    
    local statusFilter = vgui.Create("DComboBox", filterPanel)
    statusFilter:SetPos(ss(250), ss(10))
    statusFilter:SetSize(ss(120), ss(30))
    statusFilter:SetValue("Tous les statuts")
    statusFilter:AddChoice("Tous les statuts")
    statusFilter:AddChoice("Terminé")
    statusFilter:AddChoice("Remboursé")
    statusFilter:AddChoice("En attente")
    
    statusFilter:SetColor(color_white)
    statusFilter:SetFont(EPLIB.Fonts.Get(6,"Gotham bold", true))
    statusFilter.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, Color(70, 70, 75))
    end
    
    -- Fonction pour rafraîchir la liste avec les filtres
    local function RefreshList()
        scrollPanel:Clear()
        
        if isLoading then
            local loadingPanel = vgui.Create("DPanel", scrollPanel)
            loadingPanel:SetPos(0, ss(50))
            loadingPanel:SetSize(scrollPanel:GetWide(), ss(200))
            loadingPanel.Paint = function(self, w, h)
                draw.SimpleText("Chargement...", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, h / 2, Color(150, 150, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            return
        end
        
        local typeFilterValue = typeFilter:GetSelected() and FilterChoiceToType(typeFilter:GetSelected()) or nil
        local statusFilterValue = statusFilter:GetSelected() and FilterChoiceToStatus(statusFilter:GetSelected()) or nil
        
        local filteredData = FilterData(typeFilterValue, statusFilterValue)
        
        if #filteredData > 0 then
            local yPos = ss(10)
            for i, purchase in ipairs(filteredData) do
                yPos = yPos + CreateHistoryCard(scrollPanel, purchase, yPos)
            end
        else
            local emptyPanel = vgui.Create("DPanel", scrollPanel)
            emptyPanel:SetPos(0, ss(50))
            emptyPanel:SetSize(scrollPanel:GetWide(), ss(200))
            emptyPanel.Paint = function(self, w, h)
                draw.SimpleText("Aucun achat trouvé", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, h / 2 - ss(20), Color(150, 150, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                draw.SimpleText("Vos achats apparaîtront ici une fois effectués", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2 + ss(10), Color(100, 100, 100), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
    end
    
    typeFilter.OnSelect = function(panel, index, value)
        RefreshList()
    end
    
    statusFilter.OnSelect = function(panel, index, value)
        RefreshList()
    end
    
    -- Affichage initial
    RefreshList()
end



