--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/main/cl_sidebarbutton.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:58: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_iImage", "Image")
AccessorFunc(PANEL, "m_iPos", "yPos")

function PANEL:Init()
	self:SetMouseInputEnabled(true)
	self:SetCursor("hand")
end

function PANEL:Paint(w, h)
	if (self.Hovered) then
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.hover)
	else
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.sidebar)
	end

	surface.SetDrawColor(color_white)
	surface.SetMaterial(self:GetImage())
	local iW, iH = w * 0.7, h * 0.7
	local iX, iY = w * 0.5 - iW * 0.5, h * 0.5 - iH * 0.5
	surface.DrawTexturedRect(iX, iY, iW, iH)
end

function PANEL:SetText(txt)
	self.txt = txt
end

function PANEL:OnMousePressed(enum)
	if (self.DoClick and enum == MOUSE_LEFT) then
		self.DoClick(self)
	end
end

function PANEL:OnCursorEntered()
	self.Hovered = true

	if (not ValidPanel(self.info)) then
		local sidebar = self:GetParent()
		local mainWindow = sidebar:GetParent()
		self.info = vgui.Create("mLogs_sidebarButtonInfo", mainWindow)
		local sX, sY = sidebar:GetPos()
		self.info:SetPos(sX + sidebar:GetWide(), sY + (self.yPos or 0))
		self.info:SetSize(mainWindow:GetWide() * 0.15, self:GetTall())
		self.info:SetText(self.txt)
		self.info:MoveToFront()
	end
end

function PANEL:OnCursorExited()
	self.Hovered = false

	if (ValidPanel(self.info)) then
		self.info:Remove()
	end
end

vgui.Register("mLogs_sidebarButton", PANEL, "DPanel")
local PANEL = {}
AccessorFunc(PANEL, "m_sText", "Text")

function PANEL:Init()
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.hover)
	draw.SimpleText(self:GetText() or "", "mLogs_default", 4, h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
end

vgui.Register("mLogs_sidebarButtonInfo", PANEL, "DPanel")