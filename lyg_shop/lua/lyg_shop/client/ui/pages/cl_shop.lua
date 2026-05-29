--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/cl_shop.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:49: in main chunk
]]

LYGShop.UI = LYGShop.UI or {}

local defaultColor = Color(255, 0, 0, 253)
local gray24 = Color(24, 24, 24)
local gray80 = Color(80, 80, 80)
local gradient = Material("gui/gradient_up")

EPLIB.Materials.Set("lygshop:npc1", "lyg/other/npc1.png")
EPLIB.Materials.Set("lygshop:npc2", "lyg/other/npc2.png")
EPLIB.Materials.Set("lygshop:npc3", "lyg/other/npc3.png")

function LYGShop.OpenShop(frame)
	frame.Paint = function(self, w, h)
		-- draw.RoundedBox(6, 0, 0, w, h, gray24)

		
		-- draw.RoundedBox(6, ss(20), ss(10), ss(1305), ss(54), Color(39, 39, 39))
		-- draw.SimpleText("Boutique", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(34), ss(27), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		-- draw.SimpleText("Ici vous retrouverez tous nos box et les avantages qui leur sont attribuerdqz dqz d qz", EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(34), ss(45), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		-- draw.RoundedBox(6, ss(20), ss(76), ss(1305), ss(725), Color(46, 46, 46))
	end

	local promoPnl = vgui.Create("DPanel", frame)
	promoPnl:SetSize(ss(1345), ss(160))
	promoPnl:SetPos(ss(20), ss(0))
	promoPnl.Paint = function(self, w, h)

		draw.RoundedBox(6, 0, 0, w, h, EPLIB.Colors.Get("orange"))
		draw.RoundedBox(6, 2, 0, w-4, h, Color(66, 66, 66))
		if LYGLIB.GetMaterial(LYGShop.config.shop.promo.mat) then
			EPLIB.UI.drawRoundedMaterial( 2, 0, w-4, h, 6, LYGLIB.GetMaterial(LYGShop.config.shop.promo.mat) or "gui/gradient_up", color_white, w, ss(270))
		end

		draw.SimpleText(LYGShop.config.shop.promo.title, EPLIB.Fonts.Get(10, "Gotham Bold", true), ss(20), ss(28), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.SimpleText(LYGShop.config.shop.promo.description, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(20), ss(55), Color(255,255,255,140), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	
		surface.SetDrawColor(color_white)
		LYGLIB.DrawMaterial("lygcoin32.png", ss(20), ss(80), ss(20), ss(20))

		draw.SimpleText(LYGShop.config.shop.promo.oldprice, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(45), ss(80), EPLIB.Colors.Get("red"), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		draw.RoundedBox(6, ss(43), ss(90), ss(45), ss(2), Color(EPLIB.Colors.Get("red").r, EPLIB.Colors.Get("red").g, EPLIB.Colors.Get("red").b, 150))
		draw.SimpleText(LYGShop.config.shop.promo.price, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(90), ss(80), EPLIB.Colors.Get("green"), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

		surface.SetDrawColor(color_white)
		surface.SetMaterial(EPLIB.Materials.Get("lygshop:npc1"))
		surface.DrawTexturedRect(ss(1170), ss(20), ss(90), ss(180))
		
		surface.SetDrawColor(color_white)
		surface.SetMaterial(EPLIB.Materials.Get("lygshop:npc2"))
		surface.DrawTexturedRect(ss(1000), ss(20), ss(150), ss(190))

		
		-- Badge indisponible rouge
		draw.RoundedBox(4, ss(1180), ss(10), ss(150), ss(25), EPLIB.Colors.Get("green"))
		draw.SimpleText("DISPONIBLE", EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(1180 + 75), ss(22), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

	end

	local buyButton = vgui.Create("DButton", promoPnl)
	buyButton:SetSize(ss(200), ss(35))
	buyButton:SetPos(ss(20), ss(110))
	buyButton:SetText("")
	buyButton.DoClick = function()
		LYGShop.OpenBuyPreviewFrame(LYGShop.config.shop.promo)
	end
	buyButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(65, 151, 102))
		if self:IsHovered() then
			draw.RoundedBox(4, 0, 0, w, h-3, Color(80, 165, 117))
		else
			draw.RoundedBox(4, 0, 0, w, h-3, Color(87, 210, 140))
		end
		draw.SimpleText("Acheter", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local helpButton = vgui.Create("DButton", promoPnl)
	helpButton:SetSize(ss(100), ss(35))
	helpButton:SetPos(ss(230), ss(110))
	helpButton:SetText("")
	helpButton.DoClick = function()
		LYGShop.OpenBuyPreviewFrame(LYGShop.config.shop.promo)
	end
	helpButton.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 3, w, h, Color(122, 122, 122))
		if self:IsHovered() then
			draw.RoundedBox(4, 0, 0, w, h-3, Color(124, 124, 124))
		else
			draw.RoundedBox(4, 0, 0, w, h-3, Color(155, 155, 155))
		end
		draw.SimpleText("INFO", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local navPnl = vgui.Create("DPanel", frame)
	navPnl:SetSize(ss(1345), ss(55))
	navPnl:SetPos(ss(20), ss(170))
	navPnl.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(39, 39, 39))
	end

	LYGShop.UI.dataPanel = vgui.Create("DPanel", frame)
	LYGShop.UI.dataPanel:SetSize(ss(1345), ss(505))
	LYGShop.UI.dataPanel:SetPos(ss(20), ss(235))
	LYGShop.UI.dataPanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(46, 46, 46))
	end

	local buttonData = {
		{ label = "Grades", onClick = function() LYGShop.UI.OpenRanks(LYGShop.UI.dataPanel) end },
		{ label = "Voitures", onClick = function() LYGShop.UI.OpenCars(LYGShop.UI.dataPanel) end },
		{ label = "Box", onClick = function() LYGShop.UI.OpenBoxes(LYGShop.UI.dataPanel) end },
		{ label = "Abonnement", onClick = function() LYGShop.UI.OpenSubscribe(LYGShop.UI.dataPanel) end },
		{ label = "Pack", onClick = function() LYGShop.UI.OpenOther(LYGShop.UI.dataPanel) end },
		{ label = "Offres Limitées", onClick = function() LYGShop.UI.OpenLimitedOffers(LYGShop.UI.dataPanel) end, special = true }
	}

	local buttonWidth, buttonHeight = ss(140), ss(40)
	local spacing = ss(10)
	local totalWidth = #buttonData * buttonWidth + (#buttonData - 1) * spacing
	local startX = (navPnl:GetWide() - totalWidth) / 2
	local yPos = (navPnl:GetTall() - buttonHeight) / 2 + ss(1)

	for i, data in ipairs(buttonData) do
		local btn = vgui.Create("DButton", navPnl)
		btn:SetSize(buttonWidth, buttonHeight)
		btn:SetPos(startX + (i - 1) * (buttonWidth + spacing), yPos)
		btn:SetText("")
		btn.DoClick = function()
			LYGShop.UI.dataPanel:Clear()
			if data.onClick then
				data.onClick()
			end
		end
		btn.Paint = function(self, w, h)
			if data.special then
				-- Bouton spécial pour offres limitées
				local pulse = math.abs(math.sin(CurTime() * 2))
				if self:IsHovered() then
					draw.RoundedBox(4, 0, 0, w, h, Color(255, 80, 80))
				else
					draw.RoundedBox(4, 0, 0, w, h, Color(200 + pulse * 55, 50, 50))
				end
			elseif self:IsHovered() then
				draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
			else
				draw.RoundedBox(4, 0, 0, w, h, Color(66, 66, 66))
			end
			draw.SimpleText(string.upper(data.label), EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	end

	LYGShop.UI.OpenRanks(LYGShop.UI.dataPanel)
end

