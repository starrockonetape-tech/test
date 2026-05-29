--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_family/lua/lyg_family/client/menu/cl_bank.lua
	trace: addons/lyg_family/lua/autorun/loader_lyg_family.lua:9: in function 'ClientFile'
	addons/lyg_family/lua/autorun/loader_lyg_family.lua:39: in main chunk
]]

local COLORS = {
    primary = EPLIB.Colors.Get("orange"),
    secondary = Color(207, 119, 47),
    background = Color(45, 45, 45),
    card_bg = Color(36, 36, 40),
    text_primary = Color(240, 240, 240),
    text_secondary = Color(180, 180, 180),
    success = Color(46, 204, 113),
    warning = Color(206, 162, 80),
    danger = Color(231, 76, 60),
    info = Color(52, 152, 219),
    input_bg = Color(50, 50, 55),
    button_bg = Color(70, 70, 75),
    button_hover = Color(80, 80, 85)
}

function LYGFM.CreateBank(contentArea)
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

    local familyId = LYGFM.getFamilyId(LocalPlayer())
    local familyData = nil

    local headerCard = vgui.Create("DPanel", container)
    headerCard:SetPos(ss(20), yPos)
    headerCard:SetSize(container:GetWide() - ss(40), ss(120))
    headerCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(51, 51, 51, 197))
        
        local gradient = Material("vgui/gradient-u")
        EPLIB.UI.drawRoundedMaterial(0, 0, w, h, ss(6), gradient, Color(158, 158, 158, 12), w, h/2)
    end

    local bankIcon = vgui.Create("DPanel", headerCard)
    bankIcon:SetPos(ss(30), ss(30))
    bankIcon:SetSize(ss(60), ss(60))
    bankIcon.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, COLORS.primary)
        surface.SetDrawColor(255, 255, 255, 200)
        LYGLIB.DrawMaterial("cash.png", ss(10), ss(10), ss(40), ss(40))
    end

    local bankTitle = vgui.Create("DLabel", headerCard)
    bankTitle:SetPos(ss(110), ss(25))
    bankTitle:SetSize(ss(400), ss(35))
    bankTitle:SetText("Banque famille")
    bankTitle:SetFont(EPLIB.Fonts.Get(10, "Gotham Bold", true))
    bankTitle:SetTextColor(COLORS.text_primary)

    local bankDesc = vgui.Create("DLabel", headerCard)
    bankDesc:SetPos(ss(110), ss(65))
    bankDesc:SetSize(ss(400), ss(25))
    bankDesc:SetText("Déposez de l'argent dans la banque de votre famille")
    bankDesc:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    bankDesc:SetTextColor(Color(255, 255, 255, 200))

    yPos = yPos + ss(140)

    local loadingLabel = vgui.Create("DLabel", container)
    loadingLabel:SetPos(ss(20), yPos + ss(50))
    loadingLabel:SetSize(ss(300), ss(30))
    loadingLabel:SetText("Chargement des données bancaires...")
    loadingLabel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    loadingLabel:SetTextColor(COLORS.text_secondary)


    local familyBankCard = vgui.Create("DPanel", container)
    familyBankCard:SetPos(ss(20), yPos)
    familyBankCard:SetSize((container:GetWide() - ss(60)) / 2, ss(120))
    familyBankCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card_bg)
        draw.RoundedBox(ss(8), 0, h-ss(4), w, ss(4), COLORS.primary)
    end

    local bankIcon = vgui.Create("DPanel", familyBankCard)
    bankIcon:SetPos(ss(20), ss(15))
    bankIcon:SetSize(ss(24), ss(24))
    bankIcon.Paint = function(s, w, h)
        surface.SetDrawColor(255, 255, 255, 200)
        LYGLIB.DrawMaterial("business.png", 0, 0, w, h)
    end

    local bankTitle = vgui.Create("DLabel", familyBankCard)
    bankTitle:SetPos(ss(50), ss(15))
    bankTitle:SetSize(ss(150), ss(25))
    bankTitle:SetText("Banque famille")
    bankTitle:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    bankTitle:SetTextColor(COLORS.text_primary)

    local familyBankAmount = vgui.Create("DLabel", familyBankCard)
    familyBankAmount:SetPos(0, ss(50))
    familyBankAmount:SetSize(familyBankCard:GetWide(), ss(35))
    familyBankAmount:SetText("€ ...")
    familyBankAmount:SetFont(EPLIB.Fonts.Get(12, "Gotham Bold", true))
    familyBankAmount:SetTextColor(COLORS.primary)
    familyBankAmount:SetContentAlignment(5)

    local playerMoneyCard = vgui.Create("DPanel", container)
    playerMoneyCard:SetPos(ss(40) + (container:GetWide() - ss(60)) / 2, yPos)
    playerMoneyCard:SetSize((container:GetWide() - ss(60)) / 2, ss(120))
    playerMoneyCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, COLORS.card_bg)
        draw.RoundedBox(ss(8), 0, h-ss(4), w, ss(4), COLORS.success)
    end

    local walletIcon = vgui.Create("DPanel", playerMoneyCard)
    walletIcon:SetPos(ss(20), ss(15))
    walletIcon:SetSize(ss(24), ss(24))
    walletIcon.Paint = function(s, w, h)
        surface.SetDrawColor(255, 255, 255, 200)
        LYGLIB.DrawMaterial("card.png", 0, 0, w, h)
    end

    local walletTitle = vgui.Create("DLabel", playerMoneyCard)
    walletTitle:SetPos(ss(50), ss(15))
    walletTitle:SetSize(ss(150), ss(25))
    walletTitle:SetText("Votre Portefeuille")
    walletTitle:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    walletTitle:SetTextColor(COLORS.text_primary)

    local playerMoneyAmount = vgui.Create("DLabel", playerMoneyCard)
    playerMoneyAmount:SetPos(0, ss(50))
    playerMoneyAmount:SetSize(playerMoneyCard:GetWide(), ss(35))
    playerMoneyAmount:SetText("€" .. string.Comma(LocalPlayer():getDarkRPVar("money") or 0))
    playerMoneyAmount:SetFont(EPLIB.Fonts.Get(12, "Gotham Bold", true))
    playerMoneyAmount:SetTextColor(COLORS.success)
    playerMoneyAmount:SetContentAlignment(5)

    if familyId then
        LYGFM.getFamilyDataById(familyId, function(data, err)
            if loadingLabel and IsValid(loadingLabel) then
                loadingLabel:Remove()
            end
            
            if data and IsValid(familyBankAmount) then
                familyBankAmount:SetText("€" .. string.Comma(data.money or 0))
            elseif IsValid(familyBankAmount) then
                familyBankAmount:SetText("€ 0")
            end
        end)
    else
        if loadingLabel and IsValid(loadingLabel) then
            loadingLabel:SetText("Aucune famille trouvée")
            loadingLabel:SetTextColor(COLORS.danger)
        end
        if IsValid(familyBankAmount) then
            familyBankAmount:SetText("€ ---")
        end
    end

    yPos = yPos + ss(140)

    local depositMainCard = vgui.Create("DPanel", container)
    depositMainCard:SetPos(ss(20), yPos)
    depositMainCard:SetSize(container:GetWide() - ss(40), ss(300))
    depositMainCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(12), 0, 0, w, h, COLORS.card_bg)
    end

    local mainTitle = vgui.Create("DLabel", depositMainCard)
    mainTitle:SetPos(ss(30), ss(20))
    mainTitle:SetSize(ss(300), ss(30))
    mainTitle:SetText("Effectuer un Dépôt")
    mainTitle:SetFont(EPLIB.Fonts.Get(8, "Gotham Bold", true))
    mainTitle:SetTextColor(COLORS.text_primary)

    local amountLabel = vgui.Create("DLabel", depositMainCard)
    amountLabel:SetPos(ss(30), ss(70))
    amountLabel:SetSize(ss(200), ss(20))
    amountLabel:SetText("Montant à déposer (€)")
    amountLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
    amountLabel:SetTextColor(COLORS.text_secondary)

    local amountEntry = vgui.Create("DTextEntry", depositMainCard)
    amountEntry:SetPos(ss(30), ss(95))
    amountEntry:SetSize(ss(300), ss(40))
    amountEntry:SetPlaceholderText("Entrez le montant...")
    amountEntry:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    amountEntry:SetNumeric(true)
    amountEntry.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, COLORS.input_bg)
        draw.RoundedBox(ss(6), 0, 0, w, ss(2), COLORS.primary)
        s:DrawTextEntryText(COLORS.text_primary, COLORS.primary, COLORS.text_primary)
    end

    local presetAmounts = {10000, 50000, 150000, 250000}
    local buttonWidth = ss(65)
    local buttonSpacing = ss(10)
    local startX = ss(30)

    local presetLabel = vgui.Create("DLabel", depositMainCard)
    presetLabel:SetPos(ss(30), ss(150))
    presetLabel:SetSize(ss(200), ss(20))
    presetLabel:SetText("Montants rapides")
    presetLabel:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    presetLabel:SetTextColor(COLORS.text_secondary)

    for i, amount in ipairs(presetAmounts) do
        local presetBtn = vgui.Create("DButton", depositMainCard)
        presetBtn:SetPos(startX + (i-1) * (buttonWidth + buttonSpacing), ss(175))
        presetBtn:SetSize(buttonWidth, ss(30))
        presetBtn:SetText("€" .. string.Comma(amount))
        presetBtn:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
        presetBtn:SetTextColor(COLORS.text_primary)
        presetBtn.Paint = function(s, w, h)
            local bgColor = COLORS.button_bg
            if s:IsHovered() then bgColor = COLORS.button_hover end
            draw.RoundedBox(ss(6), 0, 0, w, h, bgColor)
            draw.RoundedBox(ss(6), 0, 0, w, ss(2), COLORS.info)
        end
        presetBtn.DoClick = function()
            amountEntry:SetText(tostring(amount))
        end
    end

    local allBtn = vgui.Create("DButton", depositMainCard)
    allBtn:SetPos(startX + 4 * (buttonWidth + buttonSpacing), ss(175))
    allBtn:SetSize(buttonWidth + ss(20), ss(30))
    allBtn:SetText("Tout déposer")
    allBtn:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
    allBtn:SetTextColor(COLORS.text_primary)
    allBtn.Paint = function(s, w, h)
        local bgColor = COLORS.warning
        if s:IsHovered() then bgColor = Color(230, 178, 102) end
        draw.RoundedBox(ss(4), 0, 0, w, h, bgColor)
    end
    allBtn.DoClick = function()
        local playerMoney = LocalPlayer():getDarkRPVar("money") or 0
        amountEntry:SetText(tostring(playerMoney))
    end

    local depositBtn = vgui.Create("DButton", depositMainCard)
    depositBtn:SetPos(ss(30), ss(220))
    depositBtn:SetSize(ss(200), ss(50))
    depositBtn:SetText("")
    depositBtn:SetTextColor(COLORS.text_primary)
    depositBtn.Paint = function(s, w, h)
        local bgColor = COLORS.success
        if s:IsHovered() then bgColor = Color(52, 224, 133) end
        draw.RoundedBox(ss(4), 0, 0, w, h, bgColor)
        
        surface.SetDrawColor(255, 255, 255, 255)
        LYGLIB.DrawMaterial("checkmark.png", ss(15), ss(15), ss(20), ss(20))
        
        draw.SimpleText("Déposer", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(45), h/2, COLORS.text_primary, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    depositBtn.DoClick = function()
        local amount = tonumber(amountEntry:GetText())
        if not amount or amount <= 0 then
            LYGFM.ShowNotification("Montant invalide", "Veuillez entrer un montant valide.", COLORS.danger)
            return
        end

        local playerMoney = LocalPlayer():getDarkRPVar("money") or 0
        if amount > playerMoney then
            LYGFM.ShowNotification("Fonds insuffisants", "Vous n'avez pas assez d'argent.", COLORS.danger)
            return
        end

        LocalPlayer():ConCommand("say !familybank " .. amount)
        
        amountEntry:SetText("")
        
        LYGFM.ShowNotification("Dépôt effectué", "€" .. string.Comma(amount) .. " déposé dans la banque famille.", COLORS.success)
        
        timer.Simple(1, function()
            if IsValid(playerMoneyAmount) then
                playerMoneyAmount:SetText("€" .. string.Comma(LocalPlayer():getDarkRPVar("money") or 0))
            end
            
            if familyId then
                LYGFM.getFamilyDataById(familyId, function(data, err)
                    if data and IsValid(familyBankAmount) then
                        familyBankAmount:SetText("€" .. string.Comma(data.money or 0))
                    end
                end, true)
            end
        end)
    end

    local infoCard = vgui.Create("DPanel", depositMainCard)
    infoCard:SetPos(ss(250), ss(220))
    infoCard:SetSize(ss(300), ss(50))
    infoCard.Paint = function(s, w, h)
        draw.RoundedBox(ss(6), 0, 0, w, h, Color(52, 152, 219, 30))
    end

    local infoIcon = vgui.Create("DPanel", infoCard)
    infoIcon:SetPos(ss(10), ss(15))
    infoIcon:SetSize(ss(20), ss(20))
    infoIcon.Paint = function(s, w, h)
        surface.SetDrawColor(COLORS.info.r, COLORS.info.g, COLORS.info.b, 200)
        LYGLIB.DrawMaterial("information.png", 0, 0, w, h)
    end

    local infoText = vgui.Create("DLabel", infoCard)
    infoText:SetPos(ss(35), ss(5))
    infoText:SetSize(ss(250), ss(40))
    infoText:SetText("L'argent déposé sera ajouté\nau coffre de votre famille.")
    infoText:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
    infoText:SetTextColor(COLORS.info)

    container:SetTall(yPos + ss(320))
end


