--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_market.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:58: in main chunk
]]

LYGShop.Market = LYGShop.Market or {}

local function OpenSellItemDialog(item)
	local sellFrame = LYGLIB.OpenTemplateFrame("Vendre un item")
	sellFrame:SetFrameSize(500, 350)
	sellFrame:Center()
	sellFrame:MakePopup()
	
	local itemPanel = vgui.Create("DPanel", sellFrame)
	itemPanel:SetPos(ss(20), ss(60))
	itemPanel:SetSize(ss(460), ss(140))
	
	local rarity = LYGShop.config.rarity[item.rarity]
	
	itemPanel.Paint = function(self, w, h)

		draw.SimpleText(item.name or "", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(150), ss(20), Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		
		if rarity then
			draw.SimpleText(rarity.name, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(150), ss(45), rarity.color, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		end
		
		if item.description then 
			draw.SimpleText(item.description, EPLIB.Fonts.Get(4, "Gotham Bold", true), ss(150), ss(65), Color(200, 200, 200), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		end
		

	end
	
	local priceLabel = vgui.Create("DLabel", sellFrame)
	priceLabel:SetPos(ss(20), ss(215))
	priceLabel:SetSize(ss(150), ss(30))
	priceLabel:SetText("Prix de vente:")
	priceLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
	priceLabel:SetTextColor(color_white)
	
	local priceEntry = vgui.Create("DTextEntry", sellFrame)
	priceEntry:SetPos(ss(180), ss(215))
	priceEntry:SetSize(ss(200), ss(30))
	priceEntry:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
	priceEntry:SetPlaceholderText("Entrez le prix...")
	priceEntry:SetNumeric(true)
	priceEntry.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(46, 46, 46))
		self:DrawTextEntryText(color_white, EPLIB.Colors.Get("orange"), color_white)
	end
	
	local coinIcon = vgui.Create("DPanel", sellFrame)
	coinIcon:SetPos(ss(390), ss(215))
	coinIcon:SetSize(ss(30), ss(30))
	coinIcon.Paint = function(self, w, h)
		draw.SimpleText("$", EPLIB.Fonts.Get(8, "Gotham Bold", true), w/2, h/2, Color(85, 255, 127), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	
	-- Info taxe
	local taxLabel = vgui.Create("DLabel", sellFrame)
	taxLabel:SetPos(ss(20), ss(255))
	taxLabel:SetSize(ss(460), ss(20))
	taxLabel:SetText("Taxe du marché: " .. (LYGShop.config.market.tax * 100) .. "% - Min: " .. DarkRP.formatMoney(LYGShop.config.market.price.minPrice) .. " / Max: " .. DarkRP.formatMoney(LYGShop.config.market.price.maxPrice))
	taxLabel:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
	taxLabel:SetTextColor(Color(200, 200, 200))
	
	-- Boutons
	local cancelBtn = vgui.Create("DButton", sellFrame)
	cancelBtn:SetSize(ss(120), ss(35))
	cancelBtn:SetPos(ss(120), ss(295))
	cancelBtn:SetText("")
	
	function cancelBtn:Paint(w, h)
		local bgColor = self:IsHovered() and Color(80, 80, 80) or Color(60, 60, 60)
		draw.RoundedBox(6, 0, 0, w, h, bgColor)
		draw.SimpleText("Annuler", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	
	function cancelBtn:DoClick()
		sellFrame:Close()
	end
	
	local confirmBtn = vgui.Create("DButton", sellFrame)
	confirmBtn:SetSize(ss(120), ss(35))
	confirmBtn:SetPos(ss(260), ss(295))
	confirmBtn:SetText("")
	
	function confirmBtn:Paint(w, h)
		local bgColor = self:IsHovered() and Color(45, 180, 100) or Color(58, 209, 121)
		draw.RoundedBox(6, 0, 0, w, h, bgColor)
		draw.SimpleText("Vendre", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	
	function confirmBtn:DoClick()
		local price = tonumber(priceEntry:GetValue())
		
		if not price or price < LYGShop.config.market.price.minPrice or price > LYGShop.config.market.price.maxPrice then
			LYGUI.sendNotification("Prix invalide! Min: " .. DarkRP.formatMoney(LYGShop.config.market.price.minPrice) .. " / Max: " .. DarkRP.formatMoney(LYGShop.config.market.price.maxPrice), EPLIB.Colors.Get("red"))
			return
		end
		
		net.Start("LYGShop:Market:SellItem")
			net.WriteString(item.id)
			net.WriteUInt(price, 32)
		net.SendToServer()
		
		sellFrame:Close()
	end
end

-- Options de tri disponibles
local SORT_OPTIONS = {
	{id = "recent", name = "Plus récent"},
	{id = "price_desc", name = "Prix décroissant"},
	{id = "price_asc", name = "Prix croissant"},
	{id = "name_asc", name = "Nom A-Z"},
	{id = "name_desc", name = "Nom Z-A"},
	{id = "rarity_desc", name = "Rareté (rare d'abord)"},
	{id = "rarity_asc", name = "Rareté (commun d'abord)"},
}

function LYGShop.OpenMarket(frame, marketData)
	frame:Clear()
	
	local searchText = ""
	local sortMode = "recent"
	
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, ss(20), ss(10), ss(1305), ss(54), Color(39, 39, 39))
		draw.SimpleText("Market", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(34), ss(27), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Achetez et vendez vos items avec d'autres joueurs", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(34), ss(45), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		
		draw.RoundedBox(6, ss(20), ss(76), ss(1305), ss(50), Color(35, 35, 35))
		draw.RoundedBox(6, ss(20), ss(138), ss(1305), ss(663), Color(46, 46, 46))
	end
	
	local searchEntry = vgui.Create("DTextEntry", frame)
	searchEntry:SetPos(ss(35), ss(85))
	searchEntry:SetSize(ss(500), ss(32))
	searchEntry:SetPlaceholderText("Rechercher un item...")
	searchEntry:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
	
	function searchEntry:Paint(w, h)
		draw.RoundedBox(4, 2, 2, w-4, h-4, Color(50, 50, 50))
		if self:GetValue() == "" and not self:HasFocus() then
			draw.SimpleText("Rechercher un item...", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(10), h/2, Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
		self:DrawTextEntryText(Color(255, 255, 255), Color(100, 150, 255), Color(255, 255, 255))
	end
	
	local sortCombo = vgui.Create("DComboBox", frame)
	sortCombo:SetPos(ss(545), ss(85))
	sortCombo:SetSize(ss(200), ss(32))
	sortCombo:SetValue("Plus récent")
	sortCombo:SetFont(EPLIB.Fonts.Get(4.5, "Gotham Bold", true))
	sortCombo:SetTextColor(color_white)
	
	for _, option in ipairs(SORT_OPTIONS) do
		sortCombo:AddChoice(option.name, option.id)
	end
	
	function sortCombo:Paint(w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(50, 50, 50))
	end
	
	local oldOpenMenu = sortCombo.OpenMenu
	function sortCombo:OpenMenu(pControlOpener)
		oldOpenMenu(self, pControlOpener)
		if IsValid(self.Menu) then
			self.Menu.Paint = function(s, w, h)
				draw.RoundedBox(4, 0, 0, w, h, Color(40, 40, 40))
			end
			for _, option in pairs(self.Menu:GetCanvas():GetChildren()) do
				if option.SetTextColor then
					option:SetTextColor(color_white)
					option.Paint = function(s, w, h)
						if s:IsHovered() then
							draw.RoundedBox(2, 0, 0, w, h, EPLIB.Colors.Get("orange"))
						end
					end
				end
			end
		end
	end
	
	function sortCombo:OnSelect(index, value, data)
		sortMode = data
		frame.RefreshMarket(1, sortMode)
	end
	
	local sellBtn = vgui.Create("DButton", frame)
	sellBtn:SetPos(ss(760), ss(85))
	sellBtn:SetSize(ss(180), ss(32))
	sellBtn:SetText("")
	
	function sellBtn:Paint(w, h)
		local bgColor = self:IsHovered() and Color(80, 165, 117) or Color(87, 210, 140)
		draw.RoundedBox(4, 1, 1, w-2, h-2, bgColor)
		
		surface.SetDrawColor(color_white)
		LYGLIB.DrawMaterial("add-circle.png", ss(10), h/2 - ss(8), ss(16), ss(16))
		draw.SimpleText("Vendre un item", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(32), h/2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end
	
	function sellBtn:DoClick()
		LYGShop.Market.OpenSellDialog(marketData)
	end
	
	local statsBtn = vgui.Create("DButton", frame)
	statsBtn:SetPos(ss(955), ss(85))
	statsBtn:SetSize(ss(365), ss(32))
	statsBtn:SetText("")
	
	function statsBtn:Paint(w, h)
		local bgColor = self:IsHovered() and Color(71, 71, 71) or Color(60, 60, 60)
		draw.RoundedBox(4, 1, 1, w-2, h-2, bgColor)
		
		local myListingsCount = marketData.myListings and #marketData.myListings or 0
		draw.SimpleText("Mes ventes: " .. myListingsCount .. "/" .. LYGShop.config.market.maxSellItems, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	
	function statsBtn:DoClick()
		LYGShop.Market.OpenMyListingsDialog(marketData)
	end
	
	local contentPanel = vgui.Create("DPanel", frame)
	contentPanel:SetPos(ss(20), ss(138))
	contentPanel:SetSize(ss(1305), ss(663))
	contentPanel.Paint = function() end
	
	function frame.RefreshMarket(page, sort)
		contentPanel:Clear()
		LYGShop.Market.DisplayMarketItems(contentPanel, marketData, searchText, page or 1, sort or sortMode)
	end
	
	function searchEntry:OnValueChange(value)
		searchText = value or ""
		frame.RefreshMarket(1, sortMode)
	end
	
	frame.RefreshMarket(1, sortMode)
end

LYGShop.Market.currentPage = LYGShop.Market.currentPage or 1
local ITEMS_PER_PAGE = 28

-- Fonction de tri des listings
local function SortListings(listings, sortMode)
	local sorted = table.Copy(listings)
	
	if sortMode == "price_desc" then
		table.sort(sorted, function(a, b) return a.price > b.price end)
	elseif sortMode == "price_asc" then
		table.sort(sorted, function(a, b) return a.price < b.price end)
	elseif sortMode == "name_asc" then
		table.sort(sorted, function(a, b)
			local itemA = LYGShop.config.items[a.itemID]
			local itemB = LYGShop.config.items[b.itemID]
			local nameA = itemA and itemA.name or a.itemID
			local nameB = itemB and itemB.name or b.itemID
			return string.lower(nameA) < string.lower(nameB)
		end)
	elseif sortMode == "name_desc" then
		table.sort(sorted, function(a, b)
			local itemA = LYGShop.config.items[a.itemID]
			local itemB = LYGShop.config.items[b.itemID]
			local nameA = itemA and itemA.name or a.itemID
			local nameB = itemB and itemB.name or b.itemID
			return string.lower(nameA) > string.lower(nameB)
		end)
	elseif sortMode == "rarity_desc" then
		table.sort(sorted, function(a, b)
			local itemA = LYGShop.config.items[a.itemID]
			local itemB = LYGShop.config.items[b.itemID]
			local rarityA = itemA and itemA.rarity or 0
			local rarityB = itemB and itemB.rarity or 0
			return rarityA > rarityB
		end)
	elseif sortMode == "rarity_asc" then
		table.sort(sorted, function(a, b)
			local itemA = LYGShop.config.items[a.itemID]
			local itemB = LYGShop.config.items[b.itemID]
			local rarityA = itemA and itemA.rarity or 0
			local rarityB = itemB and itemB.rarity or 0
			return rarityA < rarityB
		end)
	end
	-- "recent" = ordre par défaut (pas de tri)
	
	return sorted
end

function LYGShop.Market.DisplayMarketItems(contentPanel, marketData, searchText, page, sortMode)
	page = page or 1
	sortMode = sortMode or "recent"
	LYGShop.Market.currentPage = page
	
	if not marketData or not marketData.listings or #marketData.listings == 0 then
		local noData = vgui.Create("DLabel", contentPanel)
		noData:Dock(FILL)
		noData:SetText("Aucun item en vente pour le moment")
		noData:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
		noData:SetTextColor(Color(150, 150, 150))
		noData:SetContentAlignment(5)
		return
	end
	
	local filteredListings = {}
	for _, listing in ipairs(marketData.listings) do
		local item = LYGShop.config.items[listing.itemID]
		if item then
			local matchSearch = searchText == "" or 
				(item.name and string.find(string.lower(item.name), string.lower(searchText), 1, true)) or
				string.find(string.lower(listing.itemID), string.lower(searchText), 1, true)
			
			if matchSearch then
				table.insert(filteredListings, listing)
			end
		end
	end
	
	filteredListings = SortListings(filteredListings, sortMode)
	
	local totalItems = #filteredListings
	local totalPages = math.max(1, math.ceil(totalItems / ITEMS_PER_PAGE))
	page = math.Clamp(page, 1, totalPages)
	LYGShop.Market.currentPage = page
	
	local startIndex = (page - 1) * ITEMS_PER_PAGE + 1
	local endIndex = math.min(page * ITEMS_PER_PAGE, totalItems)
	
	local scroll = vgui.Create("DScrollPanel", contentPanel)
	scroll:Dock(FILL)
	scroll:DockMargin(ss(15), ss(15), ss(15), ss(110))
	
	local vbar = scroll:GetVBar()
	vbar:SetWide(ss(5))
	vbar.Paint = function() end
	vbar.btnGrip.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
	end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	
	local layout = vgui.Create("DIconLayout", scroll)
	layout:Dock(FILL)
	layout:SetSpaceX(ss(10))
	layout:SetSpaceY(ss(10))
	
	for i = startIndex, endIndex do
		local listing = filteredListings[i]
		if not listing then continue end
		
		local item = LYGShop.config.items[listing.itemID]
		if not item then continue end
		
		local rarity = LYGShop.config.rarity[item.rarity]
		
		local card = LYGShop.UI.Components.CreateUniversalCard({
			parent = layout,
			itemID = listing.itemID,
			item = item,
			title = item.name or listing.itemID,
			description = "Par: " .. (listing.sellerName or "Inconnu"),
			price = listing.price,
			showPrice = true,
			isMarket = true,
			onInfo = function(self)
				local infoFrame = LYGLIB.OpenTemplateFrame("Détails de l'item")
				infoFrame:SetFrameSize(400, 300)
				infoFrame:Center()
				infoFrame:MakePopup()
				
				local infoLabel = vgui.Create("DLabel", infoFrame)
				infoLabel:SetPos(ss(20), ss(60))
				infoLabel:SetSize(ss(360), ss(180))
				infoLabel:SetText("Item: " .. (item.name or listing.itemID) .. "\n\nRareté: " .. (rarity and rarity.name or "Commun") .. "\n\nPrix: " .. DarkRP.formatMoney(listing.price) .. "\n\nVendeur: " .. listing.sellerName .. "\n\nType: " .. (item.type or "Autre"))
				infoLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
				infoLabel:SetTextColor(Color(200, 200, 200))
				infoLabel:SetAutoStretchVertical(true)
				infoLabel:SetWrap(true)
			end,
			onBuy = function(self)
				net.Start("LYGShop:Market:BuyItem")
					net.WriteUInt(listing.id, 32)
				net.SendToServer()
			end
		})
		
		if card then
			layout:Add(card)
		end
	end
	
	if #filteredListings == 0 and searchText ~= "" then
		local noResult = vgui.Create("DLabel", scroll)
		noResult:SetPos(ss(20), ss(20))
		noResult:SetSize(ss(1240), ss(600))
		noResult:SetText("Aucun item trouvé pour '" .. searchText .. "'")
		noResult:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
		noResult:SetTextColor(Color(150, 150, 150))
		noResult:SetContentAlignment(5)
		return
	end
	
	if totalPages > 1 then
		local paginationPanel = vgui.Create("DPanel", contentPanel)
		paginationPanel:SetPos(ss(15), ss(565))
		paginationPanel:SetSize(ss(1275), ss(40))
		paginationPanel.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, Color(35, 35, 35))
		end
		
		local prevBtn = vgui.Create("DButton", paginationPanel)
		prevBtn:SetPos(ss(10), ss(5))
		prevBtn:SetSize(ss(100), ss(30))
		prevBtn:SetText("")
		prevBtn:SetEnabled(page > 1)
		
		function prevBtn:Paint(w, h)
			local bgColor = not self:IsEnabled() and Color(40, 40, 40) or (self:IsHovered() and Color(70, 70, 70) or Color(55, 55, 55))
			local textColor = not self:IsEnabled() and Color(80, 80, 80) or color_white
			draw.RoundedBox(4, 0, 0, w, h, bgColor)
			draw.SimpleText("< Précédent", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w/2, h/2, textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		
		function prevBtn:DoClick()
			if page > 1 then
				contentPanel:Clear()
				LYGShop.Market.DisplayMarketItems(contentPanel, marketData, searchText, page - 1, sortMode)
			end
		end
		
		local pageInfo = vgui.Create("DLabel", paginationPanel)
		pageInfo:SetPos(ss(500), ss(5))
		pageInfo:SetSize(ss(275), ss(30))
		pageInfo:SetText("Page " .. page .. "/" .. totalPages .. " (" .. totalItems .. " items)")
		pageInfo:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
		pageInfo:SetTextColor(color_white)
		pageInfo:SetContentAlignment(5)
		
		local nextBtn = vgui.Create("DButton", paginationPanel)
		nextBtn:SetPos(ss(1165), ss(5))
		nextBtn:SetSize(ss(100), ss(30))
		nextBtn:SetText("")
		nextBtn:SetEnabled(page < totalPages)
		
		function nextBtn:Paint(w, h)
			local bgColor = not self:IsEnabled() and Color(40, 40, 40) or (self:IsHovered() and Color(70, 70, 70) or Color(55, 55, 55))
			local textColor = not self:IsEnabled() and Color(80, 80, 80) or color_white
			draw.RoundedBox(4, 0, 0, w, h, bgColor)
			draw.SimpleText("Suivant >", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w/2, h/2, textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		
		function nextBtn:DoClick()
			if page < totalPages then
				contentPanel:Clear()
				LYGShop.Market.DisplayMarketItems(contentPanel, marketData, searchText, page + 1, sortMode)
			end
		end
	end
end

function LYGShop.Market.OpenMyListingsDialog(marketData)
	if not marketData or not marketData.myListings then
		LYGUI.sendNotification("Impossible de charger vos ventes", Color(255, 0, 0))

		return
	end
	
	local frame = LYGLIB.OpenTemplateFrame("Mes ventes")
	frame:SetFrameSize(900, 650)
	frame:Center()
	frame:MakePopup()
	
	-- Compter les ventes actives et expirées
	local activeCount = 0
	local expiredCount = 0
	for _, listing in ipairs(marketData.myListings) do
		if listing.expired then
			expiredCount = expiredCount + 1
		else
			activeCount = activeCount + 1
		end
	end
	
	if #marketData.myListings == 0 then
		local noData = vgui.Create("DLabel", frame)
		noData:SetPos(ss(20), ss(60))
		noData:SetSize(ss(860), ss(560))
		noData:SetText("Vous n'avez aucun item en vente")
		noData:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
		noData:SetTextColor(Color(150, 150, 150))
		noData:SetContentAlignment(5)
		return
	end
	
	local infoLabel = vgui.Create("DLabel", frame)
	infoLabel:SetPos(ss(20), ss(50))
	infoLabel:SetSize(ss(860), ss(30))
	local infoText = "Ventes actives: " .. activeCount .. "/" .. LYGShop.config.market.maxSellItems
	if expiredCount > 0 then
		infoText = infoText .. " | Expirées à récupérer: " .. expiredCount
	end
	infoLabel:SetText(infoText)
	infoLabel:SetFont(EPLIB.Fonts.Get(4.5, "Gotham Bold", true))
	infoLabel:SetTextColor(Color(200, 200, 200))
	infoLabel:SetContentAlignment(5)
	
	local scroll = vgui.Create("DScrollPanel", frame)
	scroll:SetPos(ss(20), ss(90))
	scroll:SetSize(ss(860), ss(530))
	
	local vbar = scroll:GetVBar()
	vbar:SetWide(ss(5))
	vbar.Paint = function() end
	vbar.btnGrip.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
	end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	
	local layout = vgui.Create("DIconLayout", scroll)
	layout:Dock(FILL)
	layout:SetSpaceX(ss(15))
	layout:SetSpaceY(ss(15))
	
	for _, listing in ipairs(marketData.myListings) do
		local item = LYGShop.config.items[listing.itemID]
		if not item then continue end
		
		local rarity = LYGShop.config.rarity[item.rarity]
		
		local isExpired = listing.expired
		local timeLeft = listing.expiresAt - os.time()
		local daysLeft = math.floor(timeLeft / 86400)
		
		local description
		if isExpired then
			description = "EXPIRÉ - Cliquez pour récupérer"
		else
			description = "Expire dans: " .. daysLeft .. " jour(s)"
		end
		
		local card = LYGShop.UI.Components.CreateUniversalCard({
			parent = layout,
			itemID = listing.itemID,
			item = item,
			title = item.name or listing.itemID,
			description = description,
			price = listing.price,
			showPrice = true,
			isMarket = true,
			onInfo = function(self)
				local infoFrame = LYGLIB.OpenTemplateFrame("Détails de la vente")
				infoFrame:SetFrameSize(400, 300)
				infoFrame:Center()
				infoFrame:MakePopup()
				
				local statusText = isExpired and "EXPIRÉ" or (daysLeft .. " jour(s)")
				local label = vgui.Create("DLabel", infoFrame)
				label:SetPos(ss(20), ss(60))
				label:SetSize(ss(360), ss(180))
				label:SetText("Item: " .. (item.name or listing.itemID) .. "\n\nPrix: " .. DarkRP.formatMoney(listing.price) .. "\n\nRareté: " .. (rarity and rarity.name or "Commun") .. "\n\nStatut: " .. statusText .. "\n\nType: " .. (item.type or "Autre"))
				label:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
				label:SetTextColor(Color(200, 200, 200))
				label:SetAutoStretchVertical(true)
				label:SetWrap(true)
			end,
			onBuy = function(self)
				local actionText = isExpired and "récupérer" or "retirer"
				local titleText = isExpired and "Confirmer la récupération" or "Confirmer le retrait"
				
				local confirmFrame = LYGLIB.OpenTemplateFrame(titleText)
				confirmFrame:SetFrameSize(400, 200)
				confirmFrame:Center()
				confirmFrame:MakePopup()
				
				local messageLabel = vgui.Create("DLabel", confirmFrame)
				messageLabel:SetPos(ss(20), ss(60))
				messageLabel:SetSize(ss(360), ss(60))
				messageLabel:SetText("Voulez-vous " .. actionText .. "\n" .. (item.name or "cet item") .. " du marché ?")
				messageLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
				messageLabel:SetTextColor(Color(200, 200, 200))
				messageLabel:SetContentAlignment(5)
				
				local cancelBtn = vgui.Create("DButton", confirmFrame)
				cancelBtn:SetSize(ss(120), ss(35))
				cancelBtn:SetPos(ss(60), ss(140))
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
				confirmBtn:SetPos(ss(220), ss(140))
				confirmBtn:SetText("")
				
				function confirmBtn:Paint(w, h)
					local bgColor
					if isExpired then
						bgColor = self:IsHovered() and Color(45, 180, 100) or Color(58, 209, 121)
					else
						bgColor = self:IsHovered() and Color(200, 60, 60) or Color(245, 84, 84)
					end
					draw.RoundedBox(6, 0, 0, w, h, bgColor)
					local btnText = isExpired and "Récupérer" or "Retirer"
					draw.SimpleText(btnText, EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
				
				function confirmBtn:DoClick()
					confirmFrame:Close()
					frame:Close()
					
					if isExpired then
						net.Start("LYGShop:Market:RecoverExpired")
							net.WriteUInt(listing.id, 32)
						net.SendToServer()
					else
						net.Start("LYGShop:Market:RemoveListing")
							net.WriteUInt(listing.id, 32)
						net.SendToServer()
					end
				end
			end
		})
		
		if card and card.buyBtn then
			if isExpired then
				-- Bouton vert pour récupérer les items expirés
				card.buyBtn.Paint = function(self, w, h)
					local bgColor = self:IsHovered() and Color(45, 180, 100) or Color(58, 209, 121)
					draw.RoundedBox(4, 0, 0, w, h, bgColor)
					draw.SimpleText("Récupérer", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			else
				-- Bouton rouge pour retirer les ventes actives
				card.buyBtn.Paint = function(self, w, h)
					local bgColor = self:IsHovered() and Color(200, 60, 60) or Color(245, 84, 84)
					draw.RoundedBox(4, 0, 0, w, h, bgColor)
					draw.SimpleText("Retirer", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end
		end
		
		if card then
			layout:Add(card)
		end
	end
end

function LYGShop.Market.OpenSellDialog(marketData)
	if not marketData or not marketData.inventory then
		LYGUI.sendNotification("Impossible de charger votre inventaire", Color(255, 0, 0))

		return
	end
	
	local myListingsCount = marketData.myListings and #marketData.myListings or 0
	if myListingsCount >= LYGShop.config.market.maxSellItems then
		LYGUI.sendNotification("Vous avez atteint la limite de " .. LYGShop.config.market.maxSellItems .. " ventes simultanées", Color(255, 0, 0))
		return
	end
	
	local frame = LYGLIB.OpenTemplateFrame("Vendre un item")
	frame:SetFrameSize(900, 650)
	frame:Center()
	frame:MakePopup()
	
	local infoLabel = vgui.Create("DLabel", frame)
	infoLabel:SetPos(ss(20), ss(50))
	infoLabel:SetSize(ss(860), ss(30))
	infoLabel:SetText("Sélectionnez un item de votre inventaire à mettre en vente (" .. myListingsCount .. "/" .. LYGShop.config.market.maxSellItems .. " ventes actives)")
	infoLabel:SetFont(EPLIB.Fonts.Get(4.5, "Gotham Bold", true))
	infoLabel:SetTextColor(Color(200, 200, 200))
	infoLabel:SetContentAlignment(5)
	
	local scroll = vgui.Create("DScrollPanel", frame)
	scroll:SetPos(ss(20), ss(90))
	scroll:SetSize(ss(860), ss(530))
	
	local vbar = scroll:GetVBar()
	vbar:SetWide(ss(5))
	vbar.Paint = function() end
	vbar.btnGrip.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
	end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	
	local layout = vgui.Create("DIconLayout", scroll)
	layout:Dock(FILL)
	layout:SetSpaceX(ss(10))
	layout:SetSpaceY(ss(10))
	
	local hasTradeableItems = false
	for _, itemID in ipairs(marketData.inventory) do
		local item = LYGShop.config.items[itemID]
		if item and item.tradeable ~= false then
			hasTradeableItems = true
			
			local card = LYGShop.UI.Components.CreateUniversalCard({
				parent = layout,
				itemID = itemID,
				item = item,
				showPrice = false,
				onClick = function(self)
					frame:Close()
					local itemData = table.Copy(item)
					itemData.id = itemID
					OpenSellItemDialog(itemData)
				end,
				onRightClick = function(self)
					local rarity = LYGShop.config.rarity[item.rarity]
					local infoFrame = LYGLIB.OpenTemplateFrame("Détails de l'item")
					infoFrame:SetFrameSize(400, 230)
					infoFrame:Center()
					infoFrame:MakePopup()
					
					local label = vgui.Create("DLabel", infoFrame)
					label:SetPos(ss(20), ss(60))
					label:SetSize(ss(360), ss(150))
					label:SetText("Item: " .. (item.name or itemID) .. "\n\nRareté: " .. (rarity and rarity.name or "Commun") .. "\n\nType: " .. (item.type or "Autre") .. "\n\nÉchangeable: Oui")
					label:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
					label:SetTextColor(Color(200, 200, 200))
					label:SetAutoStretchVertical(true)
					label:SetWrap(true)
				end
			})
			
			if card then
				layout:Add(card)
			end
		end
	end
	
	if not hasTradeableItems then
		local noItems = vgui.Create("DLabel", scroll)
		noItems:SetPos(ss(20), ss(20))
		noItems:SetSize(ss(820), ss(490))
		noItems:SetText("Vous n'avez aucun item échangeable dans votre inventaire")
		noItems:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
		noItems:SetTextColor(Color(150, 150, 150))
		noItems:SetContentAlignment(5)
	end
end

net.Receive("LYGShop:Market:Open", function()
	if not IsValid(LYGShop.mainFrame) then return end
	
	local marketData = {}
	
	local listingsCount = net.ReadUInt(16)
	marketData.listings = {}
	
	for i = 1, listingsCount do
		table.insert(marketData.listings, {
			id = net.ReadUInt(32),
			itemID = net.ReadString(),
			price = net.ReadUInt(32),
			sellerName = net.ReadString(),
			sellerSteamID = net.ReadString(),
		})
	end
	
	local myListingsCount = net.ReadUInt(8)
	marketData.myListings = {}
	
	for i = 1, myListingsCount do
		table.insert(marketData.myListings, {
			id = net.ReadUInt(32),
			itemID = net.ReadString(),
			price = net.ReadUInt(32),
			expiresAt = net.ReadUInt(32),
			expired = net.ReadBool(),
		})
	end
	
	local inventoryCount = net.ReadUInt(16)
	marketData.inventory = {}
	
	for i = 1, inventoryCount do
		table.insert(marketData.inventory, net.ReadString())
	end
	
	LYGShop.OpenMarket(LYGShop.mainFrame, marketData)
	-- PrintTable(marketData)
	print("[LYGShop] Market data loaded.")
end)

