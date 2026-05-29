--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/lygbunker/client/cl_functions.lua
	trace: addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:16: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:23: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:27: in main chunk
]]

local function RX(x) return LYGBunker.w / 1920 * x end
local function RY(y) return LYGBunker.h / 1080 * y end

local orange = Color(255, 138, 8)
local boxcolor = Color(37, 37, 37, 182)
local red = Color(252, 111, 111)
local green = Color(126, 221, 102)

local function createButton(parent, x, y, width, height, text, font, color, hoverColor, clickAction)
	local button = vgui.Create("DButton", parent)
	button:SetPos(x, y)
	button:SetSize(width, height)
	button:SetText(text)
	button:SetFont(font)

	button.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(6, 0, 0, w, h, hoverColor)
		else
			draw.RoundedBox(6, 0, 0, w, h, color)
		end
	end

	button:SetTextColor(Color(255, 255, 255))
	button.DoClick = clickAction

	return button
end

function LYGBunker:OpenBuyBunkerMenu()
	self:CloseCurrentPanel()

	local pnl = vgui.Create("EditablePanel")
	self.currentPanel = pnl
	pnl:SetSize(RX(600), RY(500))
	pnl:Center()
	pnl:MakePopup()

	function pnl.Paint(s, w, h)
		draw.RoundedBoxEx2(10, 0, 0, w, h, self:GetColor("alphagray"), RX(10), self:GetColor("orange"), true, true, true, true)
		draw.SimpleText("Achat de bunker", self:Font(), RX(20), RY(10), color_white)
	end

	local pnlW, pnlH = pnl:GetSize()

	local closeButton = pnl:Add("DButton")
	closeButton:SetSize(RX(30), RY(30))
	closeButton:SetPos(pnlW - closeButton:GetWide() - RX(10), RY(10))
	closeButton:SetText("X")
	closeButton:SetFont(self:Font())
	closeButton:SetTextColor(color_white)

	function closeButton.Paint(s, w, h)
		draw.RoundedBox(8, 0, 0, w, h, self:GetColor("red"))
	end

	function closeButton:DoClick()
		pnl:Remove()
	end

	local bunkerImage = pnl:Add("DImage")
	bunkerImage:SetSize(pnlW * 0.9, pnlH * 0.7)
	bunkerImage:CenterHorizontal()
	bunkerImage:SetY(RY(50))
	bunkerImage:SetImage("materials/icons/bunker.png")

	local priceInfo = pnl:Add("DPanel")
	priceInfo:SetSize(RX(200), RY(45))
	priceInfo:SetPos(RX(40), pnlH - priceInfo:GetTall() - RY(30))

	local price = DarkRP.formatMoney(self.Config.BunkerPrice)
	function priceInfo.Paint(s, w, h)
		surface.SetDrawColor(self:GetColor("alphagray"))
		surface.DrawRect(0, 0, w, h)

		draw.SimpleText(price, self:Font(), w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local buyButton = pnl:Add("DButton")
	buyButton:SetSize(RX(200), RY(45))
	buyButton:SetPos(pnlW - buyButton:GetWide() - RX(30), pnlH - buyButton:GetTall() - RY(30))
	buyButton:SetText("Acheter")
	buyButton:SetTextColor(color_white)
	buyButton:SetFont(self:Font())

	function buyButton.Paint(s, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:GetColor("green"))
	end

	function buyButton:DoClick()
		net.Start("LYGBunker:Buy")
			net.WriteUInt(1, 3)
		net.SendToServer()
	end
end

function LYGBunker:OpenComputerMenu(missions, metal)
	self:CloseCurrentPanel()
	local ressources = vgui.Create("EditablePanel")
	ressources:SetSize(RX(800), RY(500))
	ressources:MakePopup()
	ressources:SetX(ScrW()/2-RX(550))
	ressources:SetY(ScrH()/2-RY(250))
	local pnlW, pnlH = ressources:GetSize()

	local infoPanel = ressources:Add("DPanel")
    infoPanel:SetSize(120, pnlH * 0.1)

    function infoPanel.Paint(s, w, h)
        draw.RoundedBoxEx2(6, 0, 0, w, h, self:GetColor("alphagray"),10, self:GetColor("orange"), true, true, true, true)
        draw.SimpleText(metal or "0", self:Font(), 18, 10, color_white)
	end

	local pnl = vgui.Create("EditablePanel")
	self.currentPanel = pnl
	pnl:SetSize(RX(800), RY(500))
	pnl:Center()
	pnl:MakePopup()

	local pnlW, pnlH = pnl:GetSize()

	local tabPanel = pnl:Add("DPanel")
	tabPanel:SetSize(pnlW, pnlH * 0.1)

	function tabPanel.Paint(s, w, h)
		draw.RoundedBoxEx2(6, 0, 0, w, h, self:GetColor("alphagray"), RX(10), self:GetColor("orange"), true, true, true, true)
	end

	local closeButton = tabPanel:Add("DButton")
	closeButton:Dock(RIGHT)
	closeButton:SetWide(tabPanel:GetTall())
	closeButton:SetText("X")
	closeButton:SetFont(self:Font())
	closeButton:SetTextColor(color_white)

	function closeButton.Paint(s, w, h)
		draw.RoundedBox(6, 2, 2, w-4, h-4, self:GetColor("orange"))
	end

	function closeButton:DoClick()
		pnl:Remove()
		ressources:Remove()
	end

	local recipient = pnl:Add("DPanel")
	recipient:SetSize(pnlW, pnlH - tabPanel:GetTall() - RY(10))
	recipient:SetY(tabPanel:GetTall() + RY(10))

	function recipient.Paint(s, w , h)
		draw.RoundedBoxEx2(6, 0, 0, w, h, self:GetColor("alphagray"), RX(10), self:GetColor("orange"), true, true, true, true)
	end

	local shopButton = tabPanel:Add("DButton")
	shopButton:SetSize(RX(150), RY(30))
	shopButton:CenterVertical()
	shopButton:SetX((pnlW - closeButton:GetTall())/2 - shopButton:GetWide() - RX(30))
	shopButton:SetText("Upgrades")
	shopButton:SetFont(self:Font())
	shopButton:SetTextColor(color_white)
	function shopButton.Paint(s, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:GetColor("alphagray"))
	end

	function shopButton.DoClick()
		recipient:Clear()
		local margeX = RX(15)

		local title = recipient:Add("DLabel")
		title:SetX(margeX)
		title:SetText("Upgrade du bunker")
		title:SetTextColor(color_white)
		title:SetFont(self:Font())
		title:SizeToContents()

		local horizontalScroller = recipient:Add("DHorizontalScroller")
		horizontalScroller:SetSize(pnlW - margeX - RX(10), recipient:GetTall() * 0.2)
		horizontalScroller:SetPos(margeX + RX(5), title:GetTall() + RY(5))

		local infos = {}

		local priceW, priceH = 0, 0
		local metalW, metalH = 0, 0

		local richText

		local function createUpgradeButton(name, upgrade, canSelect)
			local upgradeButton = horizontalScroller:Add("DImageButton")
			upgradeButton:Dock(LEFT)
			upgradeButton:DockMargin(0, 0, RX(5), 0)
			upgradeButton:SetWide(recipient:GetTall() * 0.2)
			upgradeButton:SetMaterial(self:GetMaterial(upgrade.icon or "soon"))

			function upgradeButton.Paint(s, w, h)
				if infos.index == name then
					draw.RoundedBox(6, 0, 0, w, h, Color(255,136,0,208))
				else
					draw.RoundedBox(6, 0, 0, w, h, Color(97,97,97,208))
				end

				draw.RoundedBox(6, 1, 1, w-2, h-2, self:GetColor("alphagray"))
			end

			function upgradeButton.DoClick()
				if canSelect == false then return end

				local price = DarkRP.formatMoney(upgrade.price)
				local metal = ("%s Métal"):format(upgrade.metal)

				surface.SetFont(self:Font())
				priceW, priceH = surface.GetTextSize(price)
				metalW, metalH = surface.GetTextSize(metal)

				infos.price = price
				infos.metal = metal
				infos.metalprice = upgrade.metal
				infos.priceprice = upgrade.price
				infos.description = upgrade.description
				infos.index = name

				if richText then
					richText:SetText(infos.description)
				end
			end

			return upgradeButton
		end

		for name, upgrade in pairs(self.Config.Upgrades) do
			local upgradeButton = createUpgradeButton(name, upgrade)

			if table.IsEmpty(infos) then
				upgradeButton:DoClick()
			end
		end

		for i=1, 3 do
			createUpgradeButton("Soon", {}, false)
		end

		local infosPanel = recipient:Add("DPanel")
		infosPanel:SetSize(recipient:GetWide() - margeX - RX(10), recipient:GetTall() - horizontalScroller:GetTall() - title:GetTall() - RY(15))
		infosPanel:SetPos(margeX + RX(5), horizontalScroller:GetY() + horizontalScroller:GetTall() + RY(5))

		function infosPanel.Paint(s, w, h)

			draw.SimpleText("Prix :", self:Font(), RX(5), 0, color_white)

			if infos.priceprice <= LocalPlayer():getDarkRPVar("money") then
				draw.RoundedBox(6, 0, RY(35), priceW + RX(10), priceH + RY(10), self:GetColor("green2"))
				draw.RoundedBox(6, 1, RY(35)+1, priceW + RX(10)-1, priceH + RY(10)-1, self:GetColor("alphagray2"))
			else
				draw.RoundedBox(6, 0, RY(35), priceW + RX(10), priceH + RY(10), self:GetColor("red2"))
				draw.RoundedBox(6, 0, RY(35), priceW + RX(10), priceH + RY(10), self:GetColor("alphagray2"))
			end
			draw.SimpleText(infos.price or "", self:Font(), RX(5), RY(40), color_white)

			if infos.metalprice <= metal then
				draw.RoundedBox(6, RX(45) + priceW-1, RY(35)-1, metalW + RX(10), metalH + RY(10), self:GetColor("green2"))
				draw.RoundedBox(6, RX(45) + priceW, RY(35), metalW + RX(10)-2, metalH + RY(10)-2, self:GetColor("alphagray2"))
			else
				draw.RoundedBox(6, RX(45) + priceW-1, RY(35)-1, metalW + RX(10), metalH + RY(10), self:GetColor("red2"))
				draw.RoundedBox(6, RX(45) + priceW, RY(35), metalW + RX(10)-2, metalH + RY(10)-2, self:GetColor("alphagray2"))
			end
			draw.SimpleText(infos.metal or "", self:Font(), RX(50) + priceW, RY(40), color_white)

			draw.SimpleText("Infos :", self:Font(), RX(5), RY(85), color_white)
		end

		richText = recipient:Add("RichText")
		richText:SetSize(recipient:GetWide() - RX(230), recipient:GetTall() * 0.4)
		richText:SetPos(RX(20), recipient:GetTall() - richText:GetTall() - RY(15))

		if infos.description then
			richText:SetText(infos.description)
		end

		function richText.PerformLayout(s)
			s:SetFontInternal(self:Font())
			s:SetFGColor(color_white)
		end

		function richText.Paint(s, w, h)
			draw.RoundedBox(6, 0, 0, w, h, self:GetColor("alphagray2"))
		end

		local buyButton = recipient:Add("DButton")
		buyButton:SetSize(RX(150), RY(50))
		buyButton:SetPos(recipient:GetWide() - buyButton:GetWide() - RX(30), recipient:GetTall() - buyButton:GetTall() - RY(15))
		buyButton:SetText("Acheter")
		buyButton:SetTextColor(color_white)
		buyButton:SetFont(self:Font())

		function buyButton.Paint(s, w, h)
			draw.RoundedBox(6, 0, 0, w, h, self:GetColor("green"))
		end

		function buyButton:DoClick()
			local index = infos.index
			if not index then return end

			net.Start("LYGBunker:Buy")
				net.WriteUInt(2, 3)
				net.WriteString(index)
			net.SendToServer()
		end
	end

	shopButton.DoClick()

	local missionsButton = tabPanel:Add("DButton")
	missionsButton:SetSize(RX(150), RY(30))
	missionsButton:CenterVertical()
	missionsButton:SetX((pnlW - closeButton:GetWide()) / 2 + RX(30))
	missionsButton:SetText("Missions")
	missionsButton:SetFont(self:Font())
	missionsButton:SetTextColor(color_white)

	function missionsButton.Paint(s, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:GetColor("alphagray"))
	end

	function missionsButton.DoClick()
		recipient:Clear()

		local margeX = RX(15)

		local title = recipient:Add("DLabel")
		title:SetX(margeX)
		title:SetText("Missions")
		title:SetTextColor(color_white)
		title:SetFont(self:Font())
		title:SizeToContents()

		local scroll = recipient:Add("DScrollPanel")
		scroll:SetSize(recipient:GetWide() - RX(20), recipient:GetTall() - title:GetTall() - RY(10))
		scroll:SetPos(margeX, title:GetTall() + RY(5))
		scroll:GetVBar():SetWide(0)

		for i, missionKey in ipairs(missions) do
			local mission = self.Config.Missions[missionKey]
			if not istable(mission) then continue end

			local missionPanel = scroll:Add("DPanel")
			missionPanel:SetTall(RY(60))
			missionPanel:Dock(TOP)
			missionPanel:DockMargin(0, 0, 0, RY(5))

			function missionPanel.Paint(s, w, h)

				draw.RoundedBox(6, 0, 0, w, h, self:GetColor("alphagray2"))
				draw.RoundedBox(6, 1, 1, w-2, h-2, self:GetColor("alphagray"))

				draw.SimpleText(mission.name, self:Font(), RX(5), 0, color_white)
				draw.SimpleText(mission.description, self:Font(), RX(5), h, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_BOTTOM)
			end

			local start = missionPanel:Add("DButton")
			start:Dock(RIGHT)
			start:SetWide(RX(175))
			start:SetText("Commencer")
			start:SetFont(self:Font())
			start:SetTextColor(color_white)

			function start.Paint(s, w, h)
				draw.RoundedBox(6 , 1, 1, w-2, h-2, self:GetColor("green"))

				if s:IsHovered() then
					draw.RoundedBox(6 ,0, 0, w, h, self:GetColor("alphagray2"))
				end
			end

			function start:DoClick()
				net.Start("LYGBunker:Mission")
					net.WriteUInt(i, 4)
				net.SendToServer()
			end
		end
	end
end

function LYGBunker:LeaveBunkerChoice(mineUpgrade)
	self:CloseCurrentPanel()

	local pnl = vgui.Create("DPanel")
	self.currentPanel = pnl
	pnl:SetSize(RX(500), RY(100))
	pnl:Center()
	pnl:MakePopup()

	local margeX = RX(10)

	function pnl.Paint(s, w, h)
		draw.RoundedBoxEx2(10, 0, 0, w, h, self:GetColor("alphagray"), RX(10), self:GetColor("orange"), true, true, true, true)

		draw.SimpleText("Bunker", self:Font(), margeX + RX(5), RY(5), color_white)
	end

	local pnlW, pnlH = pnl:GetSize()

	local closeButton = pnl:Add("DButton")
	closeButton:SetSize(RX(30), RY(30))
	closeButton:SetPos(pnlW - closeButton:GetWide() - RX(10), RY(10))
	closeButton:SetText("X")
	closeButton:SetFont(self:Font())
	closeButton:SetTextColor(color_white)

	function closeButton.Paint(s, w, h)
		draw.RoundedBox(8, 0, 0, w, h, self:GetColor("red"))
	end

	function closeButton:DoClick()
		pnl:Remove()
	end

	local leaveButton = pnl:Add("DButton")
	leaveButton:SetSize((pnlW - margeX - RX(30)*2) / 2, RY(40))
	leaveButton:SetPos(margeX + RX(10), pnlH - leaveButton:GetTall() - RY(10))
	leaveButton:SetText("Sortir")
	leaveButton:SetTextColor(color_white)
	leaveButton:SetFont(self:Font())

	function leaveButton.Paint(s, w, h)
		draw.RoundedBox(10, 0, 0, w, h, self:GetColor("green"))
	end

	function leaveButton:DoClick()
		net.Start("LYGBunker:BunkerAction")
			net.WriteUInt(1, 3)
		net.SendToServer()

		pnl:Remove()
	end

	local gotoMinerButton = pnl:Add("DButton")
	gotoMinerButton:SetSize((pnlW - margeX - RX(30)*2) / 2, RY(40))
	gotoMinerButton:SetPos(pnlW - gotoMinerButton:GetWide() - RX(10), pnlH - gotoMinerButton:GetTall() - RY(10))
	gotoMinerButton:SetText("Mine Radioactive")
	gotoMinerButton:SetTextColor(color_white)
	gotoMinerButton:SetFont(self:Font())

	function gotoMinerButton.Paint(s, w, h)
		draw.RoundedBox(10, 0, 0, w, h, self:GetColor("green"))

		if not mineUpgrade then
			draw.RoundedBox(10, 0, 0, w, h, self:GetColor("alphagray"))
		end
	end

	function gotoMinerButton:DoClick()
		net.Start("LYGBunker:BunkerAction")
			net.WriteUInt(2, 3)
		net.SendToServer()

		pnl:Remove()
	end
end

function LYGBunker:OpenSellMetalMenu(metal)
	self:CloseCurrentPanel()

	local pnl = vgui.Create("EditablePanel")
	self.currentPanel = pnl
	pnl:SetSize(RX(600), RY(400))
	pnl:Center()
	pnl:MakePopup()

	function pnl.Paint(s, w, h)
		draw.RoundedBoxEx2(10, 0, 0, w, h, self:GetColor("alphagray"), RX(10), self:GetColor("orange"), true, true, true, true)

		draw.DrawText("Bunker", self:Font(), RX(15), RY(5), color_white)

		surface.SetFont(self:Font())
		local tW, tH = surface.GetTextSize(metal)
		draw.RoundedBox(10, w - tW - RX(55) - tH, RY(5), tW + tH + RX(10), tH + RY(10), self:GetColor("alphagray"))
		draw.DrawText(metal, self:Font(), w - RX(50), RY(10), color_white, TEXT_ALIGN_RIGHT)
		surface.SetDrawColor(color_white)
		surface.SetMaterial(self:GetMaterial("metal"))
		surface.DrawTexturedRect(w - RX(50) - tW - tH, RY(10), tH, tH)

		draw.SimpleText("Vendre votre métal", self:Font(), w/2, h/2 - RY(40), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
	end

	local pnlW, pnlH = pnl:GetSize()

	local closeButton = pnl:Add("DButton")
	closeButton:SetSize(RX(30), RY(30))
	closeButton:SetPos(pnlW - closeButton:GetWide() - RX(10), RY(10))
	closeButton:SetText("X")
	closeButton:SetFont(self:Font())
	closeButton:SetTextColor(color_white)

	function closeButton.Paint(s, w, h)
		draw.RoundedBox(8, 0, 0, w, h, self:GetColor("red"))
	end

	function closeButton:DoClick()
		pnl:Remove()
	end

	local metalEntry = pnl:Add("DTextEntry")
	metalEntry:SetSize(RX(150), RY(35))
	metalEntry:Center()

	local sellButton = pnl:Add("DButton")
	sellButton:SetSize(RX(170), RY(45))
	sellButton:CenterHorizontal()
	sellButton:SetY(metalEntry:GetY() + metalEntry:GetTall() + RY(20))
	sellButton:SetText(("Vendre %s€/u"):format(self.Config.MetalCost))
	sellButton:SetFont(self:Font(7))
	sellButton:SetTextColor(color_white)

	function sellButton.Paint(s, w, h)
		draw.RoundedBox(10, 0, 0, w, h, self:GetColor("green"))
	end

	function sellButton.DoClick()
		local metal = metalEntry:GetValue()

		net.Start("LYGBunker:SellMetal")
			net.WriteString(metal)
		net.SendToServer()

		pnl:Remove()
	end
end

local function retrieveWeaponModel(classname)
	local weaponTable = weapons.Get(classname)
	if not istable(weaponTable) then return end

	return weaponTable.WorldModel
end

function LYGBunker:OpenCraftMenu(metal)
	self:CloseCurrentPanel()

	local pnl = vgui.Create("EditablePanel")
	self.currentPanel = pnl
	pnl:SetSize(RX(700), RY(450))
	pnl:Center()
	pnl:MakePopup()

	local selectedWeapon

	function pnl.Paint(s, w, h)
		draw.RoundedBoxEx2(6, 0, 0, w, h, self:GetColor("alphagray"), RX(10), self:GetColor("orange"), true, true, true, true)

		draw.DrawText("Craft d'armes Custom", self:Font(), RX(15), RY(5), color_white)

		surface.SetFont(self:Font())
		local tW, tH = surface.GetTextSize(metal)
		draw.RoundedBox(6, w - tW - RX(65) - tH, RY(5), tW + tH + RX(10), tH + RY(10), self:GetColor("alphagray"))
		draw.DrawText(metal, self:Font(), w - RX(60), RY(10), color_white, TEXT_ALIGN_RIGHT)
		surface.SetDrawColor(color_white)
		surface.SetMaterial(self:GetMaterial("metal"))
		surface.DrawTexturedRect(w - RX(65) - tW - tH, RY(10), tH, tH)

		if not selectedWeapon then return end

		surface.SetFont(self:Font(12))
		local tW, tH = surface.GetTextSize(selectedWeapon.metal)

		surface.SetDrawColor(self:GetColor("alphagray"))
		surface.DrawRect(RX(50), h - RY(20) - tH, tW + tH + RX(10), tH + RY(10))

		surface.SetDrawColor(color_white)

		draw.DrawText(selectedWeapon.metal, self:Font(12), RX(55), h - RY(15) - tH, color_white, TEXT_ALIGN_LEFT)

		surface.SetMaterial(self:GetMaterial("metal"))
		surface.DrawTexturedRect(RX(50) + tW + RX(5), h - RY(15) - tH, tH, tH)
	end

	local pnlW, pnlH = pnl:GetSize()

	local closeButton = pnl:Add("DButton")
	closeButton:SetSize(RX(45), RY(45))
	closeButton:SetPos(pnlW - closeButton:GetWide() - RX(8), RY(10))
	closeButton:SetText("X")
	closeButton:SetFont(self:Font())
	closeButton:SetTextColor(color_white)

	function closeButton.Paint(s, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:GetColor("orange"))
	end

	function closeButton:DoClick()
		pnl:Remove()
	end

	local scroll = pnl:Add("DScrollPanel")
	scroll:SetSize(pnlW * 0.8, pnlH * 0.7)
	scroll:Center()
	scroll:GetVBar():SetWide(0)

	for i, weapon in ipairs(self.Config.CraftableWeapons) do
		local btn = scroll:Add("DButton")
		btn:Dock(TOP)
		btn:SetTall(RY(70))
		btn:DockMargin(0, 0, 0, RY(10))
		btn:SetText("")

		function btn.Paint(s, w, h)
			draw.RoundedBox(6, 0, 0, w, h, Color(77,77,77))
			draw.RoundedBox(6, 1, 1, w-2, h-2, self:GetColor("alphagray"))
			draw.DrawText(weapons.Get(weapon.classname).PrintName, self:Font(8), w/2,h/3, color_white, TEXT_ALIGN_CENTER)

			local tW, tH = draw.SimpleText(weapon.metal, self:Font(), w - h/2, h/2, color_white, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
			surface.SetDrawColor(color_white)
			surface.SetMaterial(self:GetMaterial("metal"))
			surface.DrawTexturedRect(w - h/2 - tW - tH - RX(10), h/2 - tH/2, tH, tH)
		end

		function btn:DoClick()
			selectedWeapon = weapon
			weapon.index = i
		end

		local mdl = btn:Add("DModelPanel")
		mdl:Dock(LEFT)
		mdl:SetWide(btn:GetTall())
		mdl:SetMouseInputEnabled(false)

		local wepModel = retrieveWeaponModel(weapon.classname)
		if wepModel then
			mdl:SetModel(wepModel)
			local mn, mx = mdl.Entity:GetRenderBounds()
			local size = 0
			size = math.max(size, math.abs(mn.x) + math.abs(mx.x))
			size = math.max(size, math.abs(mn.y) + math.abs(mx.y))
			size = math.max(size, math.abs(mn.z) + math.abs(mx.z))

			mdl:SetFOV(45)
			mdl:SetCamPos(Vector(size, size, size))
			mdl:SetLookAt((mn + mx) * 0.5)
		end
	end

	local buyButton = pnl:Add("DButton")
	buyButton:SetSize(RX(180), RY(45))
	buyButton:SetPos(pnlW - buyButton:GetWide() - RX(30), pnlH - buyButton:GetTall() - RY(20))
	buyButton:SetText("Acheter")
	buyButton:SetTextColor(color_white)
	buyButton:SetFont(self:Font())

	function buyButton.Paint(s, w, h)
		draw.RoundedBox(6, 0, 0, w, h, self:GetColor("green"))
	end

	function buyButton.DoClick()
		if not selectedWeapon then return end
		local index = selectedWeapon.index

		net.Start("LYGBunker:Buy")
			net.WriteUInt(3, 3)
			net.WriteUInt(index, 8)
		net.SendToServer()
	end
end

function LYGBunker:OpenSellMetalMenu(metal)
	hook.Add("HUDPaint", "LYGBunker:LoadingScreen", function()
		surface.SetDrawColor(Color(0,0,0))
		surface.DrawRect(0, 0, ScrW(), ScrH())
		surface.SetDrawColor(color_white)
		surface.SetMaterial(self:GetMaterial("laodingscreen"))
		surface.DrawTexturedRect(ScrW() / 2 - RX(300), ScrH() / 2 - RY(300), RX(600), RY(600))
	end)
	timer.Simple(0.2, function() hook.Remove("HUDPaint", "LYGBunker:LoadingScreen") end)
end

function LYGBunker:CloseCurrentPanel()
	if IsValid(self.currentPanel) then self.currentPanel:Remove() end
end

LYGBunker.Fonts = {}
function LYGBunker:Font(size, font)
	size = size or 10
	font = font or "Gotham Bold"

	local fontName = ("%s:%s"):format(size, font)
	if not self.Fonts[fontName] then
		surface.CreateFont(fontName, {
			size = ScreenScale(size),
			font = font,
		})

		self.Fonts[fontName] = true
	end

	return fontName
end

function LYGBunker:MakeLoadingScreen()
	hook.Add("HUDPaint", "LYGBunker:LoadingScreen", function()
		surface.SetDrawColor(Color(0,0,0))
		surface.DrawRect(0, 0, ScrW(), ScrH())
		surface.SetDrawColor(color_white)
		surface.SetMaterial(self:GetMaterial("laodingscreen"))
		surface.DrawTexturedRect(ScrW() / 2 - RX(300), ScrH() / 2 - RY(300), RX(600), RY(600))
	end)
	timer.Simple(0.2, function() hook.Remove("HUDPaint", "LYGBunker:LoadingScreen") end)
end

				////////////////////////////////
				//	BUNKER PANEL SYSTèME	//
				////////////////////////////////
//

function LYGBunker:OpenBunkerGestion(GetMethMatierePrmProgress, GetMethVenteTargetProgress, Traitement)
	local frame = vgui.Create("DFrame")
	frame:SetSize(800, 600)
	frame:SetTitle("")
	frame:Center()
	frame:MakePopup()
	frame:ShowCloseButton(false)

	local closeButton = createButton(frame, frame:GetWide() - 55, 10, 35, 35, "X", LYGBunker:Font(12), orange, Color(174, 99, 0), function()
		frame:Close()
	end)

	// matiere premiere
	local MethMatierePrmProgress = 0
	local MethMatierePrmTargetProgress = GetMethMatierePrmProgress

	local MethVenteProgress = 0
	local MethVenteTargetProgress = GetMethVenteTargetProgress

	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
		draw.RoundedBoxEx(6, 0, 0, 8, h, orange, true, false, true, false)
		draw.DrawText("Gestion de votre Bunker", LYGBunker:Font(12), 15, 15, Color(255, 255, 255))
		draw.RoundedBox(3, 15, 60, w - 30, 5, orange)

		// meth
		draw.RoundedBox(6, 15, 80, 380, h-120, Color(44, 44, 44, 229))
		local boxWidth = 150
		local boxHeight = 25
		local boxX = 130
		local boxY = 88

		draw.RoundedBox(6, boxX, boxY, boxWidth, boxHeight, Color(0, 183, 255))
		local text = "Meth Système"
		surface.SetFont(LYGBunker:Font(7))
		local textWidth, textHeight = surface.GetTextSize(text)
		local textX = boxX + (boxWidth - textWidth) / 2
		local textY = boxY + (boxHeight - textHeight) / 2

		draw.DrawText(text, LYGBunker:Font(7), textX, textY, Color(255, 255, 255))

		// weed

		draw.RoundedBox(6, 405, 80, 380, h-120, Color(44, 44, 44, 229))
		-- local boxWidth = 150
		-- local boxHeight = 25
		-- local boxX = 160
		-- local boxY = 88

		-- draw.RoundedBox(6, boxX, boxY, boxWidth, boxHeight, Color(0, 183, 255))
		-- local text = "Meth Système"
		-- surface.SetFont(LYGBunker:Font(7))
		-- local textWidth, textHeight = surface.GetTextSize(text)
		-- local textX = boxX + (boxWidth - textWidth) / 2
		-- local textY = boxY + (boxHeight - textHeight) / 2

		-- draw.DrawText(text, LYGBunker:Font(7), textX, textY, Color(255, 255, 255))

		// matiere premiere
		draw.RoundedBox(6, 30, 120, 350, 120, Color(34, 34, 34, 229))
		surface.SetDrawColor(color_white)
		surface.SetMaterial(Material("materials/icons/matierep.png"))
		surface.DrawTexturedRect(58, 138, 32, 32)

		local progressBarHeight = Lerp(MethMatierePrmProgress, 0, 245)
		draw.RoundedBox(6, 115, 130, 255, 50, Color(61, 61, 61, 117))
		draw.RoundedBox(6, 120, 135, progressBarHeight, 40 , Color(255, 123, 0, 229))
		MethMatierePrmProgress = Lerp(0.015, MethMatierePrmProgress, MethMatierePrmTargetProgress)

		// matiere a vendre
		draw.RoundedBox(6, 30, 270, 350, 120, Color(34, 34, 34, 229))
		surface.SetDrawColor(color_white)
		surface.SetMaterial(Material("materials/icons/meth.png"))
		surface.DrawTexturedRect(58, 288, 32, 32)

		if(Traitement == true) then
			draw.RoundedBox(6, 110, 295, 150, 25, Color(27, 187, 27, 196))
			text = "En Cours"
		else
			draw.RoundedBox(6, 110, 295, 150, 25, Color(255, 66, 19, 196))
			text = "Rien en production"
		end
		surface.SetFont(LYGBunker:Font(7))
		local textWidth, textHeight = surface.GetTextSize(text)
		local textX = 110 + (150 - textWidth) / 2
		local textY = 295 + (25 - textHeight) / 2

		draw.DrawText(text, LYGBunker:Font(7), textX, textY, Color(255, 255, 255))

		draw.RoundedBox(6, 300, 275, 75, 110, Color(85, 85, 85, 178))
		local playerModelIcon = vgui.Create("DModelPanel", frame)
		if IsValid(playerModelIcon) then
			playerModelIcon:SetSize(75, 110)
			playerModelIcon:SetPos(300, 275)
			playerModelIcon:SetModel("models/player/kleiner.mdl")
			playerModelIcon:SetCamPos(Vector(40, 40, 40))
			playerModelIcon:SetLookAt(Vector(30, 30, 40))
		else
			print("Erreur merci de mp Evan Pole (dmodel panel)")
		end

		// matiere a vendre
		draw.RoundedBox(6, 30, 420, 350, 120, Color(34, 34, 34, 229))
		surface.SetDrawColor(color_white)
		surface.SetMaterial(Material("materials/icons/bunker-gestion.png"))
		surface.DrawTexturedRect(58, 438, 32, 32)

		local progressBarHeight = Lerp(MethVenteProgress, 0, 245)
		draw.RoundedBox(6, 115, 430, 255, 50, Color(61, 61, 61, 117))
		draw.RoundedBox(6, 120, 435, progressBarHeight, 40 , Color(255, 123, 0, 229))
		MethVenteProgress = Lerp(0.015, MethVenteProgress, MethVenteTargetProgress)
	end

	local MatierePrmBtn = createButton(frame, 55, 190, 300, 40, "Matière première (3.000€)", self:Font(8), Color(53,201,78), Color(52,180,73,173), function()
		frame:Close()
		net.Start("LYGBunker:Meth")
			net.WriteUInt(1, 3)
		net.SendToServer()
	end)

	if (GetMethMatierePrmProgress == 1) then
		local FabricationButton = createButton(frame, 55, 340, 220, 40, "Lancer un traitement", self:Font(8), Color(53,196,201), Color(53,196,201,124), function()
			net.Start("LYGBunker:Meth")
				net.WriteUInt(2, 3)
			net.SendToServer()
			LYGBunker:NotificationTimer("Meth en cours de fabrication", 120, 1)
			frame:Close()
		end)
	else
		local FabricationButton = createButton(frame, 55, 340, 220, 40, "Pas assez de Matière première", self:Font(6), Color(53,196,201,94), Color(53,196,201,94), function() end)
	end
	local MatierePrmBtn = createButton(frame, 55, 490, 300, 40, "Vendre ("..(GetMethVenteTargetProgress * 100 * 3000).."€)", self:Font(8), Color(53,201,78), Color(52,180,73,173), function()
		frame:Close()
		net.Start("LYGBunker:Meth")
			net.WriteUInt(3, 3)
		net.SendToServer()
	end)
end

function LYGBunker:NotificationTimer(text, duration, voice)
	local startTime = CurTime()

	local notificationPanel = vgui.Create("DPanel")
	notificationPanel:SetPos(10, 10)
	notificationPanel:SetSize(300, 100)

	notificationPanel.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(49, 49, 49, 164))
		draw.RoundedBoxEx(6, 0, 0, 8, h, orange, true, false, true, false)

		local remainingTime = math.max(0, startTime + duration - CurTime())
		draw.SimpleText(text, LYGBunker:Font(9), w / 2, h / 4, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		draw.SimpleText(tostring(math.ceil(remainingTime)).." sec", LYGBunker:Font(7), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

		local barWidth = w - 40
		local progress = 1 - (remainingTime / duration)

		draw.RoundedBox(4, 18, h - 29, barWidth + 2, 19, Color(34, 34, 34, 229))
		draw.RoundedBox(4, 20, h - 27, barWidth * progress - 4, 15, orange)
	end
	if (voice == 1) then
		surface.PlaySound("lyg_bunker/charlie/audio4.mp3")
	end

	timer.Simple(duration, function()
		notificationPanel:Remove()
	end)
end

local tex_corner8	= surface.GetTextureID( "gui/corner8" )
local tex_corner16	= surface.GetTextureID( "gui/corner16" )
local tex_corner32	= surface.GetTextureID( "gui/corner32" )
local tex_corner64	= surface.GetTextureID( "gui/corner64" )
local tex_corner512	= surface.GetTextureID( "gui/corner512" )
local tex_white		= surface.GetTextureID( "vgui/white" )

function draw.RoundedBoxEx2( bordersize, x, y, w, h, color, w2, color2, tl, tr, bl, br )

	surface.SetDrawColor( color )

	-- Do not waste performance if they don't want rounded corners
	if ( bordersize <= 0 ) then
		surface.DrawRect( w2, y, w - w2 * 2, h )

		surface.SetDrawColor( color2 )
		surface.DrawRect( x, y, w2, h )
		return
	end

	x = math.Round( x )
	y = math.Round( y )
	w = math.Round( w )
	w2 = math.Round( math.max( bordersize, w2 ) )
	h = math.Round( h )
	bordersize = math.min( math.Round( bordersize ), math.floor( w / 2 ), math.floor( h / 2 ) )

	-- Draw as much of the rect as we can without textures
	surface.DrawRect( x + w2, y, w - w2 - bordersize, h )
	surface.DrawRect( x + w - bordersize, y + bordersize, bordersize, h - bordersize * 2 )

	surface.SetDrawColor( color2 )

	surface.DrawRect( x + bordersize, y, w2 - bordersize, h )
	surface.DrawRect( x, y + bordersize, w2, h - bordersize * 2 )

	local tex = tex_corner8
	if ( bordersize > 8 ) then tex = tex_corner16 end
	if ( bordersize > 16 ) then tex = tex_corner32 end
	if ( bordersize > 32 ) then tex = tex_corner64 end
	if ( bordersize > 64 ) then tex = tex_corner512 end

	surface.SetTexture( tex )

	if ( tl ) then
		surface.DrawTexturedRectUV( x, y, math.min(bordersize, w2), bordersize, 0, 0, 1, 1 )
	else
		surface.DrawRect( x, y, bordersize, bordersize )
	end

	if ( bl ) then
		surface.DrawTexturedRectUV( x, y + h -bordersize, math.min(bordersize, w2), bordersize, 0, 1, 1, 0 )
	else
		surface.DrawRect( x, y + h - bordersize, bordersize, bordersize )
	end

	surface.SetDrawColor( color )

	if ( tr ) then
		surface.DrawTexturedRectUV( x + w - bordersize, y, bordersize, bordersize, 1, 0, 0, 1 )
	else
		surface.DrawRect( x + w - bordersize, y, bordersize, bordersize )
	end

	if ( br ) then
		surface.DrawTexturedRectUV( x + w - bordersize, y + h - bordersize, bordersize, bordersize, 1, 1, 0, 0 )
	else
		surface.DrawRect( x + w - bordersize, y + h - bordersize, bordersize, bordersize )
	end

end
