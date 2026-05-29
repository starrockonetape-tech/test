--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/pages/shop/cl_buy.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:65: in main chunk
]]

LYGShop.PreviewBuy = LYGShop.PreviewBuy or {}
LYGShop.PreviewBuy.ScrollPanel = LYGShop.PreviewBuy.ScrollPanel or {}


function LYGShop.OpenBuyPreviewFrame(itemid)
	if LYGShop.PreviewBuy and IsValid(LYGShop.PreviewBuy) then
		LYGShop.PreviewBuy:Close()
		LYGShop.PreviewBuy = nil
	end

	LYGShop.PreviewBuy = vgui.Create("DFrame")
	LYGShop.PreviewBuy:SetSize(ss(918), ss(540))
	LYGShop.PreviewBuy:Center()
	LYGShop.PreviewBuy:SetTitle("")
	LYGShop.PreviewBuy:SetDraggable(true)
	LYGShop.PreviewBuy:MakePopup()
	LYGShop.PreviewBuy:ShowCloseButton(false)
	LYGShop.PreviewBuy.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(44, 44, 44))
		draw.RoundedBox(6, 0, 0, ss(918), ss(34), Color(27, 27, 27, 140))
		draw.SimpleText("Aperçu", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(15), ss(16), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	LYGShop.PreviewBuy.ScrollPanel = vgui.Create("DScrollPanel", LYGShop.PreviewBuy)
	LYGShop.PreviewBuy.ScrollPanel:SetSize(ss(918), ss(466))
	LYGShop.PreviewBuy.ScrollPanel:SetPos(ss(0), ss(48)) 

	local scrollbar = LYGShop.PreviewBuy.ScrollPanel:GetVBar()
	scrollbar:SetWide(ss(5))
	scrollbar.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, ss(2.5), w, h - ss(5), Color(27, 27, 27))
	end
	scrollbar.btnUp.Paint = function() end
	scrollbar.btnDown.Paint = function() end
	scrollbar.btnGrip.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
	end

	local content = vgui.Create("DPanel", LYGShop.PreviewBuy.ScrollPanel)
	content:SetSize(ss(880), ss(1200))
	content.Paint = function(self, w, h)
		itemid.frameInfo(self, w, h)
	end

	local closeButton = vgui.Create("DButton", LYGShop.PreviewBuy)
	closeButton:SetSize(ss(23), ss(23))
	closeButton:SetPos(ss(889), ss(6))
	closeButton:SetText("✖")
	closeButton:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
	closeButton:SetTextColor(color_white)
	closeButton.Paint = function(self, w, h)
		draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
	end
	closeButton.DoClick = function()
		LYGShop.PreviewBuy:Close()
		LYGShop.PreviewBuy = nil
	end


	local buyButton = vgui.Create("DButton", LYGShop.PreviewBuy)
	buyButton:SetSize(ss(360), ss(55))
	buyButton:SetPos(ss(515), ss(470))
	buyButton:SetText("")
	buyButton.DoClick = function()
		itemid.onClick()
		LYGShop.PreviewBuy:Close()
	end
	buyButton.Paint = function(self, w, h)
			draw.RoundedBox(8, 0, 3, w, h, Color(65, 151, 102))
		if self:IsHovered() then
			draw.RoundedBox(4, 0, 0, w, h-3, Color(80, 165, 117))
		else
			draw.RoundedBox(4, 0, 0, w, h-3, Color(87, 210, 140))
		end
		draw.SimpleText("Acheter", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

end

function LYGShop.OpenBuyPreview(typeid, itemid)
	if typeid == "vip" then
		LYGShop.OpenBuyPreviewFrame(LYGShop.config.shop.ranks[itemid])
		return
	end

	if typeid == "pack" then
		LYGShop.OpenBuyPreviewFrame(LYGShop.config.shop.packs[itemid])
		return
	end
end
