--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_deathcard.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:54: in main chunk
]]

local function SendEquipDeathCard(cardID)
	net.Start("LYGShop:EquipDeathCard")
	net.WriteString(cardID or "")
	net.SendToServer()
end

local currentDeathCards = {}
local equippedDeathCard = ""

net.Receive("LYGShop:FetchDeathCards", function()
	currentDeathCards = {}
	local count = net.ReadUInt(8)
	equippedDeathCard = net.ReadString()
	local open = net.ReadBool()

	for i = 1, count do
		local card_id = net.ReadString()
		currentDeathCards[card_id] = true
	end

	if not IsValid(LYGShop.mainFrame) then return end
	if open then
		LYGShop.OpenDeathCards(LYGShop.mainFrame)
	end
end)

local function CreateGifPanel(parent, url, w, h)
	local html = vgui.Create("DHTML", parent)
	html:SetSize(w, h)
	html:SetHTML([[
		<html>
		<head>
			<style>
				* { margin: 0; padding: 0; overflow: hidden; }
				body { 
					background: #2a2a2a;
					border-radius: 6px;
					width: 100%;
					height: 100%;
				}
				img { 
					width: 100%;
					height: 100%;
					object-fit: cover;
					border-radius: 6px;
				}
			</style>
		</head>
		<body>
			<img src="]] .. url .. [[" />
		</body>
		</html>
	]])
	return html
end

local function ShowDeathCardMenu(card, refreshCallback)
	local menu = DermaMenu()
	menu.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(36, 36, 36, 245))
	end
	
	if card.cardID == equippedDeathCard then
		local unequip = menu:AddOption("", function()
			SendEquipDeathCard("")
			equippedDeathCard = ""
			if refreshCallback then refreshCallback() end
		end)
		unequip:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
		unequip:SetTextColor(color_white)
		unequip.Paint = function(self, w, h)
			local col = self:IsHovered() and Color(255, 94, 94) or Color(245, 84, 84)
			draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
			draw.SimpleText("Déséquiper", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	else
		local equip = menu:AddOption("", function()
			SendEquipDeathCard(card.cardID)
			equippedDeathCard = card.cardID
			if refreshCallback then refreshCallback() end
		end)
		equip:SetFont(EPLIB.Fonts.Get(4, "Gotham Bold", true))
		equip:SetTextColor(color_white)
		equip.Paint = function(self, w, h)
			local col = self:IsHovered() and Color(94, 255, 142) or Color(84, 245, 132)
			draw.RoundedBox(4, 2, 2, w - 4, h - 4, col)
			draw.SimpleText("Équiper", EPLIB.Fonts.Get(4, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	end
	
	menu:Open()
end

function LYGShop.OpenDeathCards(frame)
	frame:Clear()

	local headerPanel = vgui.Create("DPanel", frame)
	headerPanel:SetSize(ss(1335), ss(40))
	headerPanel:SetPos(ss(5), ss(5))
	headerPanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(36, 36, 36))
		draw.SimpleText("CARTES DE MORT", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(15), h / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText("Clic droit pour équiper/déséquiper", EPLIB.Fonts.Get(4, "Gotham Bold", true), w - ss(15), h / 2, Color(180, 180, 180), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
	end

	local scrollPanel = vgui.Create("DScrollPanel", frame)
	scrollPanel:SetSize(ss(1335), ss(590))
	scrollPanel:SetPos(ss(5), ss(50))

	local sbar = scrollPanel:GetVBar()
	sbar:SetWide(ss(5))
	sbar.Paint = function() end
	sbar.btnUp.Paint = function() end
	sbar.btnDown.Paint = function() end
	sbar.btnGrip.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, Color(100, 100, 100))
	end

	local cardW, cardH = ss(180), ss(220)
	local cardsPerRow = 7
	local padding = ss(10)
	local xStart, yStart = ss(5), ss(5)
	local canvas = scrollPanel:GetCanvas()

	local i = 0
	for cardID, _ in pairs(currentDeathCards) do
		local item = LYGShop.config.items[cardID]
		if not item or item.type ~= "deathcard" then continue end

		local row = math.floor(i / cardsPerRow)
		local col = i % cardsPerRow
		local x = xStart + col * (cardW + padding)
		local y = yStart + row * (cardH + padding)

		local card = vgui.Create("DButton", canvas)
		card:SetSize(cardW, cardH)
		card:SetPos(x, y)
		card:SetText("")
		card:SetCursor("hand")
		card.cardID = cardID

		local rarity = LYGShop.config.rarity[item.rarity]

		card.Paint = function(self, w, h)
			local isEquipped = cardID == equippedDeathCard
			
			
			draw.RoundedBox(8, 0, 0, w, h, Color(80, 80, 80, 220))
			draw.RoundedBox(6, 0, 2, w, h - 2, rarity and rarity.color or Color(80, 80, 80))
			draw.RoundedBox(6, 0, 0, w, h - 2, Color(56, 56, 56))
			
			EPLIB.UI.drawRoundedMaterial(0, 0, w, h - 2, 6, Material("gui/gradient_up"), ColorAlpha(rarity and rarity.color or Color(80,80,80), 80), w, h - 2)
		end

		local gifPanel = CreateGifPanel(card, item.gif, cardW - ss(10), cardH - ss(50))
		gifPanel:SetPos(ss(5), ss(5))
		gifPanel:SetZPos(10)
		gifPanel:SetMouseInputEnabled(false)

		local labelPanel = vgui.Create("DPanel", card)
		labelPanel:SetSize(cardW, ss(40))
		labelPanel:SetPos(0, cardH - ss(40))
		labelPanel:SetZPos(20)
		labelPanel:SetMouseInputEnabled(false)
		labelPanel.Paint = function(self, w, h)
			draw.SimpleText(item.name or "", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, ss(12), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		card.DoRightClick = function()
			ShowDeathCardMenu(card, function()
				frame:Clear()
				timer.Simple(0.1, function()
					if IsValid(frame) then
						LYGShop.OpenDeathCards(frame)
					end
				end)
			end)
		end

		card.DoClick = function()
			LYGShop.OpenDeathCardPreview(item)
		end

		i = i + 1
	end

	if i == 0 then
		local noCards = vgui.Create("DPanel", canvas)
		noCards:SetSize(ss(400), ss(100))
		noCards:SetPos((ss(1335) - ss(400)) / 2, ss(50))
		noCards.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 0, w, h, Color(46, 46, 46))
			draw.SimpleText("Aucune carte de mort", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, Color(180, 180, 180), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	end

	local deathScreenW, deathScreenH = ss(1335), ss(110)
	local deathScreenPreview = vgui.Create("DPanel", frame)
	deathScreenPreview:SetSize(deathScreenW, deathScreenH)
	deathScreenPreview:SetPos(ss(5), ss(645))

	local equippedItem = equippedDeathCard ~= "" and LYGShop.config.items[equippedDeathCard] or nil
	local equippedRarity = equippedItem and LYGShop.config.rarity[equippedItem.rarity] or nil

	local cardW, cardH = ss(350), ss(90)
	local cardX = deathScreenW / 2 - cardW / 2
	local cardY = ss(10)

	deathScreenPreview.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(36, 36, 36))

		if not equippedItem then
			draw.RoundedBox(6, cardX, cardY, cardW, cardH, Color(50, 50, 50, 240))
			draw.SimpleText("Aucune carte équipée", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, cardY + cardH / 2, Color(120, 120, 120), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		draw.SimpleText("PREVIEW", EPLIB.Fonts.Get(3.5, "Gotham Bold", true), ss(8), ss(8), Color(87, 210, 140), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
	end

	if equippedItem then
		local gifBg = CreateGifPanel(deathScreenPreview, equippedItem.gif, cardW, cardH)
		gifBg:SetPos(cardX, cardY)
		gifBg:SetZPos(5)

		local cardOverlay = vgui.Create("DPanel", deathScreenPreview)
		cardOverlay:SetSize(cardW, cardH)
		cardOverlay:SetPos(cardX, cardY)
		cardOverlay:SetZPos(10)
		cardOverlay.Paint = function(self, w, h)
			draw.RoundedBox(6, 0, 0, w, h, Color(0, 0, 0, 120))

			local iconSize = ss(50)
			local iconY = h / 2 - iconSize / 2
			draw.RoundedBox(iconSize / 2, ss(10), iconY, iconSize, iconSize, Color(100, 100, 100, 200))
			draw.SimpleText("?", EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(10) + iconSize / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

			draw.SimpleText("Evan Pole", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(70), h / 2 - ss(10), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

			draw.SimpleText("M4A1", EPLIB.Fonts.Get(4, "Gotham Bold", true), w - ss(10), h / 2 - ss(10), Color(200, 200, 200), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

			draw.SimpleText("76561198012345678", EPLIB.Fonts.Get(3.5, "Gotham Bold", true), ss(70), h / 2 + ss(10), Color(150, 150, 150), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end
	end
end

function LYGShop.OpenDeathCardPreview(item)
	local frame = vgui.Create("DFrame")
	frame:SetSize(ss(500), ss(400))
	frame:Center()
	frame:SetTitle("")
	frame:ShowCloseButton(false)
	frame:SetDraggable(false)
	frame:MakePopup()

	frame.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 0, w, h, Color(36, 36, 36, 250))
		draw.RoundedBox(6, ss(10), ss(10), w - ss(20), ss(40), Color(46, 46, 46))
		draw.SimpleText(item.name, EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, ss(30), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local gifPanel = CreateGifPanel(frame, item.gif, ss(400), ss(280))
	gifPanel:SetPos((ss(500) - ss(400)) / 2, ss(60))
	gifPanel:SetZPos(10)

	local closeBtn = vgui.Create("DButton", frame)
	closeBtn:SetSize(ss(100), ss(35))
	closeBtn:SetPos((ss(500) - ss(100)) / 2, ss(355))
	closeBtn:SetText("")
	closeBtn.Paint = function(self, w, h)
		local col = self:IsHovered() and Color(255, 94, 94) or Color(245, 84, 84)
		draw.RoundedBox(4, 0, 0, w, h, col)
		draw.SimpleText("Fermer", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	closeBtn.DoClick = function()
		frame:Close()
	end
end
