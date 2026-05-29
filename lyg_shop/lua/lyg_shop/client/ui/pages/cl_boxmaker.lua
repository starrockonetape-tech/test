--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_boxmaker.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:55: in main chunk
]]

concommand.Add("lyg_create_box_menu", function()
	local frameW, frameH = 1400, 850

	local frame = vgui.Create("DFrame")
	frame:SetTitle("Créateur de Box - LYGShop")
	frame:SetSize(frameW, frameH)
	frame:Center()
	frame:MakePopup()

	local selectedItems = {}
	local selectedItemsPanel
	local cardW, cardH = ss(115), ss(136)
	local draggedCard = nil
	local draggedIndex = nil

	-- Panel gauche - Items disponibles
	local leftPanel = vgui.Create("DPanel", frame)
	leftPanel:SetPos(10, 30)
	leftPanel:SetSize(400, frameH - 40)
	leftPanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(45, 45, 45))
		draw.SimpleText("Items Disponibles (cliquez pour ajouter)", "DermaDefaultBold", w/2, 15, Color(255, 255, 255), TEXT_ALIGN_CENTER)
	end

	local searchBox = vgui.Create("DTextEntry", leftPanel)
	searchBox:SetPos(10, 35)
	searchBox:SetSize(380, 25)
	searchBox:SetPlaceholderText("Rechercher un item...")

	local itemsScroll = vgui.Create("DScrollPanel", leftPanel)
	itemsScroll:SetPos(10, 65)
	itemsScroll:SetSize(380, leftPanel:GetTall() - 75)

	local itemsLayout = vgui.Create("DIconLayout", itemsScroll)
	itemsLayout:SetSize(380, 0)
	itemsLayout:SetSpaceY(5)
	itemsLayout:SetSpaceX(5)

	local function RefreshSelectedItems()
		if selectedItemsPanel then
			selectedItemsPanel:Refresh()
		end
	end

	local function RefreshLeftItems(filter)
		itemsLayout:Clear()
		
		for itemID, itemData in pairs(LYGShop.config.items) do
			if filter and filter ~= "" then
				local searchLower = string.lower(filter)
				if not (string.find(string.lower(itemID), searchLower, 1, true) or 
				        string.find(string.lower(itemData.name or ""), searchLower, 1, true)) then
					continue
				end
			end

			local card = LYGShop.UI.Components.CreateUniversalCard({
				parent = itemsLayout,
				itemID = itemID,
				item = itemData,
				showPrice = false,
				onClick = function()
					table.insert(selectedItems, {id = itemID, weight = 1})
					RefreshSelectedItems()
				end
			})

			if card then
				itemsLayout:Add(card)
			end
		end
	end

	searchBox.OnChange = function(self)
		RefreshLeftItems(self:GetValue())
	end

	RefreshLeftItems()

	-- Panel droite - Items sélectionnés avec drag & drop
	local rightPanel = vgui.Create("DPanel", frame)
	rightPanel:SetPos(420, 30)
	rightPanel:SetSize(560, frameH - 200)
	rightPanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(45, 45, 45))
		draw.SimpleText("Items Sélectionnés (drag & drop pour réorganiser)", "DermaDefaultBold", w/2, 15, Color(255, 255, 255), TEXT_ALIGN_CENTER)
		draw.SimpleText("Clic droit = supprimer | Double clic = modifier poids", "DermaDefault", w/2, 32, Color(180, 180, 180), TEXT_ALIGN_CENTER)
	end

	local selectedScroll = vgui.Create("DScrollPanel", rightPanel)
	selectedScroll:SetPos(10, 50)
	selectedScroll:SetSize(540, rightPanel:GetTall() - 60)

	selectedItemsPanel = vgui.Create("DIconLayout", selectedScroll)
	selectedItemsPanel:SetSize(540, 0)
	selectedItemsPanel:SetSpaceY(10)
	selectedItemsPanel:SetSpaceX(10)

	selectedItemsPanel.Refresh = function(self)
		self:Clear()

		for idx, item in ipairs(selectedItems) do
			local itemData = LYGShop.config.items[item.id]
			if not itemData then continue end

			local cardContainer = vgui.Create("DPanel")
			cardContainer:SetSize(cardW + 10, cardH + 35)
			cardContainer.Paint = function(pnl, w, h)
				if draggedIndex and draggedIndex ~= idx then
					local mx, my = pnl:LocalCursorPos()
					if mx >= 0 and mx <= w and my >= 0 and my <= h then
						draw.RoundedBox(4, 0, 0, w, h, Color(100, 200, 100, 50))
					end
				end
			end
			cardContainer.itemIndex = idx

			local card = LYGShop.UI.Components.CreateUniversalCard({
				parent = cardContainer,
				itemID = item.id,
				item = itemData,
				showPrice = false,
			})

			if card then
				card:SetPos(5, 5)
				card:Droppable("BoxItemDrop")
				card.itemIndex = idx
				
				card.OnMousePressed = function(self, keyCode)
					if keyCode == MOUSE_LEFT then
						draggedIndex = idx
						self:MouseCapture(true)
						self.dragging = true
						self.startX, self.startY = self:LocalCursorPos()
					end
				end
				
				card.OnMouseReleased = function(self, keyCode)
					if keyCode == MOUSE_LEFT and self.dragging then
						self:MouseCapture(false)
						self.dragging = false
						
						-- Trouver où on drop
						local dropX, dropY = input.GetCursorPos()
						for i, child in ipairs(selectedItemsPanel:GetChildren()) do
							if child.itemIndex and child.itemIndex ~= draggedIndex then
								local cx, cy = child:LocalToScreen(0, 0)
								local cw, ch = child:GetSize()
								if dropX >= cx and dropX <= cx + cw and dropY >= cy and dropY <= cy + ch then
									-- Swap items
									local temp = selectedItems[draggedIndex]
									table.remove(selectedItems, draggedIndex)
									table.insert(selectedItems, child.itemIndex > draggedIndex and child.itemIndex - 1 or child.itemIndex, temp)
									break
								end
							end
						end
						
						draggedIndex = nil
						RefreshSelectedItems()
					end
				end
				
				card.DoRightClick = function()
					table.remove(selectedItems, idx)
					RefreshSelectedItems()
				end
			end

			-- Input pour le poids directement sous la carte
			local weightLabel = vgui.Create("DLabel", cardContainer)
			weightLabel:SetPos(5, cardH + 10)
			weightLabel:SetSize(40, 20)
			weightLabel:SetText("Poids:")
			weightLabel:SetTextColor(Color(255, 255, 255))

			local weightEntry = vgui.Create("DTextEntry", cardContainer)
			weightEntry:SetPos(45, cardH + 8)
			weightEntry:SetSize(cardW - 35, 22)
			weightEntry:SetValue(tostring(item.weight))
			weightEntry:SetNumeric(true)
			weightEntry.OnChange = function(self)
				item.weight = tonumber(self:GetValue()) or 1
			end

			self:Add(cardContainer)
		end
	end

	-- Panel bas - Import et génération
	local bottomPanel = vgui.Create("DPanel", frame)
	bottomPanel:SetPos(420, frameH - 160)
	bottomPanel:SetSize(560, 150)
	bottomPanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(50, 50, 50))
	end

	local importEntry = vgui.Create("DTextEntry", bottomPanel)
	importEntry:SetPos(10, 10)
	importEntry:SetSize(540, 60)
	importEntry:SetMultiline(true)
	importEntry:SetPlaceholderText("Collez votre config ici (items = { {\"id\", weight}, ... })")

	local importButton = vgui.Create("DButton", bottomPanel)
	importButton:SetPos(10, 80)
	importButton:SetSize(170, 30)
	importButton:SetText("Charger la config")
	importButton.Paint = function(self, w, h)
		local col = self:IsHovered() and Color(70, 130, 180) or Color(60, 120, 170)
		draw.RoundedBox(4, 0, 0, w, h, col)
		draw.SimpleText("Charger la config", "DermaDefaultBold", w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	importButton.DoClick = function()
		local text = importEntry:GetValue()
		if not text or text == "" then
			LocalPlayer():ChatPrint("Aucune config à importer !")
			return
		end

		local newItems = {}
		
		for itemID, weight in string.gmatch(text, '{%s*"([^"]+)"%s*,%s*([%d%.]+)%s*}') do
			local w = tonumber(weight)
			if itemID and w then
				table.insert(newItems, {id = itemID, weight = w})
			end
		end

		if #newItems == 0 then
			LocalPlayer():ChatPrint("Aucun item trouvé dans la config !")
			return
		end

		selectedItems = newItems
		RefreshSelectedItems()
		LocalPlayer():ChatPrint(#newItems .. " items importés avec succès !")
	end

	local clearButton = vgui.Create("DButton", bottomPanel)
	clearButton:SetPos(190, 80)
	clearButton:SetSize(170, 30)
	clearButton:SetText("Effacer tout")
	clearButton.Paint = function(self, w, h)
		local col = self:IsHovered() and Color(180, 70, 70) or Color(160, 60, 60)
		draw.RoundedBox(4, 0, 0, w, h, col)
		draw.SimpleText("Effacer tout", "DermaDefaultBold", w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	clearButton.DoClick = function()
		selectedItems = {}
		RefreshSelectedItems()
		LocalPlayer():ChatPrint("Items effacés !")
	end

	local generateButton = vgui.Create("DButton", bottomPanel)
	generateButton:SetPos(370, 80)
	generateButton:SetSize(180, 30)
	generateButton:SetText("Générer le code")
	generateButton.Paint = function(self, w, h)
		local col = self:IsHovered() and Color(70, 180, 100) or Color(58, 209, 121)
		draw.RoundedBox(4, 0, 0, w, h, col)
		draw.SimpleText("Générer le code", "DermaDefaultBold", w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	generateButton.DoClick = function()
		if #selectedItems == 0 then
			LocalPlayer():ChatPrint("Aucun item sélectionné !")
			return
		end

		local totalWeight = 0
		for _, item in ipairs(selectedItems) do
			totalWeight = totalWeight + (item.weight or 1)
		end

		local normalizedItems = {}
		for _, item in ipairs(selectedItems) do
			local normalizedWeight = (item.weight / totalWeight) * 100
			table.insert(normalizedItems, {
				id = item.id,
				weight = math.Round(normalizedWeight, 2)
			})
		end

		local itemsCode = {}
		table.insert(itemsCode, "\titems = {")
		
		table.sort(normalizedItems, function(a, b)
			return a.weight < b.weight
		end)
		
		for _, item in ipairs(normalizedItems) do
			table.insert(itemsCode, string.format('\t\t{"%s", %s},', item.id, tostring(item.weight)))
		end
		
		table.insert(itemsCode, "\t},")
		
		local itemsString = table.concat(itemsCode, "\n")

		SetClipboardText(itemsString)
		LocalPlayer():ChatPrint("Code des items copié dans le presse-papier !")
	end

	-- Panel stats
	local statsPanel = vgui.Create("DPanel", frame)
	statsPanel:SetPos(990, 30)
	statsPanel:SetSize(400, frameH - 40)
	statsPanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(45, 45, 45))
		draw.SimpleText("Statistiques", "DermaDefaultBold", w/2, 15, Color(255, 255, 255), TEXT_ALIGN_CENTER)
		
		local totalWeight = 0
		for _, item in ipairs(selectedItems) do
			totalWeight = totalWeight + (item.weight or 1)
		end
		
		draw.SimpleText("Nombre d'items: " .. #selectedItems, "DermaDefault", 20, 50, Color(200, 200, 200))
		draw.SimpleText("Poids total: " .. totalWeight, "DermaDefault", 20, 70, Color(200, 200, 200))
		
		if #selectedItems > 0 then
			draw.SimpleText("Probabilités:", "DermaDefaultBold", 20, 100, Color(255, 255, 255))
			
			local sortedItems = {}
			for _, item in ipairs(selectedItems) do
				table.insert(sortedItems, {id = item.id, weight = item.weight, percent = (item.weight / totalWeight) * 100})
			end
			table.sort(sortedItems, function(a, b) return a.percent > b.percent end)
			
			local yPos = 120
			for i, item in ipairs(sortedItems) do
				if yPos > h - 30 then break end
				local itemData = LYGShop.config.items[item.id]
				local name = itemData and itemData.name or item.id
				if #name > 25 then name = string.sub(name, 1, 22) .. "..." end
				draw.SimpleText(string.format("%s: %.2f%%", name, item.percent), "DermaDefault", 20, yPos, Color(180, 180, 180))
				yPos = yPos + 18
			end
		end
	end

	-- Timer pour rafraîchir les stats
	timer.Create("BoxMakerStatsRefresh", 0.5, 0, function()
		if IsValid(statsPanel) then
			statsPanel:InvalidateLayout()
		else
			timer.Remove("BoxMakerStatsRefresh")
		end
	end)

	frame.OnClose = function()
		timer.Remove("BoxMakerStatsRefresh")
	end
end)

