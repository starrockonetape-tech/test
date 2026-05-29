--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/oldlib/cl_main.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:59: in main chunk
]]

LYGUI = LYGUI or {}

local LYGUIorange = Color(255, 138, 8)
local LYGUIblue = Color(53, 145, 221)
local LYGUIboxcolor = Color(37, 37, 37, 182)

function LYGUIColor(color)
	if color == orange then
		return LYGUIorange
	elseif color == blue then
		return LYGUIblue
	end
end

function LYGUI.Color(color)
	if color == orange then
		return LYGUIorange
	elseif color == blue then
		return LYGUIblue
	end
end

local function scaleSize(size)
	return size * (ScrH() / 1080)
end

function LYGUI.button(parent, x, y, width, height, text, font, color, hoverColor, clickAction)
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
	button:SetTextColor(color_white)
	button.DoClick = clickAction
	return button
end

function LYGUI.buttonIcons(parent, x, y, width, height, icon, color, hoverColor, clickAction)
	local button = vgui.Create("DButton", parent)
	button:SetPos(x, y)
	button:SetSize(width, height)
	button:SetText("")
	button.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(6, 0, 0, w, h, hoverColor)
		else
			draw.RoundedBox(6, 0, 0, w, h, color)
		end
		surface.SetDrawColor(color_white)
		surface.SetMaterial(Material(icon))
		surface.DrawTexturedRect(4, 4, w-8, h-8)
	end
	button:SetTextColor(color_white)
	button.DoClick = clickAction
	return button
end

function LYGUI.buttonModel(parent, x, y, width, height, modelPath, color, colorBack, clickAction)
	local background = vgui.Create("DPanel", parent)
	background:SetSize(width, height)
	background:SetPos(x, y)
	background:SetZPos(0)
	local weaponsmodelPanel = vgui.Create("DModelPanel", background)
	weaponsmodelPanel:SetSize(width, height)
	weaponsmodelPanel:SetPos(0, 0)
	weaponsmodelPanel:SetModel(modelPath or "models/weapons/cw2_0_mach_para.mdl")
	weaponsmodelPanel:SetZPos(5)
	weaponsmodelPanel:SetFOV(25)
	weaponsmodelPanel:SetCamPos(Vector(50, 50, 50))
	weaponsmodelPanel:SetLookAt(Vector(0, 0, 0))
	background.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, color)
		draw.RoundedBox(6, 1, 1, w-2, h-2, colorBack)
	end
	weaponsmodelPanel.DoClick = clickAction
	return container
end

function LYGUI.buttonModelMat(parent, x, y, width, height, matPath, color, colorBack, clickAction)
	local background = vgui.Create("DPanel", parent)
	background:SetSize(width, height)
	background:SetPos(x, y)
	background:SetZPos(0)
	local weaponsmodelPanel = vgui.Create("DModelPanel", background)
	weaponsmodelPanel:SetSize(width, height)
	weaponsmodelPanel:SetPos(0, 0)
	weaponsmodelPanel:SetModel("models/props_c17/FurnitureDrawer001a_Shard01.mdl")
	weaponsmodelPanel:SetMaterial(matPath or "models/wireframe")
	weaponsmodelPanel:SetZPos(5)
	weaponsmodelPanel:SetFOV(25)
	weaponsmodelPanel:SetCamPos(Vector(50, 50, 50))
	weaponsmodelPanel:SetLookAt(Vector(0, 0, 0))
	background.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, color)
		draw.RoundedBox(6, 1, 1, w-2, h-2, colorBack)
	end
	weaponsmodelPanel.DoClick = clickAction
	return container
end

LYGUI.Fonts = {}

function LYGUI.getFont(size, font)
	size = size or 10
	font = font or "Gotham Bold"
	local fontName = ("%s:%s"):format(size, font)

	if not LYGUI.Fonts[fontName] then
		surface.CreateFont(fontName, {
			size = size * 2.75,
			font = font,
		})

		LYGUI.Fonts[fontName] = true
	end

	return fontName
end

function LYGUI.inputWindow(w, title, font, clickAction)
	local frame = vgui.Create("DFrame")
	frame:SetSize(w+50, 150)
	frame:SetTitle("")
	frame:ShowCloseButton(true)
	frame:Center()
	frame:MakePopup()
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(43, 43, 43, 236))
		draw.DrawText(title, font, 10, 10, color_white)
	end

	local TextEntryText = vgui.Create("DTextEntry", frame)
	TextEntryText:SetPos(25, 50)
	TextEntryText:SetSize(w, 30)
	TextEntryText:SetFont(font)
	TextEntryText.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 0, w, h, Color(73, 73, 73, 107))
		self:DrawTextEntryText(color_white, color_black, color_white)
	end

	local button = vgui.Create("DButton", frame)
	button:SetPos(w / 2 - 25, 100)
	button:SetSize(100, 30)
	button:SetText("Valider")
	button:SetFont(font)
	button.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(6, 0, 0, w, h, Color(59, 190, 81))
		else
			draw.RoundedBox(6, 0, 0, w, h, Color(104, 206, 100, 182))
		end
		button:SetTextColor(color_white)
	end
	button.DoClick = function()
		local Textreturn = TextEntryText:GetText()
		clickAction(Textreturn)
		frame:Close()
	end
end

function LYGUI.inputWindowTime(w, title, font, clickAction)
	local frame = vgui.Create("DFrame")
	frame:SetSize(w + 50, 200)
	frame:SetTitle("")
	frame:ShowCloseButton(true)
	frame:Center()
	frame:MakePopup()
	frame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, Color(43, 43, 43, 236))
		draw.DrawText(title, font, 10, 10, color_white)
	end
	local TextEntryText = vgui.Create("DTextEntry", frame)
	TextEntryText:SetPos(25, 50)
	TextEntryText:SetSize(w, 30)
	TextEntryText:SetFont(font)
	TextEntryText.Paint = function(self, w, h)
		draw.RoundedBox(8, 0, 0, w, h, Color(73, 73, 73, 107))
		self:DrawTextEntryText(color_white, color_black, color_white)
	end

	local durations = {
		["Minutes"] = 1,
		["Heures"] = 60,
		["Jours"] = 1440,
		["Ans"] = 525600,
	}

	local typeCombo = vgui.Create("DComboBox", frame)
	typeCombo:SetSize(150, 30)
	typeCombo:SetPos(110, 100)
	typeCombo:AddChoice("Permanent", 0)
	typeCombo:ChooseOptionID(1)

	for k, v in pairs(durations) do
		typeCombo:AddChoice(k, v)
	end

	typeCombo:SetTextColor(color_white)
	typeCombo:SetPaintBackground(true)
	typeCombo:SetFont(font)
	typeCombo.Paint = function(self, w, h)
		surface.SetDrawColor(LYGUIboxcolor)
		draw.RoundedBox(8, 0, 0, w, h, LYGUIboxcolor)
		self:DrawTextEntryText(color_white, color_black, color_white)
	end

	local InputTextTime = vgui.Create("DTextEntry", frame)
	InputTextTime:SetPos(55, 100)
	InputTextTime:SetSize(35, 30)
	InputTextTime:SetNumeric(false)
	InputTextTime:SetDrawLanguageID(false)
	InputTextTime:SetNumeric(true)
	InputTextTime:SetTextColor(color_white)
	InputTextTime:SetFont(font)
	InputTextTime:SetDrawBackground(true)
	InputTextTime.Paint = function(self, w, h)
		surface.SetDrawColor(color_white)
		draw.RoundedBox(8, 0, 0, w, h, LYGUIboxcolor)
		self:DrawTextEntryText(color_white, color_black, color_white)
	end

	local button = vgui.Create("DButton", frame)
	button:SetPos(w/2-25, 150)
	button:SetSize(100, 30)
	button:SetText("Valider")
	button:SetFont(font)
	button.Paint = function(self, w, h)
		if self:IsHovered() then
			draw.RoundedBox(6, 0, 0, w, h, Color(59, 190, 81))
		else
			draw.RoundedBox(6, 0, 0, w, h, Color(104, 206, 100, 182))
		end
		button:SetTextColor(color_white)
	end

	button.DoClick = function()
		local duration = tonumber(InputTextTime:GetValue()) or 0
		duration = duration * select(2, typeCombo:GetSelected())

		local Textreturn = TextEntryText:GetText()
		clickAction(Textreturn, duration)

		frame:Close()
	end
end
local notifications = {}
local padding = 30
local margin = 10

local function RepositionNotifications()
	local screenH = ScrH()
	local totalHeight = margin

	for _, panel in ipairs(notifications) do
		if IsValid(panel) then
			panel:MoveTo(ScrW() - panel:GetWide() - margin, screenH - totalHeight - panel:GetTall(), 0.2, 0, 0.1)
			totalHeight = totalHeight + panel:GetTall() + margin
		end
	end
end
function LYGUI.sendNotification(text, color)
	local font = EPLIB.Fonts.Get(scaleSize(7), "Gotham Bold", true)
	surface.SetFont(font)
	local textWidth, textHeight = surface.GetTextSize(text)

	local iconSize = scaleSize(32)
	local iconX = scaleSize(13.5)
	local iconY = scaleSize(7)
	local textX = iconX + iconSize + scaleSize(10)
	local padding = scaleSize(30)
	local minWidth = scaleSize(220)
	local boxHeight = math.max(scaleSize(45), textHeight + scaleSize(16))
	local boxWidth = math.max(minWidth, textX + textWidth + padding)
	local cornerRadius = scaleSize(6)
	local textY = boxHeight / 2

	local notificationPanel = vgui.Create("DPanel")
	notificationPanel:SetSize(boxWidth, boxHeight)
	notificationPanel:SetPos(ScrW() - boxWidth - margin, ScrH())
	notificationPanel:SetAlpha(0)
	notificationPanel:AlphaTo(255, 0.3, 0)

	notificationPanel.Paint = function(self, w, h)
		draw.RoundedBox(cornerRadius, 0, 0, w, h, Color(45, 45, 45, 220))
		draw.RoundedBoxEx(cornerRadius, 0, 0, scaleSize(6), h, color, true, false, true, false)
		EPLIB.UI.drawRoundedMaterial(iconX, iconY, scaleSize(30), scaleSize(30), scaleSize(4), EPLIB.Materials.Get("line_patern"), color, scaleSize(60), scaleSize(60))
		surface.SetDrawColor(255, 255, 255)
		surface.SetMaterial(EPLIB.Materials.Get("warning32"))
		surface.DrawTexturedRect(iconX, iconY, iconSize, iconSize)
		draw.SimpleText(text, font, textX, textY, Color(255, 255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	table.insert(notifications, 1, notificationPanel)
	RepositionNotifications()

	timer.Simple(3, function()
		if not IsValid(notificationPanel) then return end

		notificationPanel:AlphaTo(0, 0.3, 0, function()
			if IsValid(notificationPanel) then
				notificationPanel:Remove()
				table.RemoveByValue(notifications, notificationPanel)
				RepositionNotifications()
			end
		end)
	end)
end

net.Receive("LYGNotificationSystem", function()
	local text = net.ReadString()

	LYGUI.sendNotification(text, LYGUIorange)
end)
