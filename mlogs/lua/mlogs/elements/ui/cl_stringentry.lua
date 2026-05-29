--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_stringentry.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:76: in main chunk
]]

local BaseClass = baseclass.Get("DTextEntry")
local PANEL = {}
AccessorFunc(PANEL, "m_iIcon", "Icon")
AccessorFunc(PANEL, "m_sPlaceholder", "Placeholder")
AccessorFunc(PANEL, "m_sAllowedCharacters", "AllowedChars")

function PANEL:Init()
	self:SetFont("mLogs_small")
	self:SetTextColor(color_white)
	self:SetCursorColor(color_white)
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.uiBorder)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.panel)

	if (self:GetIcon()) then
		surface.SetDrawColor(color_white)
		surface.SetMaterial(self:GetIcon())
		surface.DrawTexturedRect(w * 0.98 - h * 0.8, h * 0.1, h * 0.8, h * 0.8)
	end

	if (self:GetPlaceholder() and self:GetValue() == "") then
		draw.SimpleText(self:GetPlaceholder(), "mLogs_small", w * 0.02, h * 0.5, mLogs.config.colors.uiBorder, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end

	self:DrawTextEntryText(self:GetTextColor(), self:GetHighlightColor(), self:GetCursorColor())
end

vgui.Register("mLogs_stringEntry", PANEL, "DTextEntry")