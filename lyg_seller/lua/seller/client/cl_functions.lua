--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/seller/client/cl_functions.lua
	trace: addons/lyg_seller/lua/autorun/seller_loader.lua:33: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:43: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:49: in main chunk
]]

concommand.Add("getwepmodel", function()

    local wep = LocalPlayer():GetActiveWeapon()

    if IsValid(wep) then 

        print(wep:GetModel())

    end 

end)

concommand.Add("seemodel", function()

    local tr = LocalPlayer():GetEyeTrace()

    if IsValid(tr.Entity) then
        print(tr.Entity:GetModel())
    end 

end)

local function drawCorners(w, h, cornerW, cornerH, topLeft, topRight, bottomLeft, bottomRight)

    surface.SetDrawColor(255, 138, 8)

    if topLeft then 

        surface.DrawRect(0, 0, cornerW, cornerH)
        surface.DrawRect(0, 0, cornerH, cornerW)

    end

    if topRight then 

        surface.DrawRect(w-cornerW, 0, w, cornerH)
        surface.DrawRect(w - cornerH, 0, w, cornerW)

    end

    if bottomLeft then 

        surface.DrawRect(0, h-cornerH, cornerW, cornerH)
        surface.DrawRect(0, h-cornerW, cornerH, cornerW)

    end

    if bottomRight then 

        surface.DrawRect(w-cornerW, h-cornerH, cornerW, cornerH)
        surface.DrawRect(w-cornerH, h-cornerW, cornerH, cornerW)

    end

end 

local UI = {
    colors = {
        background = Color(9, 9, 11),           -- zinc-950
        foreground = Color(250, 250, 250),      -- zinc-50
        card = Color(24, 24, 27),               -- zinc-900
        card_foreground = Color(250, 250, 250), -- zinc-50
        popover = Color(24, 24, 27),            -- zinc-900
        popover_foreground = Color(250, 250, 250), -- zinc-50
        primary = EPLIB.Colors.Get("orange") or Color(255, 138, 8), -- Orange EPLIB
        primary_foreground = Color(248, 250, 252), -- slate-50
        secondary = Color(39, 39, 42),          -- zinc-800
        secondary_foreground = Color(250, 250, 250), -- zinc-50
        muted = Color(39, 39, 42),              -- zinc-800
        muted_foreground = Color(161, 161, 170), -- zinc-400
        accent = Color(39, 39, 42),             -- zinc-800
        accent_foreground = Color(250, 250, 250), -- zinc-50
        destructive = Color(239, 68, 68),       -- red-500
        destructive_foreground = Color(248, 250, 252), -- slate-50
        border = Color(39, 39, 42),             -- zinc-800
        input = Color(39, 39, 42),              -- zinc-800
        ring = Color(212, 212, 216),            -- zinc-300
    }
}

local function createCard(parent, x, y, w, h, title)
    local card = parent:Add("DPanel")
    card:SetPos(ss(x), ss(y))
    card:SetSize(ss(w), ss(h))
    
    function card:Paint(width, height)

        draw.RoundedBox(ss(12), 0, 0, width, height, UI.colors.card)
        draw.RoundedBox(ss(12), 0, 0, width, height, Color(UI.colors.border.r, UI.colors.border.g, UI.colors.border.b, 100))
        
        if title then
            draw.SimpleText(title, EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefaultBold", ss(24), ss(20), UI.colors.foreground, TEXT_ALIGN_LEFT)
            draw.RoundedBox(0, ss(24), ss(50), width - ss(48), ss(1), Color(UI.colors.border.r, UI.colors.border.g, UI.colors.border.b, 60))
        end
    end
    
    return card
end

local function createButton(parent, x, y, w, h, text, variant, onClick)
    local button = parent:Add("DButton")
    button:SetPos(ss(x), ss(y))
    button:SetSize(ss(w), ss(h))
    button:SetText("")
    
    variant = variant or "default"
    
    function button:Paint(width, height)
        local isHovered = self:IsHovered()
        local isPressed = self:IsDown()
        
        local bg_color, text_color, border_color
        
        if variant == "default" then
            bg_color = isPressed and Color(UI.colors.primary.r - 20, UI.colors.primary.g - 20, UI.colors.primary.b - 20) or 
                      isHovered and Color(UI.colors.primary.r + 20, UI.colors.primary.g + 20, UI.colors.primary.b + 20) or 
                      UI.colors.primary
            text_color = UI.colors.primary_foreground
        elseif variant == "secondary" then
            bg_color = isPressed and Color(UI.colors.secondary.r - 10, UI.colors.secondary.g - 10, UI.colors.secondary.b - 10) or 
                      isHovered and Color(UI.colors.secondary.r + 10, UI.colors.secondary.g + 10, UI.colors.secondary.b + 10) or 
                      UI.colors.secondary
            text_color = UI.colors.secondary_foreground
        elseif variant == "outline" then
            bg_color = isHovered and UI.colors.accent or Color(0, 0, 0, 0)
            text_color = UI.colors.accent_foreground
            border_color = UI.colors.border
        elseif variant == "ghost" then
            bg_color = isHovered and UI.colors.accent or Color(0, 0, 0, 0)
            text_color = UI.colors.accent_foreground
        end
        
        draw.RoundedBox(ss(6), 0, 0, width, height, bg_color)
        
        if border_color then
            draw.RoundedBox(ss(6), 0, 0, width, height, Color(0, 0, 0, 0))
            draw.RoundedBox(ss(6), ss(1), ss(1), width - ss(2), height - ss(2), bg_color)
        end
        
        draw.SimpleText(text, EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefaultBold", width/2, height/2, text_color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    
    if onClick then
        button.DoClick = onClick
    end
    
    return button
end

function SL:OpenSellerShop(seller, shop)
    self:CloseCurrentMenu()

    local frame = vgui.Create("LYG:Panel")
    self.currentMenu = frame
    frame:SetHeader(seller:GetNick() .. " - Boutique d'armes")
    frame:SetFrameSize(1400, 800)
    frame:MakePopup()

    local sellerNick = seller:GetNick()
    local sellerTitle = seller:GetTitle() 

    local mainContainer = frame:Add("DPanel")
    mainContainer:SetSize(frame:GetWide() - ss(40), frame:GetTall() - ss(100))
    mainContainer:SetPos(ss(20), ss(70))
    
    function mainContainer:Paint() end 

    local weaponsList = createCard(mainContainer, 0, 0, 400, 720, "Catalogue")
    
    local weaponsScroll = weaponsList:Add("DScrollPanel")
    weaponsScroll:SetSize(weaponsList:GetWide() - ss(48), weaponsList:GetTall() - ss(120))
    weaponsScroll:SetPos(ss(24), ss(80))
    
    local sbar = weaponsScroll:GetVBar()
    function sbar:Paint() end
    function sbar.btnUp:Paint() end
    function sbar.btnDown:Paint() end
    function sbar.btnGrip:Paint(w, h)
        draw.RoundedBox(ss(4), 0, 0, w, h, Color(UI.colors.muted_foreground.r, UI.colors.muted_foreground.g, UI.colors.muted_foreground.b, 100))
    end

    local selectedWeaponKey = 1
    local weaponButtons = {}

    local function createWeaponButton(itemKey, item, yPos)
        local btn = weaponsScroll:Add("DPanel")
        btn:SetSize(weaponsScroll:GetWide() - ss(20), ss(80))
        btn:SetPos(0, yPos)
        
        local isOwned = LocalPlayer():HasWeapon(item.className)
        
        function btn:Paint(w, h)
            local isSelected = selectedWeaponKey == itemKey
            local isHovered = self:IsHovered()
            
            if isSelected then
                draw.RoundedBox(ss(6), 0, 0, w, h, UI.colors.primary)
            elseif isHovered then
                draw.RoundedBox(ss(6), 0, 0, w, h, Color(UI.colors.accent.r + 20, UI.colors.accent.g + 20, UI.colors.accent.b + 20))
            else
                draw.RoundedBox(ss(6), 0, 0, w, h, Color(66, 66, 66, 119))
            end
            
            if isSelected then
                draw.RoundedBox(2, 0, ss(8), ss(4.25), h - ss(16), Color(255, 255, 255, 200))
            end

            local nameColor = isSelected and UI.colors.primary_foreground or UI.colors.foreground
            draw.SimpleText(item.name, EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaDefaultBold", ss(15), ss(20), nameColor, TEXT_ALIGN_LEFT)
            
            local priceColor = isSelected and Color(255, 255, 255, 180) or UI.colors.muted_foreground
            draw.SimpleText(DarkRP.formatMoney(item.price), EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", ss(15), ss(40), priceColor, TEXT_ALIGN_LEFT)

            if isOwned then
                draw.RoundedBox(ss(5), w - ss(80), ss(25), ss(70), ss(24), Color(34, 197, 94, 200))
                draw.SimpleText("Possédée", EPLIB.Fonts.Get(5, "Gotham Bold", true) or "DermaDefault", w - ss(45), ss(36), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
        
        local clickPanel = btn:Add("DButton")
        clickPanel:SetSize(btn:GetSize())
        clickPanel:SetText("")
        clickPanel.Paint = function() end
        
        function clickPanel:DoClick()
            selectedWeaponKey = itemKey
            updateWeaponDetails(itemKey)
        end
        
        return btn
    end

    local function populateWeaponsList()
        weaponsScroll:Clear()
        weaponButtons = {}
        
        for i, item in ipairs(shop) do
            local btn = createWeaponButton(i, item, (i-1) * ss(90))
            table.insert(weaponButtons, btn)
        end
    end

    local previewCard = createCard(mainContainer, 420, 0, 500, 500, "Aperçu")
    
    local itemModel = previewCard:Add("DModelPanel")
    itemModel:SetSize(previewCard:GetWide() - ss(48), previewCard:GetTall() - ss(120))
    itemModel:SetPos(ss(24), ss(80))
    

    local detailsCard = createCard(mainContainer, 940, 0, 400, 720, nil)
    
    local currentItem = nil
    local weaponTitle, weaponPrice, weaponClass, weaponID, statusBadge, buyButton
    
    weaponTitle = detailsCard:Add("DLabel")
    weaponTitle:SetPos(ss(24), ss(30))
    weaponTitle:SetSize(ss(350), ss(40))
    weaponTitle:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true) or "DermaLarge")
    weaponTitle:SetTextColor(UI.colors.foreground)
    weaponTitle:SetText("Sélectionnez une arme")

    weaponPrice = detailsCard:Add("DLabel")
    weaponPrice:SetPos(ss(24), ss(70))
    weaponPrice:SetSize(ss(350), ss(30))
    weaponPrice:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefaultBold")
    weaponPrice:SetTextColor(UI.colors.primary)
    weaponPrice:SetText("")
    
    local separator = detailsCard:Add("DPanel")
    separator:SetPos(ss(24), ss(120))
    separator:SetSize(ss(350), ss(2))
    function separator:Paint(w, h)
        draw.RoundedBox(0, 0, 0, w, h, Color(UI.colors.border.r, UI.colors.border.g, UI.colors.border.b, 100))
    end
    
    local detailsContainer = detailsCard:Add("DPanel")
    detailsContainer:SetPos(ss(24), ss(140))
    detailsContainer:SetSize(ss(350), ss(300))
    
    function detailsContainer:Paint(w, h)
        if not currentItem then return end
        
        local yOffset = 0
        
        draw.SimpleText("Classe d'arme", EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", 0, yOffset, UI.colors.muted_foreground, TEXT_ALIGN_LEFT)
        draw.SimpleText(currentItem.className, EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaDefaultBold", 0, yOffset + ss(20), UI.colors.foreground, TEXT_ALIGN_LEFT)
        
        yOffset = yOffset + ss(60)
        
        draw.SimpleText("Identifiant", EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", 0, yOffset, UI.colors.muted_foreground, TEXT_ALIGN_LEFT)
        draw.SimpleText("#" .. selectedWeaponKey, EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaDefaultBold", 0, yOffset + ss(20), UI.colors.foreground, TEXT_ALIGN_LEFT)
        
        yOffset = yOffset + ss(60)
        
        local isOwned = LocalPlayer():HasWeapon(currentItem.className)
        draw.SimpleText("Statut", EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", 0, yOffset, UI.colors.muted_foreground, TEXT_ALIGN_LEFT)
        
        if isOwned then
            draw.RoundedBox(ss(4), 0, yOffset + ss(20), ss(120), ss(28), Color(239, 68, 68, 200))
            draw.SimpleText("Déjà possédée", EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", ss(60), yOffset + ss(34), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        else
            draw.RoundedBox(ss(4), 0, yOffset + ss(20), ss(100), ss(28), Color(34, 197, 94, 200))
            draw.SimpleText("Disponible", EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault", ss(50), yOffset + ss(34), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end
    
    function updateWeaponDetails(itemKey)
        local item = shop[itemKey]
        if not item then return end
        
        currentItem = item
        selectedWeaponKey = itemKey
        
        weaponTitle:SetText(item.name)
        weaponPrice:SetText(DarkRP.formatMoney(item.price))
        
        if item.model then
            itemModel:SetModel(item.model)
            if itemModel.Entity then
            itemModel:SetFOV(60)
            local min, max = itemModel.Entity:GetRenderBounds()
            local dist = min:Distance(max)
            itemModel:SetCamPos(Vector(dist * 0.8, dist * 0.8, dist * 0.8))
            itemModel:SetLookAt((max + min) / 2 + Vector(0, 0, dist * 0.2))
            end
        end
        
        if IsValid(buyButton) then buyButton:Remove() end
        
        local canBuy = not LocalPlayer():HasWeapon(item.className)
        local buttonVariant = canBuy and "default" or "secondary"
        local buttonText = canBuy and "Acheter maintenant" or "Déjà possédée"
        
        buyButton = createButton(detailsCard, 24, 620, 350, 48, buttonText, buttonVariant, function()
            if canBuy then
                net.Start("SL:BuyItem")
                    net.WriteEntity(seller)
                    net.WriteUInt(itemKey, 16)
                net.SendToServer()
            end
        end)
    end 

    populateWeaponsList()
    
    if #shop > 0 then
        updateWeaponDetails(1)
    end 

 

end 

function SL:OpenSellerConfigMenu(seller, shop)

    self:CloseCurrentMenu()

    local frame = vgui.Create("DFrame")
    self.currentMenu = frame 
    frame:SetSize(SL:RX(500), SL:RY(300))
    frame:Center()
    frame:MakePopup()
    frame:ShowCloseButton(false)

    function frame:Paint(w, h)

        surface.SetDrawColor(58, 59, 69)
        surface.DrawRect(0, 0, w, h)

    end 
    
    local head = frame:Add("DPanel")
    head:SetSize(frame:GetWide(), frame:GetTall()/6)

    function head:Paint(w, h)

        surface.SetDrawColor(78, 115, 223)
        surface.DrawRect(0, 0, w, h)

        draw.SimpleText("Configuration", "SL:Roboto12", w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    end 

    local closeButton = head:Add("DButton")
    closeButton:SetSize(head:GetTall(), head:GetTall())
    closeButton:SetX(head:GetWide() - closeButton:GetWide())
    closeButton:SetText("")

    function closeButton:Paint(w, h)

        if self:IsDown() then 

            surface.SetDrawColor(20, 20, 20, 100)
            draw.SimpleText("X", "SL:Arial10", w/2, h/2, color_red, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        elseif self:IsHovered() then

            surface.SetDrawColor(20, 20, 20, 50)
            draw.SimpleText("X", "SL:Arial10", w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        else 

            surface.SetDrawColor(20, 20, 20, 30)
            draw.SimpleText("X", "SL:Arial10", w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        end 

        surface.DrawRect(0, 0, w, h)

    end 

    function closeButton:DoClick()

        frame:Remove()

    end 

    local recipient = frame:Add("DFrame")
    local cantRemove = {
        recipient.btnClose,
        recipient.btnMaxim,
        recipient.btnMinim,
        recipient.lblTitle,
    }

    local function resetRecipient()

        for _, v in ipairs(recipient:GetChildren()) do 

            if not table.HasValue(cantRemove, v) then 

                v:Remove()

            end

        end 

        recipient:SetSize(frame:GetWide()*0.7, frame:GetTall()-head:GetTall())
        recipient:SetPos(frame:GetWide()*0.3, head:GetTall())
        recipient:SetTitle("")
        recipient:ShowCloseButton(false)
        recipient:SetDraggable(false)
        recipient.Paint = nil

    end 

    resetRecipient()

    local recipientW, recipientH = recipient:GetSize()

    function recipient:OnSizeChanged(w, h)

        recipientW = w 
        recipientH = h

    end

    local scroll = frame:Add("DScrollPanel")
    scroll:Dock(FILL)
    scroll:DockMargin(SL:RX(10), SL:RY(35), frame:GetWide()*0.7, SL:RY(10))
    scroll:GetVBar():SetWide(0)

    local function createButton(name, doClick)

        local btn = scroll:Add("DButton")
        btn:Dock(TOP)
        btn:SetTall(SL:RY(51))
        btn:DockMargin(0, 0, 0, SL:RY(5))
        btn:SetText(name)
        btn:SetFont("SL:Roboto8")
        btn:SetTextColor(color_white)
        btn.lerp = 0

        function btn:Paint(w, h)

            surface.SetDrawColor(20, 20, 20, 50)
            surface.DrawRect(0, 0, w, h)

            if self:IsHovered() then 

                self.lerp = Lerp(FrameTime()*2, self.lerp, w)

            else 

                self.lerp = Lerp(FrameTime()*2, self.lerp, 0)

            end 

            surface.SetDrawColor(255, 138, 8)
            surface.DrawRect(0, h-h/20, self.lerp, h)

        end 

        function btn:DoClick()

            resetRecipient()
            doClick()

        end 

    end 

    local function createTextEntry(x, y, w, h, placeholderText, text)

        local entry = recipient:Add("DTextEntry")
        entry:SetSize(w, h)

        if isstring(x) and x == "center" then 

            entry:CenterHorizontal()

        else 

            entry:SetX(x)

        end 

        entry:SetY(y)
        entry:SetTextColor(color_black)
        entry:SetFont("SL:Roboto8")
        entry:SetPlaceholderText(placeholderText or "")
        entry:SetPlaceholderColor(Color(100, 100, 100, 200))
        if isstring(text) then entry:SetText(text) end

        return entry

    end

    local function createConfirmButton(w, h, doClick)

        local confirmButton = recipient:Add("DButton")
        confirmButton:SetSize(w*0.95, h*0.2)
        confirmButton:CenterHorizontal()
        confirmButton:SetY(h - confirmButton:GetTall() - SL:RY(10))
        confirmButton:SetText("Confirmer")
        confirmButton:SetTextColor(color_white)
        confirmButton:SetFont("SL:Roboto10")

        function confirmButton:Paint(w, h)

            surface.SetDrawColor(78, 115, 223)
            surface.DrawRect(0, 0, w, h)

            if self:IsHovered() then 

                surface.SetDrawColor(0, 0, 0, 30)
                surface.DrawRect(0, 0, w, h)

            end 

        end 

        confirmButton.DoClick = doClick

        return confirmButton

    end

    createButton("Général", function()

        local nickEntry = createTextEntry("center", recipientH*0.05, recipientW*0.95, 
        SL:RY(30), "Nom", seller:GetNick())

        local titleEntry = createTextEntry("center", recipientH*0.2, recipientW*0.95, 
        SL:RY(30), "Titre", seller:GetTitle())

        local modelEntry = createTextEntry("center", recipientH*0.35, recipientW*0.95, 
        SL:RY(30), "Model", seller:GetModel())

        createConfirmButton(recipientW, recipientH, function()
        
            net.Start("SL:EditSeller")
                net.WriteEntity(seller)
                SL:WriteData({
                    nick = nickEntry:GetValue(),
                    model = modelEntry:GetValue(),
                    title = titleEntry:GetValue(),
                })
            net.SendToServer()

        end )

    end)

    createButton("Ajouter", function() 

        local nameEntry = createTextEntry("center", recipientH*0.05, recipientW*0.95, 
        SL:RY(30), "Nom")

        local classNameEntry = createTextEntry("center", recipientH*0.2, recipientW*0.95, 
        SL:RY(30), "Nom de Classe")

        local modelEntry = createTextEntry("center", recipientH*0.35, recipientW*0.95, 
        SL:RY(30), "Model")

        local priceEntry = createTextEntry("center", recipientH*0.5, recipientW*0.95, 
        SL:RY(30), "Prix")

        createConfirmButton(recipientW, recipientH, function()
        
            net.Start("SL:AddItem")
                net.WriteEntity(seller)
                SL:WriteData({
                    name = nameEntry:GetValue(),
                    className = classNameEntry:GetValue(),
                    model = modelEntry:GetValue(),
                    price = tonumber(priceEntry:GetValue()),
                })
            net.SendToServer()

        end)

    end)

    createButton("Editer", function() 

        local IDEntry = createTextEntry("center", recipientH*0.05, recipientW*0.95, 
        SL:RY(30), "ID")

        createConfirmButton(recipientW, recipientH, function()
        
            local key = tonumber(IDEntry:GetValue())
            if not isnumber(key) then return end
            local item = shop[key]
            if not istable(item) then SL:MakeMessage("Cet ID ne correspond à aucun item!", color_red) return end 

            resetRecipient()

            local nameEntry = createTextEntry("center", recipientH*0.05, recipientW*0.95, 
            SL:RY(30), "Nom")
            nameEntry:SetText(item.name or "")

            local classNameEntry = createTextEntry("center", recipientH*0.2, recipientW*0.95, 
            SL:RY(30), "Nom de Classe")
            classNameEntry:SetText(item.className or "")

            local modelEntry = createTextEntry("center", recipientH*0.35, recipientW*0.95, 
            SL:RY(30), "Model")
            modelEntry:SetText(item.model or "")

            local priceEntry = createTextEntry("center", recipientH*0.5, recipientW*0.95, 
            SL:RY(30), "Prix")
            priceEntry:SetText(tostring(item.price) or "")

            createConfirmButton(recipientW, recipientH, function()
            
                net.Start("SL:EditItem")
                    net.WriteEntity(seller)
                    net.WriteUInt(key, 16)
                    SL:WriteData({
                        name = nameEntry:GetValue(),
                        className = classNameEntry:GetValue(),
                        model = modelEntry:GetValue(),
                        price = tonumber(priceEntry:GetValue()),
                    })
                net.SendToServer()

            end)

        end)

    end)

    createButton("Supprimer", function()

        local IDEntry = createTextEntry("center", recipientH*0.05, recipientW*0.95, 
        SL:RY(30), "ID")

        createConfirmButton(recipientW, recipientH, function()
        
            local key = tonumber(IDEntry:GetValue())
            if not isnumber(key) then return end

            net.Start("SL:RemoveItem")
                net.WriteEntity(seller)
                net.WriteUInt(key, 16)
            net.SendToServer()

        end)

    end)

end 

function SL:CloseCurrentMenu()

    if IsValid(self.currentMenu) then

        self.currentMenu:Remove()

    end 

end 

function SL:MakeMessage(msg, color)

    chat.AddText(SL.Config.PrefixColor, SL.Config.Prefix, color or color_white, msg)

end 
