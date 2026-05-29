--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/components/cl_item_card.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:71: in main chunk
]]

-- Composant universel pour toutes les cartes d'items
LYGShop.UI = LYGShop.UI or {}
LYGShop.UI.Components = LYGShop.UI.Components or {}

--[[
	COMPOSANT UNIVERSEL - LYGShop.UI.Components.CreateUniversalCard
	
	Ce composant unifie l'affichage de TOUS les types d'items (camo, dance, car, other, box, etc.)
	
	Paramètres:
	{
		parent = panel,              -- Panel parent (OBLIGATOIRE)
		itemID = string,             -- ID de l'item (OBLIGATOIRE si item non fourni)
		item = table,                -- Configuration de l'item (optionnel si itemID fourni)
		
		-- Affichage personnalisé
		title = string,              -- Titre personnalisé (par défaut: item.name)
		description = string,        -- Description personnalisée
		price = number,              -- Prix personnalisé (par défaut: item.price)
		
		-- Options d'affichage
		showPrice = bool,            -- Afficher le prix (défaut: true)
		showAmount = bool,           -- Afficher la quantité x2, x3... (défaut: false)
		amount = number,             -- Quantité à afficher
		
		-- Callbacks
		onClick = function,          -- Clic gauche sur la carte
		onRightClick = function,     -- Clic droit sur la carte
		
		-- Options avancées
		enableDrag = bool,           -- Activer le drag & drop (pour camos)
	}
]]
function LYGShop.UI.Components.CreateUniversalCard(params)
	if not params.parent then
		ErrorNoHalt("[LYGShop] CreateUniversalCard: parent requis\n")
		return nil
	end
	
	local item = params.item
	if not item and params.itemID then
		item = LYGShop.config.items[params.itemID]
	end
	
	if not item then
		ErrorNoHalt("[LYGShop] CreateUniversalCard: item ou itemID invalide\n")
		return nil
	end
	
	local cardW, cardH = ss(115), ss(136)
	
	if params.isMarket then
		cardW = cardW * 1.5
		cardH = cardH * 1.5
	end
	
	local rarity = LYGShop.config.rarity[item.rarity]
	local rarityColor = item.color or rarity.color or Color(80, 80, 80)
	
	local card = vgui.Create("DButton", params.parent)
	card:SetSize(cardW, cardH)
	card:SetText("")
	card:SetCursor("hand")
	
	card.itemID = params.itemID
	card.item = item
	
	card.Paint = function(self, w, h)
		
		render.SuppressEngineLighting(true)
		
		draw.RoundedBox(8, 0, 0, w, h, Color(80, 80, 80, 220))
		draw.RoundedBox(6, 0, 8, w, h - 8, rarityColor)
		draw.RoundedBox(6, 0, 0, w, h - 2, Color(56, 56, 56))
		
		EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, Material("gui/gradient_up"), ColorAlpha(rarityColor or card.item.color, 80), w, h-2)
		
		if params.isMarket then
			draw.SimpleText(
				params.title or item.name or "",
				EPLIB.Fonts.Get(4.5, "Gotham Bold", true),
				w / 2, h - ss(55),
				Color(255, 255, 255),
				TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
			)
		else
			draw.SimpleText(
				params.title or item.name or "",
				EPLIB.Fonts.Get(4.5, "Gotham Bold", true),
				w / 2, h - ss(16),
				Color(255, 255, 255),
				TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
			)
		end
		
		if params.showAmount and params.amount and params.amount > 1 then
			draw.SimpleText(
				"x" .. params.amount,
				EPLIB.Fonts.Get(4, "Gotham Bold", true),
				w - ss(8), ss(8),
				color_white,
				TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP
			)
		end
		
		if params.showPrice ~= false and (params.price or item.price) then
			local priceValue = params.price or item.price
			draw.RoundedBox(4, ss(5), ss(4), ss(90), ss(20), Color(0, 0, 0, 150))
			draw.SimpleText(DarkRP.formatMoney(priceValue):gsub("$", ""), EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(50), ss(8), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
		end
		
		render.SuppressEngineLighting(false)
	end
	
	if item.type == "camo" then
		if item.mat and item.mat ~= "" then
			local originalPaint = card.Paint
			card.Paint = function(self, w, h)
				originalPaint(self, w, h)
				
				render.SuppressEngineLighting(true)
				local mat = Material(item.mat)
				if mat then
					draw.NoTexture()
					local camoSize = w / 1.5
					local camoX = w / 2 - camoSize / 2
					local camoY = w / 6
					
					EPLIB.UI.drawRoundedMaterial(
						camoX, camoY,
						camoSize, camoSize,
						10, mat,
						Color(126, 126, 126, 82),
						camoSize,
						camoSize
					)
				end
				render.SuppressEngineLighting(false)
			end
		end
		
	elseif item.type == "dance" then
		local mdlPanel = vgui.Create("DModelPanel", card)
		mdlPanel:SetSize(cardW, cardH - ss(20))
		mdlPanel:SetPos(0, 0)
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
		card.danceStarted = false
		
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
				if IsValid(mdlPanel) and IsValid(mdlPanel.Entity) then
					mdlPanel.Entity:SetCycle(0)
				end
			end
		end
		
	elseif item.type == "car" or item.type == "other" then
		if item.mdl and item.mdl ~= "" then
			local mdlPanel = vgui.Create("DModelPanel", card)
			mdlPanel:SetSize(cardW, cardH - ss(20))
			mdlPanel:SetPos(0, 0)
			mdlPanel:SetModel(item.preview and item.preview.mdl or item.mdl)
			
			local cam = item.cam or {pos = Vector(0, 0, 0), ang = Angle(0, 0, 0), fov = 45}
			mdlPanel:SetCamPos(cam.pos)
			mdlPanel:SetLookAng(cam.ang)
			mdlPanel:SetFOV(cam.fov)
			mdlPanel:SetAnimated(false)
			mdlPanel:SetMouseInputEnabled(false)
			mdlPanel:SetKeyboardInputEnabled(false)
			
			function mdlPanel:LayoutEntity(ent) end
		end
		
	elseif item.type == "box" then
		local originalPaint = card.Paint
		card.Paint = function(self, w, h)
			originalPaint(self, w, h)
			
			surface.SetDrawColor(rarityColor.r, rarityColor.g, rarityColor.b, 50)
			draw.NoTexture()
			
			if item.camo and item.camo ~= "" then
				local camoMat = Material(item.camo)
				if camoMat then
					EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, camoMat, color_white, w, h)
				end
			else
				LYGLIB.DrawMaterial("logoalpha.png", w/2 - ss(90)/2, h/2 - ss(90)/2 - ss(10), ss(90), ss(90))
			end
		end
		
		if item.model and item.model ~= "" then

			local mdlPanel = vgui.Create("DModelPanel", card)
			mdlPanel:SetSize(cardW, cardH - ss(20))
			mdlPanel:SetPos(0, 0)
			mdlPanel:SetModel(item.model)
			mdlPanel:SetColor(item.color or color_white)
			mdlPanel:SetFOV(70)
			mdlPanel:SetCamPos(Vector(50, 30, 25))
			mdlPanel:SetLookAt(Vector(0, 0, 15))
			mdlPanel:SetAnimated(false)
			mdlPanel:SetMouseInputEnabled(false)
			mdlPanel:SetKeyboardInputEnabled(false)
			function mdlPanel:LayoutEntity(ent)
				ent:SetAngles(Angle(0, 180, 0))
			end
		end
		
	elseif item.type == "card" then
		if item.preview and item.preview.img and item.preview.img ~= "" then
			local img = vgui.Create("DImage", card)
			img:SetSize(cardW, cardH - ss(20))
			img:SetPos(0, 0)
			img:SetImage(item.preview.img)
		end

	elseif item.type == "deathcard" then
		if item.gif and item.gif ~= "" then
			local html = vgui.Create("DHTML", card)
			html:SetSize(cardW - ss(10), cardH - ss(50))
			html:SetPos(ss(5), ss(5))
			html:SetZPos(10)
			html:SetMouseInputEnabled(false)
			html:SetHTML([[
				<html>
				<head>
					<style>
						* { margin: 0; padding: 0; overflow: hidden; }
						body { 
							background: transparent;
							display: flex;
							justify-content: center;
							align-items: center;
							width: 100%;
							height: 100%;
						}
						img { 
							max-width: 100%;
							max-height: 100%;
							object-fit: contain;
						}
					</style>
				</head>
				<body>
					<img src="]] .. item.gif .. [[" />
				</body>
				</html>
			]])
		end
	end
	
	card.DoClick = function()
		if params.isMarket then return end
		
		if params.onClick then
			params.onClick(card)
		end
	end
	
	card.DoRightClick = function()
		if params.onRightClick then
			params.onRightClick(card)
		end
	end
	
	if params.isMarket and params.onInfo and params.onBuy then
		local btnY = cardH - ss(30)
		local btnSpacing = ss(5)
		local btnW = (cardW - ss(20) - btnSpacing) / 2
		
		local infoBtn = vgui.Create("DButton", card)
		infoBtn:SetSize(btnW, ss(22))
		infoBtn:SetPos(ss(10), btnY)
		infoBtn:SetText("")
		infoBtn.Paint = function(self, w, h)
			local bgColor = self:IsHovered() and Color(124, 124, 124) or Color(133, 133, 133)
			draw.RoundedBox(4, 0, 0, w, h, bgColor)
			draw.SimpleText("Info", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		infoBtn.DoClick = function()
			params.onInfo(card)
		end
		
		local buyBtn = vgui.Create("DButton", card)
		buyBtn:SetSize(btnW, ss(22))
		buyBtn:SetPos(ss(10) + btnW + btnSpacing, btnY)
		buyBtn:SetText("")
		buyBtn.Paint = function(self, w, h)
			local bgColor = self:IsHovered() and Color(45, 180, 100) or Color(58, 209, 121)
			draw.RoundedBox(4, 0, 0, w, h, bgColor)
			draw.SimpleText("Acheter", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		buyBtn.DoClick = function()
			params.onBuy(card)
		end
		
		card.infoBtn = infoBtn
		card.buyBtn = buyBtn
	end
	
	if params.enableDrag then
		card:Droppable("CamoDrop")
	end
	
	return card
end




function LYGShop.UI.Components.CreateItemCard(params)
	local card = vgui.Create("DPanel", params.parent)
	card:SetSize(params.width, params.height)
	card:SetPos(params.x or 0, params.y or 0)
	
	local cardColor = params.color or Color(31, 31, 31)
	local bgColor = Color(56, 56, 56)
	
	card.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 0, w - 2, h, cardColor)
		draw.RoundedBox(6, 3, 0, w - 3, h, bgColor)
		
		if params.title then
			draw.SimpleText(
				string.upper(params.title),
				EPLIB.Fonts.Get(9, "Gotham Bold", true),
				ss(20), ss(30),
				color_white,
				TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER
			)
		end
		
		if params.description then
			draw.SimpleText(
				params.description,
				EPLIB.Fonts.Get(5, "Gotham Bold", true),
				ss(20), ss(55),
				Color(255, 255, 255, 133),
				TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP
			)
		end
		
		if params.price then
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("lygcoin32.png", ss(20), ss(102), ss(20), ss(20))
			draw.SimpleText(
				params.price,
				EPLIB.Fonts.Get(6, "Gotham Bold", true),
				ss(45), ss(100),
				color_white,
				TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP
			)
		end
		
		if params.material then
			local matOpts = params.materialOptions or {}
			local matW = matOpts.width or ss(150)
			local matH = matOpts.height or ss(150)
			local matX = matOpts.offsetX or ss(255)
			local matY = matOpts.offsetY or ss(0)
			
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial(params.material, matX, matY, matW, matH)
		end
	end
	
	if params.model then
		local modelOpts = params.modelOptions or {}
		local modelPanel = vgui.Create("DModelPanel", card)
		modelPanel:SetModel(params.model)
		modelPanel:SetSize(modelOpts.width or ss(160), modelOpts.height or ss(120))
		modelPanel:SetPos(modelOpts.offsetX or ss(240), modelOpts.offsetY or ss(30))
		modelPanel:SetTooltip("")
		modelPanel:SetFOV(modelOpts.fov or 35)
		
		if modelOpts.modelColor then
			modelPanel:SetColor(modelOpts.modelColor)
		end
		
		if modelOpts.camPos and modelOpts.lookAt then
			modelPanel:SetCamPos(modelOpts.camPos)
			modelPanel:SetLookAt(modelOpts.lookAt)
		else
			local mn, mx = modelPanel.Entity:GetRenderBounds()
			local size = math.max(mx.x - mn.x, mx.y - mn.y, mx.z - mn.z)
			modelPanel:SetCamPos(Vector(size, size, size))
			modelPanel:SetLookAt((mn + mx) * 0.5)
		end
		
		function modelPanel:LayoutEntity(ent) return end
		
		card.ModelPanel = modelPanel
	end
	
	local buyBtnWidth = params.buyButtonWidth or ss(155)
	local infoBtnWidth = params.infoButtonWidth or ss(80)
	local buttonY = params.height - ss(45)
	local buttonSpacing = ss(10)
	
	local buyBtnX = ss(20)
	local infoBtnX = params.width - infoBtnWidth - ss(20)
	
	if not params.showInfoButton then
		buyBtnWidth = params.buyButtonWidth or ss(155)
	end
	
	local buyButton = vgui.Create("DButton", card)
	buyButton:SetSize(buyBtnWidth, ss(35))
	buyButton:SetPos(buyBtnX, buttonY)
	buyButton:SetText("")
	
	buyButton.DoClick = function()
		if not params.onBuy then return end
		
		local confirmFrame = LYGLIB.OpenTemplateFrame("Confirmation d'achat")
		confirmFrame:SetFrameSize(400, 200)
		confirmFrame:Center()
		confirmFrame:MakePopup()
		
		local messageLabel = vgui.Create("DLabel", confirmFrame)
		messageLabel:SetPos(ss(20), ss(60))
		messageLabel:SetSize(ss(360), ss(60))
		messageLabel:SetText("Êtes-vous sûr de vouloir acheter\n" .. (params.title or "cet item") .. " pour " .. (params.price or "0") .. " LYG Coins ?")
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
			local bgColor = self:IsHovered() and Color(45, 180, 100) or Color(58, 209, 121)
			draw.RoundedBox(6, 0, 0, w, h, bgColor)
			draw.SimpleText("Confirmer", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		
		function confirmBtn:DoClick()
			confirmFrame:Close()
			params.onBuy()
		end
	end
	
	buyButton.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 3, w, h, Color(65, 151, 102))
		if self:IsHovered() then
			draw.RoundedBox(4, 0, 0, w, h - 3, Color(80, 165, 117))
		else
			draw.RoundedBox(4, 0, 0, w, h - 3, Color(87, 210, 140))
		end
		draw.SimpleText(
			params.buyButtonText or "Acheter",
			EPLIB.Fonts.Get(5, "Gotham Bold", true),
			w / 2, h / 2,
			color_white,
			TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
		)
	end
	
	card.BuyButton = buyButton
	
	if params.showInfoButton and params.onInfo then
		local infoButton = vgui.Create("DButton", card)
		infoButton:SetSize(infoBtnWidth, ss(35))
		infoButton:SetPos(infoBtnX, buttonY)
		infoButton:SetText("")
		
		infoButton.DoClick = function()
			params.onInfo()
		end
		
		infoButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(122, 122, 122))
			if self:IsHovered() then
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(124, 124, 124))
			else
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(155, 155, 155))
			end
			draw.SimpleText("Info", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		
		card.InfoButton = infoButton
	end
	
	return card
end

function LYGShop.UI.Components.CreateBoxCard(params)
	local card = vgui.Create("DPanel", params.parent)
	card:SetSize(params.width, params.height)
	
	local cardColor = params.color or Color(255, 0, 0, 253)
	local gray24 = Color(24, 24, 24)
	local gradient = Material("gui/gradient_up")
	
	local camoMat
	if params.camo then
		camoMat = Material(params.camo)
	end
	
	card.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 8, w, h - 8, cardColor)
		draw.RoundedBox(8, 0, 0, w, h - 2, gray24)
		
		surface.SetDrawColor(cardColor.r, cardColor.g, cardColor.b, 50)
		draw.NoTexture()
		
		if camoMat then
			EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, camoMat, color_white, w, h)
		else
			LYGLIB.DrawMaterial("logoalpha.png", w/2 - ss(150)/2, h/2 - ss(150)/2, ss(150), ss(150))
			EPLIB.UI.drawRoundedMaterial(0, 0, w, h - 2, 8, gradient, ColorAlpha(cardColor, 80), w, h - 2)
		end
		
		if not params.hidePrice and params.price then
			if params.isCoins ~= false then
				draw.RoundedBox(4, ss(5), ss(5), ss(90), ss(20), Color(0, 0, 0, 150))
				surface.SetDrawColor(color_white)
				LYGLIB.DrawMaterial("lygcoin32.png", ss(8), ss(7), ss(16), ss(16))
				draw.SimpleText(params.price, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(28), ss(8), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			else
			draw.RoundedBox(4, ss(5), ss(5), ss(90), ss(20), Color(0, 0, 0, 150))
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("lygcoin32.png", ss(8), ss(7), ss(16), ss(16))
			draw.SimpleText(params.price, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(28), ss(8), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			end
		end
		
		draw.SimpleText(params.title or "", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, ss(164), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		draw.SimpleText(params.description or "", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, ss(182), Color(214,214,214), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	if params.model then
		card.ModelPanel = vgui.Create("DModelPanel", card)
		card.ModelPanel:SetModel(params.model)
		card.ModelPanel:SetColor(params.color)
		card.ModelPanel:SetSize(ss(140), ss(134))
		card.ModelPanel:SetPos(ss(25), ss(28))
		card.ModelPanel:SetMouseInputEnabled(false)
		card.ModelPanel:SetKeyboardInputEnabled(false)
		
		if params.modelOptions then
			card.ModelPanel:SetFOV(params.modelOptions.fov or 50)
			card.ModelPanel:SetCamPos(params.modelOptions.camPos or Vector(50, 30, 25))
			card.ModelPanel:SetLookAt(params.modelOptions.lookAt or Vector(0, 0, 15))
			
			if params.modelOptions.angles then
				card.ModelPanel.LayoutEntity = function(self, ent)
					ent:SetAngles(params.modelOptions.angles)
				end
			else
				card.ModelPanel.LayoutEntity = function(self, ent)
					ent:SetAngles(Angle(0, 180, 0))
				end
			end
		else
			card.ModelPanel:SetFOV(50)
			card.ModelPanel:SetCamPos(Vector(50, 30, 25))
			card.ModelPanel:SetLookAt(Vector(0, 0, 15))
			card.ModelPanel.LayoutEntity = function(self, ent)
				ent:SetAngles(Angle(0, 180, 0))
			end
		end
	end
	
	card.infoBtn = vgui.Create("DButton", card)
	card.infoBtn:SetSize(ss(78), ss(22))
	card.infoBtn:SetPos(ss(13), ss(200))
	card.infoBtn:SetText("")
	card.infoBtn.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(133, 133, 133))
		draw.SimpleText("Info", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	card.infoBtn.DoClick = function()
		if params.onInfo then
			params.onInfo()
		end
	end
	
	card.buyBtn = vgui.Create("DButton", card)
	card.buyBtn:SetSize(ss(78), ss(22))
	card.buyBtn:SetPos(ss(99), ss(200))
	card.buyBtn:SetText("")
	card.buyBtn.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(58, 209, 121))
		draw.SimpleText("Acheter", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	card.buyBtn.DoClick = function()
		if not params.onBuy then return end
		
		if params.hideConfirm then
			params.onBuy()
			return
		end
		
		local confirmFrame = LYGLIB.OpenTemplateFrame("Confirmation d'achat")
		confirmFrame:SetFrameSize(400, 200)
		confirmFrame:Center()
		confirmFrame:MakePopup()
		
		local messageLabel = vgui.Create("DLabel", confirmFrame)
		messageLabel:SetPos(ss(20), ss(60))
		messageLabel:SetSize(ss(360), ss(60))
		messageLabel:SetText("Êtes-vous sûr de vouloir acheter\n" .. (params.title or "cette boîte") .. " pour " .. (params.price or "0") .. " LYG Coins ?")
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
			local bgColor = self:IsHovered() and Color(45, 180, 100) or Color(58, 209, 121)
			draw.RoundedBox(6, 0, 0, w, h, bgColor)
			draw.SimpleText("Confirmer", EPLIB.Fonts.Get(5, "Gotham Bold", true), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		
		function confirmBtn:DoClick()
			confirmFrame:Close()
			params.onBuy()
		end
	end
	
	return card
end

function LYGShop.UI.Components.CreateCamoCard(params)
	local cardW, cardH = params.width or ss(115), params.height or ss(136)
	
	local card = vgui.Create("DButton", params.parent)
	card:SetSize(cardW, cardH)
	card:SetPos(params.x or 0, params.y or 0)
	card:SetText("")
	card:SetCursor("hand")
	
	card.origParent = params.parent
	card.origX = params.x or 0
	card.origY = params.y or 0
	card.origW = cardW
	card.origH = cardH
	card.itemID = params.itemID
	
	local item = LYGShop.config.items[params.itemID]
	if not item then return card end
	
	local rarity = LYGShop.config.rarity[item.rarity]
	
	card.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 0, w, h, Color(80, 80, 80, 220))
		draw.RoundedBox(6, 0, 8, w, h - 8, rarity and rarity.color or Color(80, 80, 80))
		draw.RoundedBox(6, 0, 0, w, h - 2, Color(56, 56, 56))
		EPLIB.UI.drawRoundedMaterial(0, 0, w, h-2, 6, Material("gui/gradient_up"), ColorAlpha(rarity and rarity.color or Color(80,80,80), 80), w, h-2)

		draw.SimpleText(item.name or "", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h - ss(16), Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

		if item.mat and item.mat ~= "" then
			local mat = Material(item.mat)
			if mat then
				render.SuppressEngineLighting(true)
				draw.NoTexture()
				EPLIB.UI.drawRoundedMaterial(w / 2 - (w / 1.5) / 2, w / 6, w / 1.5, w / 1.5, 10, mat, Color(126, 126, 126, 82), (w / 1.5) * item.cam.fov, (w / 1.5) * item.cam.fov)
				render.SuppressEngineLighting(false)
			end
		end
	end
	
	card.DoClick = function() end
	card.DoRightClick = function()
		if params.onRightClick then
			params.onRightClick(card)
		end
	end
	
	if params.enableDrag then
		card:Droppable("CamoDrop")
	end
	
	return card
end
