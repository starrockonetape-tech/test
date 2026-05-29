--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/shop/cl_rank.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:60: in main chunk
]]

function LYGShop.UI.OpenRanks(dataPanel)

	local cardWidth, cardHeight = ss(420), ss(180)
	local cardSpacing = ss(20)
	local totalCardWidth = 3 * cardWidth + 2 * cardSpacing
	local startCardX = (dataPanel:GetWide() - totalCardWidth) / 2
	local cardY = ss(20)


	local i = 1

	for _, vipNum in pairs({1, 5, 6}) do
		local data = LYGShop.config.shop.ranks[vipNum]
		local price = data.price(LocalPlayer())
		local owned = data.owned(LocalPlayer())
		if price == 0 then
			price = "Possédé"
		end
		local card = vgui.Create("DPanel", dataPanel)
		card:SetSize(cardWidth, cardHeight)
		card:SetPos(startCardX + (i - 1) * (cardWidth + cardSpacing), cardY)

		card.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 0, w - 2, h, data.color or Color(31, 31, 31))
			draw.RoundedBox(6, 3, 0, w - 3, h, Color(56, 56, 56))

			draw.SimpleText(data.title, EPLIB.Fonts.Get(9, "Gotham Bold", true), ss(20), ss(30), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(data.description, EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(20), ss(45), Color(255, 255, 255, 133), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("lygcoin32.png", ss(20), ss(102), ss(20), ss(20))


			draw.SimpleText(price, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(45), ss(100), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

			surface.SetDrawColor(color_white)
			surface.SetMaterial(EPLIB.Materials.Get("holo"))
			surface.DrawTexturedRect(ss(235), ss(-15), ss(190), ss(190))

			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial(data.mat .. ".png", ss(255), ss(0), ss(150), ss(150))

		end

		local buyButton = vgui.Create("DButton", card)
		buyButton:SetSize(ss(155), ss(35))
		buyButton:SetPos(ss(20), ss(135))
		buyButton:SetText("")

		if owned then
			buyButton:SetEnabled(false)
			buyButton:SetMouseInputEnabled(false)
		end

		buyButton.DoClick = data.onClick

		buyButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(65, 151, 102))

			if self:IsHovered() or owned then
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(80, 165, 117))
			else
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(87, 210, 140))
			end

			draw.SimpleText(owned and "Possédé" or "Acheter", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		local helpButton = vgui.Create("DButton", card)
		helpButton:SetSize(ss(80), ss(35))
		helpButton:SetPos(ss(325), ss(135))
		helpButton:SetText("")

		helpButton.DoClick = function()
			LYGShop.OpenBuyPreview("vip", vipNum)
		end

		helpButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(122, 122, 122))

			if self:IsHovered() then
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(124, 124, 124))
			else
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(155, 155, 155))
			end

			draw.SimpleText("Info", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		i = i + 1
	end

	local cardWidth2, cardHeight2 = ss(640), ss(260)
	local cardSpacing2 = ss(20)
	local totalCardWidth2 = 2 * cardWidth2 + cardSpacing2
	local startCardX2 = (dataPanel:GetWide() - totalCardWidth2) / 2
	local cardY2 = ss(225)

	i = 1

	-- VIP Platinium, VIP Diamant
	for _, vipNum in pairs({7, 8}) do
		local data = LYGShop.config.shop.ranks[vipNum]
		local price = data.price(LocalPlayer())
		if price == 0 then
			price = "Possédé"
		end
		local owned = data.owned(LocalPlayer())

		local card = vgui.Create("DPanel", dataPanel)
		card:SetSize(cardWidth2, cardHeight2)
		card:SetPos(startCardX + (i - 1) * (cardWidth2 + cardSpacing2), cardY2)

		card.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 0, w - 2, h, data.color or Color(31, 31, 31))
			draw.RoundedBox(6, 3, 0, w - 3, h, Color(56, 56, 56))

			draw.SimpleText(data.title, EPLIB.Fonts.Get(12, "Gotham Bold", true), ss(30), ss(40), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(data.description, EPLIB.Fonts.Get(6.5, "Gotham Bold", true), ss(30), ss(60), Color(255, 255, 255, 133), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial("lygcoin32.png", ss(20), ss(160), ss(25), ss(25))

			draw.SimpleText(price, EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(53), ss(160), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

			surface.SetDrawColor(color_white)
			surface.SetMaterial(EPLIB.Materials.Get("holo"))
			surface.DrawTexturedRect(ss(412), ss(-30), ss(250), ss(250))

			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial(data.mat .. ".png", ss(440), ss(0), ss(200), ss(200))

		end

		local buyButton = vgui.Create("DButton", card)
		buyButton:SetSize(ss(230), ss(45))
		buyButton:SetPos(ss(20), ss(200))
		buyButton:SetText("")

		if owned then
			buyButton:SetEnabled(false)
			buyButton:SetMouseInputEnabled(false)
		end

		buyButton.DoClick = data.onClick

		buyButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(65, 151, 102))

			if self:IsHovered() or owned then
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(80, 165, 117))
			else
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(87, 210, 140))
			end

			draw.SimpleText(owned and "Possédé" or "Acheter", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		local helpButton = vgui.Create("DButton", card)
		helpButton:SetSize(ss(95), ss(45))
		helpButton:SetPos(ss(525), ss(200))
		helpButton:SetText("")
		helpButton.DoClick = function()
			LYGShop.OpenBuyPreview("vip", vipNum)
		end

		helpButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(122, 122, 122))

			if self:IsHovered() then
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(124, 124, 124))
			else
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(155, 155, 155))
			end

			draw.SimpleText("Info", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		i = i + 1
	end
end