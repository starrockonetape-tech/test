--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_inventory.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:48: in main chunk
]]

local function GenerateCards(scrollPanel, data)
	local cardW, cardH = ss(115), ss(136)
	local cardsPerRow = 10
	local padding = ss(13)
	local xStart, yStart = 5, 5
	local i = 1

	local function ShowCardMenu(itemType, itemID, amount)
		local menu = DermaMenu()
		menu.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, Color(36, 36, 36, 245))
		end

		if itemType == "box" then
			local preview = menu:AddOption("", function()
				LYGShop.OpenBoxPreview(itemID)
			end)
			preview:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
			preview:SetTextColor(color_white)
			preview.Paint = function(self, w, h)
				local col = self:IsHovered() and Color(120, 180, 255, 255) or Color(100, 160, 235, 245)
				draw.RoundedBox(4, 2, 2, w-4, h-4, col)
				draw.SimpleText("Prévisualiser", EPLIB.Fonts.Get(4, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end

		local use = menu:AddOption("", function()
			if itemType == "box" then
				LYGShop.openBox(itemID)
			elseif itemType == "camo" then
				net.Start("LYGShop:ImportCamo")
				net.WriteString(itemID)
				net.SendToServer()
			elseif itemType == "dance" then
				net.Start("LYGShop:ImportDance")
				net.WriteString(itemID)
				net.SendToServer()
			elseif itemType == "other" then
				net.Start("LYGShop:ImportOther")
				net.WriteString(itemID)
				net.SendToServer()
			elseif itemType == "deathcard" then
				net.Start("LYGShop:ImportDeathCard")
				net.WriteString(itemID)
				net.SendToServer()
			end
		end)
		use:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
		use:SetTextColor(color_white)
		use.Paint = function(self, w, h)
			local col = self:IsHovered() and Color(94, 255, 142, 255) or Color(84, 245, 132, 245)
			draw.RoundedBox(4, 2, 2, w-4, h-4, col)
			if itemType == "box" then
				draw.SimpleText("Ouvrir", EPLIB.Fonts.Get(4, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			else
				draw.SimpleText("Équiper", EPLIB.Fonts.Get(4, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		end

		local del = menu:AddOption("", function()
			local confirmFrame = LYGLIB.OpenTemplateFrame("Confirmation de suppression")
			confirmFrame:SetFrameSize(400, 200)
			confirmFrame:Center()
			confirmFrame:MakePopup()
			
			local item = LYGShop.config.items[itemID]
			local itemName = item and item.name or itemID
			
			local messageLabel = vgui.Create("DLabel", confirmFrame)
			messageLabel:SetPos(ss(20), ss(60))
			messageLabel:SetSize(ss(360), ss(60))
			messageLabel:SetText("Êtes-vous sûr de vouloir supprimer\n" .. itemName .. " de votre inventaire ?")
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
				local bgColor = self:IsHovered() and Color(200, 50, 50) or Color(241, 105, 105)
				draw.RoundedBox(6, 0, 0, w, h, bgColor)
				draw.SimpleText("Supprimer", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
			
			function confirmBtn:DoClick()
				confirmFrame:Close()
				net.Start("LYGShop:DeleteItem")
				net.WriteString(itemID)
				net.SendToServer()
			end
		end)

		del:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
		del:SetTextColor(color_white)
		del.Paint = function(self, w, h)
			local col = self:IsHovered() and Color(251, 115, 115, 255) or Color(241, 105, 105, 245)
			draw.RoundedBox(4, 2, 2, w-4, h-4, col)
			draw.SimpleText("Supprimer", EPLIB.Fonts.Get(4, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		menu:Open()
	end

	-- TODO add VIP, pack Builder, (permanent or mensual perks)
	-- local vipRank = ply:GetNWInt("VIPRank", 0)

	-- if vipRank > 0 then
	-- 	local config = LYGShop.config.shop.ranks[vipRank]
		
	-- 	local row = math.floor((i - 1) / cardsPerRow)
	-- 	local col = (i - 1) % cardsPerRow

	-- 	local card = vgui.Create("DButton", scrollPanel)
	-- 	card:SetSize(cardW, cardH)
	-- 	card:SetPos(xStart + col * (cardW + padding), yStart + row * (cardH + padding))
	-- 	card:SetText("")
	-- 	card:SetCursor("none")
	-- 	card:SetEnabled(false)
		
	-- 	card.Paint = function(self, w, h)
	-- 		draw.RoundedBox(6, 0, 4, w, h-4, rarity and rarity.color or Color(80,80,80))
	-- 		draw.RoundedBox(6, 0, 0, w, h-2, Color(56, 56, 56))
	-- 		EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, Material("gui/gradient_up"), ColorAlpha(rarity and rarity.color or Color(80,80,80), 80), w, h-2)

	-- 		draw.SimpleText(config.title or "", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h - ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	-- 		surface.SetDrawColor(255, 255, 255, 255)
	-- 		LYGLIB.DrawMaterial(config.mat .. ".png", 0, 0, w, h - ss(20))
	-- 	end

	-- 	i = i + 1
	-- end

	for boxID, amount in pairs(data.boxes or {}) do
		local boxCfg = LYGShop.config.boxes[boxID]
		if boxCfg and amount > 0 then
			local row = math.floor((i - 1) / cardsPerRow)
			local col = (i - 1) % cardsPerRow

			local boxItem = {
				type = "box",
				name = boxCfg.name,
				rarity = boxCfg.rarity or "common",
				model = boxCfg.model,
				camo = boxCfg.camo,
				color = boxCfg.color
			}

			local card = LYGShop.UI.Components.CreateUniversalCard({
				parent = scrollPanel,
				itemID = boxID,
				item = boxItem,
				showPrice = false,
				showAmount = true,
				amount = amount,
				onRightClick = function()
					ShowCardMenu("box", boxID, amount)
				end
			})
			
			if card then
				card:SetPos(xStart + col * (cardW + padding), yStart + row * (cardH + padding))
			end

			i = i + 1
		end
	end

	for itemID, amount in pairs(data.items or {}) do
		local item = LYGShop.config.items[itemID]
		if not item or amount <= 0 then continue end

		local row = math.floor((i - 1) / cardsPerRow)
		local col = (i - 1) % cardsPerRow

		local card = LYGShop.UI.Components.CreateUniversalCard({
			parent = scrollPanel,
			itemID = itemID,
			item = item,
			showPrice = false,
			showAmount = true,
			amount = amount,
			onRightClick = function()
				ShowCardMenu(item.type, itemID, amount)
			end
		})
		
		if card then
			card:SetPos(xStart + col * (cardW + padding), yStart + row * (cardH + padding))
		end

		i = i + 1
	end
end

function LYGShop.OpenInventory(frame, items)
	frame:Clear()
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, ss(20), ss(10), ss(1305), ss(54), Color(39, 39, 39))
		draw.SimpleText("Inventaire", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(34), ss(27), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Ici vous retrouverez tous vos loots", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(34), ss(45), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		
		draw.RoundedBox(6, ss(20), ss(76), ss(1305), ss(50), Color(35, 35, 35))
		
		draw.RoundedBox(6, ss(20), ss(138), ss(1305), ss(663), Color(46, 46, 46))
	end
	
	local currentFilter = "all"
	local searchText = ""
	
	local searchEntry = vgui.Create("DTextEntry", frame)
	searchEntry:SetPos(ss(35), ss(85))
	searchEntry:SetSize(ss(300), ss(32))
	searchEntry:SetPlaceholderText("Rechercher un item...")
	searchEntry:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
	
	function searchEntry:Paint(w, h)
		draw.RoundedBox(4, 2, 2, w-4, h-4, Color(50, 50, 50))
		if self:GetValue() == "" and not self:HasFocus() then
			draw.SimpleText("Rechercher un item...", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(10), h/2, Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
		self:DrawTextEntryText(Color(255, 255, 255), Color(100, 150, 255), Color(255, 255, 255))
	end
	
	local filters = {
		{id = "all", name = "Tout", icon = "grid.png"},
		{id = "box", name = "Box", icon = "cube.png"},
		{id = "camo", name = "Camos", icon = "color-palette.png"},
		{id = "car", name = "Véhicules", icon = "car.png"},
		{id = "dance", name = "Danses", icon = "musical-notes.png"},
		{id = "deathcard", name = "Cartes", icon = "card.png"}
	}
	
	local filterButtons = {}
	for i, filter in ipairs(filters) do
		local btn = vgui.Create("DButton", frame)
		btn:SetPos(ss(350) + (i-1) * ss(120), ss(85))
		btn:SetSize(ss(110), ss(32))
		btn:SetText("")
		
		function btn:Paint(w, h)
			local isActive = currentFilter == filter.id
			local bgColor = Color(80, 80, 80)
			
			if isActive then
				bgColor = Color(58, 209, 121)
			elseif self:IsHovered() then
				bgColor = Color(71, 71, 71)
			end
			
			draw.RoundedBox(4, 1, 1, w-2, h-2, bgColor)
			
			local iconColor = isActive and color_white or Color(200, 200, 200)
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial(filter.icon, ss(11), h/2 - ss(6), ss(12), ss(12))
			draw.SimpleText(filter.name, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(30), h/2, iconColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
		
		function btn:DoClick()
			currentFilter = filter.id
			frame.RefreshInventory()
		end
		
		filterButtons[filter.id] = btn
	end

	local scrollpanel = vgui.Create("DScrollPanel", frame)
	scrollpanel:SetSize(ss(1279), ss(585))
	scrollpanel:SetPos(ss(35), ss(154))
	scrollpanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(42, 42, 42))
	end

	local vbar = scrollpanel:GetVBar()
	vbar:SetWide(0)
	vbar.Paint = function() end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	vbar.btnGrip.Paint = function() end

	local function FilterItems(originalItems, filterType, search)
		local filtered = {boxes = {}, items = {}}
		
		if filterType == "all" or filterType == "box" then
			for boxID, amount in pairs(originalItems.boxes or {}) do
				local boxCfg = LYGShop.config.boxes[boxID]
				if boxCfg and amount > 0 then
					local name = (boxCfg.name or boxID):lower()
					if search == "" or string.find(name, search:lower()) then
						filtered.boxes[boxID] = amount
					end
				end
			end
		end
		
		if filterType == "all" or filterType ~= "box" then
			for itemID, amount in pairs(originalItems.items or {}) do
				local item = LYGShop.config.items[itemID]
				if item and amount > 0 then
					local matchesType = filterType == "all" or item.type == filterType
					local name = (item.name or itemID):lower()
					local matchesSearch = search == "" or string.find(name, search:lower())
					
					if matchesType and matchesSearch then
						filtered.items[itemID] = amount
					end
				end
			end
		end
		
		return filtered
	end
	
	-- Fonction pour rafraîchir l'inventaire
	function frame.RefreshInventory()
		scrollpanel:Clear()
		local filteredItems = FilterItems(items, currentFilter, searchText)
		GenerateCards(scrollpanel, filteredItems)
	end
	
	-- Event de recherche
	function searchEntry:OnValueChange(value)
		searchText = value or ""
		frame.RefreshInventory()
	end
	
	-- Génération initiale
	frame.RefreshInventory()
end

net.Receive("LYGShop:FetchInv", function()
	if not IsValid(LYGShop.mainFrame) then return end

	local items = {
		["boxes"] = {},
		["items"] = {}
	}

	local count = net.ReadUInt(8)

	for i = 1, count do
		local item_id = net.ReadString()

		if item_id:StartsWith("box_") then
			items.boxes[item_id] = net.ReadUInt(12)
		else
			items.items[item_id] = net.ReadUInt(12)
		end
	end
	-- PrintTable(items)
	LYGShop.OpenInventory(LYGShop.mainFrame, items)
end)
