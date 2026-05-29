--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/namechanger.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:31: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

surface.CreateFont("InfraNameChanger", {
	font = "Nunito",
	size = 30,
	weight = 500,
	antialias = true,
})

local sW, sH = ScrW(), ScrH()

local white = color_white
local black = Color(0, 0, 0)
local border = Color(227, 230, 240)

local blue = Color(78, 115, 223)
local red = Color(231, 74, 59)

local gray100 = Color(248, 249, 252)
local gray200 = Color(234, 236, 244)
local gray600 = Color(133, 135, 150)

local frame

local function createNameChanger()
	frame = vgui.Create("DFrame")
	local frameHeight = sH / 2.5
	frame:SetSize(sW / 2.5, frameHeight)
	frame:SetTitle("")
	frame:SetDraggable(false)
	frame:Center()
	frame:ShowCloseButton(false)
	frame:MakePopup()

	local headerHeight = math.floor(frameHeight * .1 - 1)

	surface.SetFont("InfraNameChanger")
	local _, headerTextHeight = surface.GetTextSize("")
	local headerTextMargin = (headerHeight - headerTextHeight) / 2

	frame.Paint = function(_, w, h)
		draw.RoundedBox(5, 0, 0, w, h, white)
		draw.RoundedBoxEx(5, 0, 0, w, headerHeight, gray100, true, true)

		surface.SetDrawColor(border)
		surface.DrawLine(0, headerHeight, w, headerHeight)

		surface.SetFont("InfraNameChanger")
		surface.SetTextColor(blue)
		surface.SetTextPos(headerHeight / 4, headerTextMargin)
		surface.DrawText("Bienvenue sur LePtitDarkRP")

		surface.SetTextColor(red)
		surface.SetTextPos(headerHeight, headerHeight * 2 - headerTextMargin)
		surface.DrawText("Interdit de mettre le nom d'une célébrité ou de faire des jeux de mots.")
	end

	frame:DockPadding(headerHeight, headerHeight * 3 + 1, headerHeight, headerHeight)

	local function createLabel(text)
		local pnl = vgui.Create("DLabel", frame)
		pnl:SetHeight(headerHeight)
		pnl:SetText(text)
		pnl:SetFont("InfraNameChanger")
		pnl:SetTextColor(gray600)
		pnl:Dock(TOP)
	end

	local function createTextEntry()
		local pnl = vgui.Create("DTextEntry", frame)
		pnl:SetHeight(headerHeight)
		pnl:SetFont("InfraNameChanger")
		pnl:SetTextColor(black)
		pnl:Dock(TOP)
		pnl.Paint = function(self, w, h)
			surface.SetDrawColor(gray200)
			surface.DrawRect(0, 0, w, h)
			self:DrawTextEntryText(self:GetTextColor(), self:GetHighlightColor(), self:GetCursorColor())
		end
		pnl.AllowInput = function(_, char)
			if char ~= " " then return end
			return true
		end

		return pnl
	end

	createLabel("Prénom")
	local fEtr = createTextEntry()

	createLabel("Nom")
	local nEtr = createTextEntry()

	local vBtn = vgui.Create("DButton", frame)
	vBtn:SetHeight(headerHeight)
	vBtn:SetFont("InfraNameChanger")
	vBtn:SetTextColor(white)
	vBtn:SetText("Valider")
	vBtn:DockMargin(0, headerHeight, 0, 0)
	vBtn:Dock(TOP)

	vBtn.backCol = blue
	vBtn.Paint = function(self, w, h)
		surface.SetDrawColor(self.backCol)
		surface.DrawRect(0, 0, w, h)
	end

	vBtn.Error = function(self)
		self.backCol = red

		timer.Create("InfraNameChangerError", .5, 1, function()
			self.backCol = blue
		end)
	end

	vBtn.DoClick = function(self)
		if not IsValid(frame) then return end
		local firstname = fEtr:GetValue():lower()
		local surname = nEtr:GetValue():lower()
		local name = ("%s%s %s%s"):format(firstname:sub(1, 1):upper(), firstname:sub(2), surname:sub(1, 1):upper(), surname:sub(2))
		if not name:match("^[a-zA-ZЀ-џ0-9 ]+$") or name:len() < 3 then
			self:Error()
			return
		end

		if name == LocalPlayer():Nick() then
			frame:Remove()

			return
		end

		net.Start("InfraNameChanger")
		net.WriteString(name)
		net.SendToServer()
	end
end

hook.Add("InitPostEntity", "InfraNameChanger", function()
	net.Start("InfraPopNameChanger")
	net.SendToServer()
end)

net.Receive("InfraPopNameChanger", createNameChanger)

net.Receive("InfraNameChanger", function()
	if net.ReadBool() then
		if not IsValid(frame) or not IsValid(frame:GetChild(6)) then return end

		frame:GetChild(6):Error()
		return
	end

	cookie.Set("namechanged_" .. game.GetIPAddress(), "1")

	if not IsValid(frame) then return end

	frame:Remove()
end)

concommand.Add("namechanger", createNameChanger)