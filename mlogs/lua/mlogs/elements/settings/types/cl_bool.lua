--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_bool.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:68: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_settingsBase")

function PANEL:Init()
	self.action = self:Add("DCheckBox")
	self.action.fw = 16
	self.action.fh = 16
	self.fH = 64
end

function PANEL:GetData()
	return tobool(self.action:GetChecked())
end

function PANEL:OnReset()
	self.action:SetValue(self.option.default)
end

function PANEL:OnOption(option, data)
	if (data == nil) then return end
	self.action:SetValue(tobool(data))
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

vgui.Register("mLogs_settingsOption_bool", PANEL, "mLogs_settingsBase")