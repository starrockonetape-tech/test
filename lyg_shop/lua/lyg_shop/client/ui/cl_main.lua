--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/ui/cl_main.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:47: in main chunk
]]

LYGShop = LYGShop or {}
LYGShop.frame = LYGShop.frame or nil

EPLIB.Materials.Set("box", "lyg/icons/box.png")
EPLIB.Materials.Set("camo", "lyg/icons/camo.png")
EPLIB.Materials.Set("dance", "lyg/icons/dance.png")

local pages = {
	["shop"] = {
		mat = "cart.png",
		name = "Shop",
		func = function(frame)
			LYGShop.OpenShop(frame)
		end
	},
	["inventory"] = {
		mat = "albums.png",
		name = "Inventaire",
		func = function(frame)
			net.Start("LYGShop:FetchInv")
			net.SendToServer()
		end
	}
}

local pagesFooter = {
	["camo"] = {
		mat = "camo.png",
		name = "Skin d'armes",
		func = function(frame)
			net.Start("LYGShop:FetchCamo")
			net.SendToServer()
		end
	},

	["dance"] = {
		mat = "dance.png",
		name = "Danses",
		func = function(frame)
			net.Start("LYGShop:FetchDances")
			net.SendToServer()
		end
	},

	["deathcard"] = {
		mat = "skull-sharp.png",
		name = "Cartes de mort",
		func = function(frame)
			net.Start("LYGShop:FetchDeathCards")
			net.SendToServer()
		end
	},
	["market"] = {
		mat = "pricetags-sharp.png",
		name = "Market",
		func = function(frame)
			net.Start("LYGShop:Market:Fetch")
			net.SendToServer()
		end
	}
}



local coins = 0

function LYGShop.OpenMenu()
	if IsValid(LYGShop.frame) then
		LYGShop.frame:Remove()
	end

	net.Start("LYGShop:GetCoins")
	net.SendToServer()

	LYGShop.frame = vgui.Create("DFrame")
	LYGShop.frame:SetSize(ss(1471), ss(823))
	LYGShop.frame:Center()
	LYGShop.frame:SetTitle("")
	LYGShop.frame:MakePopup()
	LYGShop.frame:ShowCloseButton(false)

	LYGShop.frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 225))
		draw.RoundedBox(6, 0, 0, ss(1526), ss(44), Color(46, 46, 46, 140))
		--page title
		draw.RoundedBox(6, ss(8), ss(6), ss(181), ss(30), Color(31, 31, 31))
		draw.SimpleText("Boutique", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(95), ss(21), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		-- navbar
		draw.RoundedBox(8, ss(12), ss(54), ss(78), ss(758), Color(255, 123, 0))
		draw.RoundedBox(6, ss(12), ss(56), ss(78), ss(754), Color(46, 46, 46))

		-- coins
		draw.RoundedBox(6, ss(1240), ss(6), ss(94), ss(30), Color(31, 31, 31))
		draw.SimpleText(coins, EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(1250), ss(19.5), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

		surface.SetDrawColor(color_white)
		LYGLIB.DrawMaterial("lygcoin32.png", ss(1310), ss(12), ss(20), ss(20))

	end

	local closeButton = vgui.Create("DButton", LYGShop.frame)
	closeButton:SetSize(ss(30), ss(30))
	closeButton:SetPos(ss(1433), ss(7))
	closeButton:SetText("✖")
	closeButton:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
	closeButton:SetTextColor(color_white)

	closeButton.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
		else
			draw.RoundedBox(4, 0, 0, w, h, EPLIB.Colors.Get("orange"))
		end
	end

	closeButton.DoClick = function()
		LYGShop.frame:Close()
		LYGShop.frame = nil
	end

	local buycoinsButton = vgui.Create("DButton", LYGShop.frame)
	buycoinsButton:SetSize(ss(30), ss(30))
	buycoinsButton:SetPos(ss(1340), ss(6))
	buycoinsButton:SetText("")
	buycoinsButton:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
	buycoinsButton:SetTextColor(color_white)

	buycoinsButton.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(4, 0, 0, w, h, Color(31, 31, 31))
		else
			draw.RoundedBox(4, 0, 0, w, h, Color(31, 31, 31))
		end
		surface.SetDrawColor(color_white)
		LYGLIB.DrawMaterial("add-sharp.png", ss(6), ss(6), ss(20), ss(20))

	end

	buycoinsButton.DoClick = function()
		LYGUI.sendNotification("Vous pouvez directement prendre vos coins dans notre boutique https://liveyourgame.fr/tebex", EPLIB.Colors.Get("orange"))
		gui.OpenURL("https://liveyourgame.fr/tebex")
	end

	local historyButton = vgui.Create("DButton", LYGShop.frame)
	historyButton:SetSize(ss(30), ss(30))
	historyButton:SetPos(ss(1380), ss(6))
	historyButton:SetText("")
	historyButton:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
	historyButton:SetTextColor(color_white)

	historyButton.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(4, 0, 0, w, h, Color(31, 31, 31))
		else
			draw.RoundedBox(4, 0, 0, w, h, Color(31, 31, 31))
		end
		surface.SetDrawColor(color_white)
		LYGLIB.DrawMaterial("bag-check-sharp.png", ss(6), ss(6), ss(20), ss(20))

	end

	historyButton.DoClick = function()
		LYGShop.OpenBuyHistory(LYGShop.mainFrame)
	end

	-- main frame
	local mainFrame = vgui.Create("DPanel", LYGShop.frame)
	mainFrame:SetSize(ss(1379), ss(756))
	mainFrame:SetPos(ss(90), ss(55))

	LYGShop.mainFrame = mainFrame

	-- navbar
	local navY = ss(64)
	local navH = ss(60)
	local navW = ss(60)
	local navPad = ss(10)

	local i = 0
	for k, v in pairs(pages) do
		local btn = vgui.Create("DButton", LYGShop.frame)
		btn:SetSize(navW, navH)
		btn:SetPos(ss(12) + navPad, navY + i * (navH + navPad))
		btn:SetText("")

		btn.Paint = function(self, w, h)
			if self:IsHovered() then
				draw.RoundedBox(6, 0, 0, w, h, EPLIB.Colors.Get("orange"))
			else
				draw.RoundedBox(6, 0, 0, w, h, Color(68, 68, 68))
			end
			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial(v.mat, ss(8), ss(8), ss(45), ss(45))
		end

		btn.DoClick = function()
			mainFrame:Clear()
			mainFrame.Paint = function() end

			if v.func then v.func(mainFrame) end
		end

		i = i + 1
	end

	local bottomNavH = ss(60)
	local bottomNavW = ss(60)
	local bottomNavPad = ss(10)

	local startY = ss(800) - bottomNavH

	local j = 0
	for k, v in pairs(pagesFooter) do
		local btn = vgui.Create("DButton", LYGShop.frame)
		btn:SetSize(bottomNavW, bottomNavH)
		btn:SetPos(ss(12) + bottomNavPad, startY - j * (bottomNavH + bottomNavPad))
		btn:SetText("")

		btn.Paint = function(self, w, h)
			if self:IsHovered() then
				draw.RoundedBox(6, 0, 0, w, h, EPLIB.Colors.Get("orange"))
			else
				draw.RoundedBox(6, 0, 0, w, h, Color(68, 68, 68))
			end

			surface.SetDrawColor(color_white)
			LYGLIB.DrawMaterial(v.mat, ss(8), ss(8), ss(45), ss(45))

		end

		btn.DoClick = function()
			mainFrame:Clear()
			mainFrame.Paint = function() end

			if v.func then v.func(mainFrame) end
		end

		j = j + 1
	end

	LYGShop.OpenShop(mainFrame)
end
-- LYGShop.OpenMenu()
hook.Add("OnPlayerChat", "LYGSHOP_OpenMenu", function(ply, text)
	if ply == LocalPlayer() and text:lower() == "!lygshop" then
		LYGShop.OpenMenu()
		return true
	end
end)

net.Receive("LYGShop:GetCoins", function()
	coins = net.ReadUInt(24)
end)
