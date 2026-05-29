--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_logger.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:66: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_settingsBase")

function PANEL:Init()
	self.action = self:Add("DIconLayout")
	self.options = {}

	for tag, data in pairs(mLogs.logger.optionsData) do
		self:AddOption(tag, data)
	end

	if (ValidPanel(self.reset)) then
		self.reset:SetVisible(false)
	end
end

function PANEL:AddOption(tag, data)
	local option = self.action:Add("DCheckBoxLabel")
	option:SetText(data.name)
	option:SetTooltip(data.desc)
	option:SizeToContents()
	self.options[tag] = option
end

function PANEL:GetData()
	local data = {}

	for tag, option in pairs(self.options) do
		data[tag] = tobool(option:GetChecked())
	end

	return data
end

function PANEL:OnReset()
end

function PANEL:OnOption(option, data)
	if (not data) then return end

	if (mLogs.logger.optionsExtra[option.c_tag] and mLogs.logger.optionsExtra[option.c_tag][option.h_tag]) then
		for k, v in pairs(mLogs.logger.optionsExtra[option.c_tag][option.h_tag]) do
			self:AddOption(k, v)
		end
	end

	for tag, val in pairs(data) do
		if (self.options[tag]) then
			self.options[tag]:SetChecked(val)
		end
	end
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
	local optionHeight = 0
	local amt = 0

	for k, v in pairs(self.options) do
		if (ValidPanel(v)) then
			v:SetWide(self.action:GetWide())
			optionHeight = v:GetTall()
			amt = amt + 1
		end
	end

	self.action:SizeToContentsY(12)
	self.action:SetPos(self.descSize + w * 0.15 - self.action:GetWide() * 0.5, h * 0.5 - ((optionHeight * amt) * 0.5))
	self.forceHeight = self.action:GetTall()
end

vgui.Register("mLogs_settingsOption_logger", PANEL, "mLogs_settingsBase")