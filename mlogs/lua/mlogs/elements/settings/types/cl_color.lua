--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_color.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:67: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_settingsBase")

function PANEL:Init()
	self.action = self:Add("DColorMixer")
	self.action:SetPalette(false)
	self.action:SetAlphaBar(false)
	self.action:SetWangs(true)
	self.action.fh = 128
end

function PANEL:GetData()
	return self.action:GetColor()
end

function PANEL:OnReset()
	self.action:SetColor(self.option.default)
end

function PANEL:OnOption(option, data)
	if (not data) then return end
	self.action:SetColor(data)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
	self.forceHeight = 100
end

vgui.Register("mLogs_settingsOption_color", PANEL, "mLogs_settingsBase")