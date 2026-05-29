--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_spacer.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:62: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_settingsBase")

function PANEL:Init()
	self:RemoveReset()
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.panel)
	if (not self.option) then return end
	draw.SimpleText(self.option.title, "mLogs_settingTitle", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

vgui.Register("mLogs_settingsOption_spacer", PANEL, "mLogs_settingsBase")