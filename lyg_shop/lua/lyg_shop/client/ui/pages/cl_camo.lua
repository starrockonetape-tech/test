--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_camo.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:52: in main chunk
]]

local function GenerateCards(scrollPanel, data, ShowCardMenu, dropZone)
	local cardW, cardH = ss(115), ss(136)
	local cardsPerRow = 10
	local padding = ss(13)
	local xStart, yStart = 5, 5
	local i = 1

	for _, itemID in ipairs(data) do
		local item = LYGShop.config.items[itemID]
		if not item or item.type ~= "camo" then continue end

		local row = math.floor((i - 1) / cardsPerRow)
		local col = (i - 1) % cardsPerRow
		local origX = xStart + col * (cardW + padding)
		local origY = yStart + row * (cardH + padding)

		LYGShop.UI.Components.CreateCamoCard({
			parent = scrollPanel,
			width = cardW,
			height = cardH,
			x = origX,
			y = origY,
			itemID = itemID,
			enableDrag = true,
			onRightClick = ShowCardMenu
		})

		i = i + 1
	end
end

function LYGShop.OpenConfigCamo(frame, data)
	frame:Clear()

	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, ss(20), ss(10), ss(1305), ss(54), Color(39, 39, 39))
		draw.SimpleText("Skins d'armes", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(34), ss(27), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Ici vous retrouverez vos skins d'armes", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(34), ss(45), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.RoundedBox(6, ss(20), ss(76), ss(1305), ss(725), Color(46, 46, 46))
	end

	local scrollpanel = vgui.Create("DScrollPanel", frame)
	scrollpanel:SetSize(ss(1279), ss(305))
	scrollpanel:SetPos(ss(35), ss(92))
	scrollpanel.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(42, 42, 42))
	end

	local vbar = scrollpanel:GetVBar()
	vbar:SetWide(0)
	vbar.Paint = function() end
	vbar.btnUp.Paint = function() end
	vbar.btnDown.Paint = function() end
	vbar.btnGrip.Paint = function() end

	local modelSizeW, modelSizeH = ss(980), ss(310)
	local modelX = ss(35)
	local modelY = ss(420)

	local weaponModel = vgui.Create("DModelPanel", frame)
	weaponModel:SetSize(modelSizeW, modelSizeH)
	weaponModel:SetPos(modelX, modelY)
	weaponModel:SetModel("models/cw2/rifles/svd_world.mdl")
	weaponModel:SetFOV(40)
	weaponModel:SetCamPos(Vector(60, 60, 40))
	weaponModel:SetLookAt(Vector(10, -4, -2))
	weaponModel:SetAnimated(false)
	function weaponModel:LayoutEntity(ent) end
	local defaultMat = weaponModel.Entity:GetMaterial()

	local dropW, dropH = ss(260), ss(310)
	local dropX = modelX + modelSizeW + ss(20)
	local dropY = modelY

	local dropZone = vgui.Create("DPanel", frame)
	dropZone:SetSize(dropW, dropH)
	dropZone:SetPos(dropX, dropY)
	dropZone.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(60, 60, 60, 220))
		draw.SimpleText("Glisser le camo ici", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, Color(200, 200, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local function adaptCardToDropZone(card, dropZone)
		card:SetSize(dropZone:GetWide() - 20, dropZone:GetTall() - 20)
	end

	local function resetCardSize(card)
		card:SetSize(card.origW, card.origH)
	end

	local function ShowCardMenu(card)
		local menu = DermaMenu()
		menu.Paint = function(self, w, h)
			draw.RoundedBox(4, 0, 0, w, h, Color(36, 36, 36, 245))
		end
		local parent = card:GetParent()
		if parent == dropZone then
			local unequip = menu:AddOption("", function()
				card:SetParent(card.origParent)
				card:SetPos(card.origX, card.origY)
				resetCardSize(card)
				if IsValid(weaponModel.Entity) then
					weaponModel.Entity:SetMaterial(defaultMat)
				end
			end)
			unequip:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
			unequip:SetTextColor(Color(255, 255, 255))
			unequip.Paint = function(self, w, h)
				local col = self:IsHovered() and Color(255, 94, 94) or Color(245, 84, 84)
				draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
				draw.SimpleText("Déséquiper", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			end
		else
			if #dropZone:GetChildren() == 0 then
				local equip = menu:AddOption("", function()
					card:SetParent(dropZone)
					local cx = (dropZone:GetWide() - (dropZone:GetWide() - 20)) / 2
					local cy = (dropZone:GetTall() - (dropZone:GetTall() - 20)) / 2
					card:SetPos(cx, cy)
					adaptCardToDropZone(card, dropZone)
					local camoMat = LYGShop.config.items[card.itemID].mat
					if camoMat and IsValid(weaponModel.Entity) then
						weaponModel.Entity:SetMaterial(camoMat)
					end
				end)
				equip:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
				equip:SetTextColor(Color(255, 255, 255))
				equip.Paint = function(self, w, h)
					local col = self:IsHovered() and Color(94, 255, 142) or Color(84, 245, 132)
					draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
					draw.SimpleText("Équiper", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				end
			end
		end
		menu:Open()
	end

	GenerateCards(scrollpanel, data, ShowCardMenu, dropZone)

	local activeCamoMat = LocalPlayer():GetEPLibNWVar("camo", nil)
	if activeCamoMat then
		for _, card in ipairs(scrollpanel:GetCanvas():GetChildren()) do
			if card.itemID then
				local cfg = LYGShop.config.items[card.itemID]
				-- print("Checking:", card.itemID, cfg and cfg.mat or "nil", "vs", activeCamoMat)

				if cfg and cfg.mat == activeCamoMat then
					card:SetParent(dropZone)
					local newW, newH = dropZone:GetWide() - 20, dropZone:GetTall() - 20
					local cx = (dropZone:GetWide() - newW) / 2
					local cy = (dropZone:GetTall() - newH) / 2
					card:SetPos(cx, cy)
					card:SetSize(newW, newH)

					if IsValid(weaponModel.Entity) then
						weaponModel.Entity:SetMaterial(activeCamoMat)
					end
					break
				end
			end
		end
	end


	dropZone:Receiver("CamoDrop", function(self, panels, dropped)
		if dropped then
			local card = panels[1]
			if #self:GetChildren() == 0 then
				card:SetParent(self)
				local newW, newH = self:GetWide() - 20, self:GetTall() - 20
				local cx = (self:GetWide() - newW) / 2
				local cy = (self:GetTall() - newH) / 2
				card:SetPos(cx, cy)
				card:SetSize(newW, newH)
				local camoMat = LYGShop.config.items[card.itemID].mat
				if camoMat and IsValid(weaponModel.Entity) then
					weaponModel.Entity:SetMaterial(camoMat)
				end

				net.Start("LYGShop:EquipCamo")
					net.WriteString(card.itemID)
				net.SendToServer()
			else
				card:SetParent(card.origParent)
				card:SetPos(card.origX, card.origY)
				resetCardSize(card)
			end
		end
	end)

	scrollpanel:Receiver("CamoDrop", function(self, panels, dropped)
		if dropped then
			local card = panels[1]
			card:SetParent(card.origParent)
			card:SetPos(card.origX, card.origY)
			resetCardSize(card)
			if IsValid(weaponModel.Entity) then
				weaponModel.Entity:SetMaterial(defaultMat)
			end
		end
	end)
end

net.Receive("LYGShop:FetchCamo", function()
	if not IsValid(LYGShop.mainFrame) then return end

	local camos = {}

	local count = net.ReadUInt(8)

	for i = 1, count do
		local camo_id = net.ReadString()

		table.insert(camos, camo_id)
	end

	LYGShop.OpenConfigCamo(LYGShop.mainFrame, camos)
end)
