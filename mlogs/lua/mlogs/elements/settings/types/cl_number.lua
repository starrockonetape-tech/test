--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_number.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:65: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_settingsBase")

function PANEL:Init()
	self.action = self:Add("mLogs_numberEntry")
	self.action:SetAllowedChars("1234567890.")
	self.action:SetFont("mLogs_clearText")
end

function PANEL:GetData()
	return tonumber(self.action:GetValue()) or 0
end

function PANEL:OnReset()
	self.action:SetValue(self.option.default)
end

function PANEL:OnOption(option, data)
	if (not data) then return end
	self.action:SetValue(data)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

vgui.Register("mLogs_settingsOption_number", PANEL, "mLogs_settingsBase")