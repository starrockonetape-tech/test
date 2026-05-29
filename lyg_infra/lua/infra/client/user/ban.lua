--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/user/ban.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:26: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

local blue = Color(78, 115, 223)
local green = Color(28, 200, 138)
local teal = Color(54, 185, 204)
local yellow = Color(246, 194, 62)
local red = Color(231, 74, 59)

local buttonsColors = {blue, green, teal, yellow, red}

local banTypes = {
	["minutes"] = 1,
	["hours"] = 60,
	["days"] = 1440,
	["years"] = 525600,
}

local gray400 = Color(209, 211, 226)
local gray500 = Color(183, 185, 204)
local hovered = Color(0, 0, 0, 20)

local function createFonts()
	for i = 1, 16 do
		surface.CreateFont("AU:Nunito" .. i, {
			font = "Nunito",
			size = ScreenScale(i),
			weight = 500,
		})
	end
end

createFonts()
hook.Add("OnScreenSizeChanged", "ADMINUI:OnScreenSizeChanged", createFonts)

local function RX(x)
	return x * ScrW() / 1920
end

local function RY(y)
	return y * ScrH() / 1080
end

local banMenu

local function openMenu()
	if IsValid(banMenu) then
		banMenu:Remove()
	end

	local frm = vgui.Create("DFrame")
	banMenu = frm
	frm:SetSize(RX(500), RY(275))
	frm:Center()
	frm:MakePopup()
	frm:ShowCloseButton(false)

	function frm:Paint(w, h)
		surface.SetDrawColor(color_white)
		surface.DrawRect(0, 0, w, h)
	end

	local frmW, frmH = frm:GetSize()
	local head = frm:Add("DPanel")
	head:SetSize(frmW, frmH / 6)

	function head:Paint(w, h)
		surface.SetDrawColor(gray400)
		surface.DrawRect(0, 0, w, h)
		draw.SimpleText("MENU BAN", "AU:Nunito12", w / 2, h / 2, blue, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end

	local closeButton = head:Add("DButton")
	closeButton:SetSize(head:GetTall(), head:GetTall())
	closeButton:SetX(head:GetWide() - closeButton:GetWide())
	closeButton:SetText("X")
	closeButton:SetTextColor(blue)
	closeButton:SetFont("AU:Nunito12")
	closeButton.Paint = nil

	function closeButton:DoClick()
		frm:Remove()
	end

	local selectedButton

	local horizontalLayout = frm:Add("DIconLayout")
	horizontalLayout:SetSize(frmW, frmH * 0.1)
	horizontalLayout:SetY(head:GetTall())
	horizontalLayout:SetSpaceX(RX(5))

	local confirmButton = frm:Add("DButton")
	confirmButton:SetSize(frmW - RX(20), frmH * 0.1)
	confirmButton:CenterHorizontal()
	confirmButton:SetY(frmH - confirmButton:GetTall() - RY(10))
	confirmButton:SetText("Confirmer")
	confirmButton:SetTextColor(color_white)
	confirmButton:SetFont("AU:Nunito10")

	function confirmButton:Paint(w, h)
		surface.SetDrawColor(blue)
		surface.DrawRect(0, 0, w, h)

		if self:IsHovered() then
			surface.SetDrawColor(hovered)
			surface.DrawRect(0, 0, w, h)
		end
	end

	local elems = {}

	local function addElement(classname)
		local elem = frm:Add(classname)
		elem:SetSize(frmW - RX(20), frmH * 0.1)
		elem:CenterHorizontal()

		table.insert(elems, elem)

		return elem
	end

	local y = head:GetTall() + horizontalLayout:GetTall() + frmH * 0.1 + RY(5)

	local buttons = {
		{
			name = "Bannir",
			doClick = function()
				local playerCombo = addElement("DComboBox")
				playerCombo:SetY(y)

				local tracePlayer

				local traceEnt = LocalPlayer():GetEyeTrace().Entity
				if IsValid(traceEnt) and traceEnt:IsPlayer() then
					tracePlayer = traceEnt
				end

				for _, ply in ipairs(player.GetAll()) do
					local id = playerCombo:AddChoice(ply:Name(), ply:SteamID64())
					if ply == tracePlayer then
						playerCombo:ChooseOptionID(id)
					end
				end

				local numSlider = addElement("DNumberWang")
				numSlider:SetWide(frmW * 0.5)
				numSlider:SetY(y + playerCombo:GetTall() + RY(5))
				numSlider:SetMin(0)

				local typeCombo = addElement("DComboBox")
				typeCombo:SetWide(frmW - numSlider:GetWide() - RX(25))
				typeCombo:SetPos(RX(10) + numSlider:GetWide() + RX(5), y + playerCombo:GetTall() + RY(5))
				typeCombo:AddChoice("permanent", 0)
				typeCombo:ChooseOptionID(1)

				for k, v in pairs(banTypes) do
					typeCombo:AddChoice(k, v)
				end

				local reasonEntry = addElement("DTextEntry")
				reasonEntry:SetY(numSlider:GetY() + numSlider:GetTall() + RY(5))
				reasonEntry:SetTextColor(color_black)
				reasonEntry:SetFont("AU:Nunito8")
				reasonEntry:SetPlaceholderText("Raison")
				reasonEntry:RequestFocus()

				reasonEntry.OnEnter = function() confirmButton:DoClick() end

				function confirmButton:DoClick()
					local name, steamid = playerCombo:GetSelected()
					if not name then return end

					local reason = reasonEntry:GetValue()
					if reason:len() < 2 then return end

					local duration = numSlider:GetValue() * select(2, typeCombo:GetSelected())

					if duration > 525600 then duration = 0 end

					net.Start("InfraBan")

					net.WriteString(steamid)
					net.WriteString(reason)
					net.WriteUInt(duration, 20)

					net.SendToServer()

					frm:Remove()
				end
			end
		},
		{
			name = "BannirID",
			doClick = function()
				local idEntry = addElement("DTextEntry")
				idEntry:SetY(y)
				idEntry:SetTextColor(color_black)
				idEntry:SetFont("AU:Nunito8")
				idEntry:SetPlaceholderText("SteamID64")
				idEntry:SetNumeric(true)

				local numSlider = addElement("DNumberWang")
				numSlider:SetWide(frmW * 0.5)
				numSlider:SetY(y + idEntry:GetTall() + RY(5))
				numSlider:SetMin(0)

				local typeCombo = addElement("DComboBox")
				typeCombo:SetWide(frmW - numSlider:GetWide() - RX(25))
				typeCombo:SetPos(RX(10) + numSlider:GetWide() + RX(5), y + idEntry:GetTall() + RY(5))
				typeCombo:AddChoice("permanent", 0)
				typeCombo:ChooseOptionID(1)

				for k, v in pairs(banTypes) do
					typeCombo:AddChoice(k, v)
				end

				local reasonEntry = addElement("DTextEntry")
				reasonEntry:SetY(numSlider:GetY() + numSlider:GetTall() + RY(5))
				reasonEntry:SetTextColor(color_black)
				reasonEntry:SetFont("AU:Nunito8")
				reasonEntry:SetPlaceholderText("Raison")
				reasonEntry:RequestFocus()

				reasonEntry.OnEnter = function() confirmButton:DoClick() end

				function confirmButton:DoClick()
					local steamid = idEntry:GetValue()
					if not steamid or steamid:len() ~= 17 then return end

					local reason = reasonEntry:GetValue()
					if reason:len() < 2 then return end

					local duration = numSlider:GetValue() * select(2, typeCombo:GetSelected())

					if duration > 525600 then duration = 0 end

					net.Start("InfraBan")

					net.WriteString(steamid)
					net.WriteString(reason)
					net.WriteUInt(duration, 20)

					net.SendToServer()

					frm:Remove()
				end
			end
		}
	}

	local function createButton(name, color, doClick)
		local btn = horizontalLayout:Add("DButton")
		btn:SetSize((frmW - RX(5) * (#buttons - 1)) / #buttons, RY(50))
		btn:SetText("")

		function btn:Paint(w, h)
			surface.SetDrawColor(selectedButton == self and color or gray500)
			surface.DrawRect(0, h - h / 20, w, h)
			draw.SimpleText(name, "AU:Nunito8", w / 2, h / 2, selectedButton == self and color or gray500, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end

		function btn:DoClick()
			selectedButton = self

			for _, elem in ipairs(elems) do
				elem:Remove()
			end

			doClick()
		end

		if not selectedButton then
			btn:DoClick()
		end

		return btn
	end

	for i, v in ipairs(buttons) do
		createButton(v.name, buttonsColors[(i - 1) % #buttonsColors + 1], v.doClick)
	end
end

concommand.Add("infra_ban", openMenu)
