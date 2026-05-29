--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/shop/cl_subscribe.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:63: in main chunk
]]

function LYGShop.UI.OpenSubscribe(dataPanel)
	local cardWidth, cardHeight = ss(420), ss(180)
	local cardSpacing = ss(20)
	local totalCardWidth = 3 * cardWidth + 2 * cardSpacing
	local startCardX = (dataPanel:GetWide() - totalCardWidth) / 2
	local cardY = ss(20)

	local subData = LYGShop.config.shop.subs

	local i = 0
	for key, data in pairs(subData) do
		i = i + 1

		local card = vgui.Create("DPanel", dataPanel)
		card:SetSize(cardWidth, cardHeight)
		card:SetPos(startCardX + (i - 1) * (cardWidth + cardSpacing), cardY)
		card.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 0, w - 2, h, data.color or Color(31, 31, 31))
			draw.RoundedBox(6, 3, 0, w - 3, h, Color(56, 56, 56))
			draw.SimpleText(string.upper(data.title), EPLIB.Fonts.Get(9, "Gotham Bold", true), ss(20), ss(30), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
			draw.SimpleText(data.description, EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(20), ss(45), Color(255, 255, 255, 133), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
			draw.SimpleText(data.price, EPLIB.Fonts.Get(6, "Gotham Bold", true), ss(20), ss(100), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		end

		local modelPanel = vgui.Create("DModelPanel", card)
		modelPanel:SetModel(data.model)
		modelPanel:SetSize(ss(100), ss(100))
		modelPanel:SetPos(ss(300), ss(20))
		modelPanel:SetTooltip("")
		function modelPanel:LayoutEntity(ent) return end

		local mn, mx = modelPanel.Entity:GetRenderBounds()
		local size = math.max(mx.x - mn.x, mx.y - mn.y, mx.z - mn.z)
		modelPanel:SetFOV(40)
		modelPanel:SetCamPos(Vector(size, size, size))
		modelPanel:SetLookAt((mn + mx) * 0.5)

		local buyButton = vgui.Create("DButton", card)
		buyButton:SetSize(ss(155), ss(35))
		buyButton:SetPos(ss(20), ss(135))
		buyButton:SetText("")
		buyButton.DoClick = data.onClick
		buyButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(65, 151, 102))
			if self:IsHovered() then
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(80, 165, 117))
			else
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(87, 210, 140))
			end
			draw.SimpleText("S'abonner", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		local helpButton = vgui.Create("DButton", card)
		helpButton:SetSize(ss(80), ss(35))
		helpButton:SetPos(ss(325), ss(135))
		helpButton:SetText("")
		helpButton.DoClick = function()
			print("Opening rank preview for key: " .. tostring(key))
			LYGShop.OpenBuyPreviewFrame(LYGShop.config.shop.subs[key])
		end
		helpButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(122, 122, 122))
			if self:IsHovered() then
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(124, 124, 124))
			else
				draw.RoundedBox(4, 0, 0, w, h - 3, Color(155, 155, 155))
			end
			draw.SimpleText("INFO", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
	end
end
