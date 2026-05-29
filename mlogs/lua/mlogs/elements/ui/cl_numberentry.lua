--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_numberentry.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:82: in main chunk
]]

local BaseClass = baseclass.Get("DTextEntry")
local PANEL = {}
AccessorFunc(PANEL, "m_iIcon", "Icon")
AccessorFunc(PANEL, "m_sPlaceholder", "Placeholder")
AccessorFunc(PANEL, "m_sAllowedCharacters", "AllowedChars")
AccessorFunc(PANEL, "m_BGColor", "BGColor")

function PANEL:Init()
	self:SetFont("mLogs_small")
	self:SetTextColor(color_white)
	self:SetCursorColor(color_white)
	self:SetNumeric(true)
	self:SetValue(100)
	self:SetUpdateOnType(true)
	self:SetAllowedChars("1234567890")
	self:SetBGColor(mLogs.config.colors.panel)
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.uiBorder)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, self:GetBGColor())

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

function PANEL:CheckNumeric(strValue)
	if (not self:GetNumeric()) then return false end
	if (not string.find(self:GetAllowedChars(), strValue, 1, true)) then return true end

	return false
end

function PANEL:DoNumberChange(val)
	if (val == nil) then return end
	local OldValue = val
	val = tonumber(val)
	val = val or 0

	if (val > 0) then
		val = string.TrimLeft(val, "0")
	end

	self:SetText(val)
	self:AfterNumberVerify(val)
end

function PANEL:AfterNumberVerify()
end

function PANEL:OnValueChanged(val)
	self:DoNumberChange(val)
end

function PANEL:OnLoseFocus()
	self:DoNumberChange(self:GetValue())
	hook.Call("OnTextEntryLoseFocus", nil, self)
end

vgui.Register("mLogs_numberEntry", PANEL, "DTextEntry")