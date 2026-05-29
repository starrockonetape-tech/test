--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/cl_settingsbase.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:71: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	surface.SetFont("mLogs_settingTitle")
	self.space = select(2, surface.GetTextSize("|"))
	self.desc = self:Add("DLabel")
	self.desc:SetFont("mLogs_settingDesc")
	self.desc:SetTextColor(Color(255, 255, 255, 100))
	self.desc:SetAutoStretchVertical(true)
	self.desc:SetWrap(true)
	self.reset = self:Add("mLogs_button")
	self.reset:SetText("R")
	self.reset:SetOutline(true)
	self.reset:SetFont("mLogs_settingDesc")
	self.reset:SetTooltip(mLogs.getLang("reset"))

	self.reset.DoClick = function()
		if (not self.option) then return end

		if (self.OnReset) then
			self:OnReset()
		end
	end
end

function PANEL:GetData()
end

function PANEL:RemoveReset()
	if (ValidPanel(self.reset)) then
		self.reset:Remove()
	end
end

function PANEL:SetOption(option, cat)
	self.option = option
	self.desc:SetText(option.desc or "")
	self.cat = cat

	if (option.get) then
		self.data = option.get()
	end

	if (self.OnOption) then
		self:OnOption(option, self.data, cat)
	end

	if (not self.OnReset) then
		self.reset:SetVisible(false)
	end
end

function PANEL:GetOption()
	return self.option
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.panel)
	if (not self.option) then return end
	draw.SimpleText(self.option.title, "mLogs_settingTitle", 4, 4, color_white)
	draw.RoundedBox(0, 0, self.space + 5, w * 0.7, 1, mLogs.config.colors.border)
	draw.RoundedBox(0, w * 0.7 - 1, 0, 1, h, mLogs.config.colors.border)
end

function PANEL:PerformLayout(w, h)
	self.descSize = w * 0.7

	if (ValidPanel(self.reset)) then
		self.reset:SetSize(20, 20)
		self.reset:SetPos(self.descSize - self.reset:GetWide() - 1, 0)
	end

	self.desc:SetPos(4, 10 + self.space)
	self.desc:SetWide(self.descSize - 10)
	local diff = (64 - 6 - self.space)

	if (self.desc:GetTall() > diff) then
		self.forceHeight = self.desc:GetTall() - diff + 6
	end

	if (ValidPanel(self.action)) then
		self.action:SetSize(self.action.fw or w * 0.28, self.action.fh or 32)
		self.action:SetPos(self.descSize + w * 0.15 - self.action:GetWide() * 0.5, h * 0.5 - self.action:GetTall() * 0.5)
	end
end

vgui.Register("mLogs_settingsBase", PANEL, "DPanel")