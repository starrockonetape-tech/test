--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_contentbase.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:89: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_HelpText", "HelpText")

function PANEL:Init()
	self.scroll = self:Add("mLogs_scrollPanel")
	self.title = self.scroll:Add("DPanel")

	self.title.Paint = function(s, w, h)
		draw.SimpleText(self.titleText or "", "mLogs_large", w * 0.01, h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		draw.RoundedBox(0, 0, h - 2, w, 2, mLogs.config.colors.border)
	end

	self.yPos = 0
	self.ySpacingMul = 0.02
	self.pM = 0.98
end

function PANEL:SetTitleVisible(bool)
	self.title:SetVisible(bool)
end

function PANEL:SetTitle(txt)
	self.titleText = txt
	self:InvalidateLayout()
end

function PANEL:Paint(w, h)
	if (not mLogs.config.blur.bg) then
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.bg)
	end
end

function PANEL:PerformLayout(w, h)
	self.scroll:SetSize(w, h)
	self.ySpacing = h * self.ySpacingMul
	self.yPos = 0

	if (self.title:IsVisible()) then
		self.yPos = h * 0.1
		self.title:SetPos(w * 0.2, 0)
		self.title:SetSize(w * 0.8, self.yPos)
	end
end

vgui.Register("mLogs_contentBase", PANEL, "DPanel")