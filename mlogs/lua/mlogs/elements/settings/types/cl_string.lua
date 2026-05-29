--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_string.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:61: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_settingsBase")

function PANEL:Init()
	self.action = self:Add("mLogs_stringEntry")
	self.action:SetFont("mLogs_clearText")
end

function PANEL:GetData()
	return self.action:GetText()
end

function PANEL:OnReset()
	self.action:SetText(self.option.default)
end

function PANEL:OnOption(option, data)
	if (not data) then return end
	self.action:SetText(data)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

vgui.Register("mLogs_settingsOption_string", PANEL, "mLogs_settingsBase")