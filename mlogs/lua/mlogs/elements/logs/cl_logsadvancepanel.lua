--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logsadvancepanel.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:54: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	self.sTypes = mLogs.logger.getSearchTypes() or {}
	self.currentChoice = nil
	self.types = self:Add("DComboBox")
	self.types:SetValue(mLogs.getLang("select_type"))

	self.types.OnSelect = function(s, _i, _v, data)
		if (not (data and self.sTypes[data])) then return end
		if (self.currentChoice == _v) then return end
		self.currentChoice = _v
		self:PopulateData(self.sTypes[data].getOptions())
	end

	for k, v in pairs(self.sTypes) do
		self.types:AddChoice(v.name, k)
	end

	self.scroll = self:Add("mLogs_scrollPanel")
	self.layout = self.scroll:Add("DIconLayout")
	self.layout:SetSpaceY(-1)
end

function PANEL:PopulateData(data)
	if not data then return end
	self.layout:Clear()

	for k, v in pairs(data) do
		local btn = self.layout:Add("mLogs_button")
		btn:SetText(v.str)
		btn:SetFont("mLogs_clearText")
		btn:SetLeftAlign(true)
		btn:SetOutline(true)
		btn.extraData = v.data

		btn.DoClick = function(s)
			self:AddToCriteria(v)
		end
	end
end

function PANEL:AddToCriteria(data)
	if (self.OnAdd) then
		self.OnAdd(data)
	end
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	draw.RoundedBox(0, 0, 0, w, h * 0.15, mLogs.config.colors.hover)
	draw.SimpleText(mLogs.getLang("available_tags"), "mLogs_clearText", w * 0.5, h * 0.075, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	self.types:SetPos(0, h * 0.15)
	self.types:SetSize(w, h * 0.1)
	self.scroll:SetPos(0, h * 0.25)
	self.scroll:SetSize(w, h * 0.75)

	for k, v in pairs(self.layout:GetChildren() or {}) do
		v:SetSize(w, 24)
	end

	self.layout:SetSize(w, select(2, self.layout:ChildrenSize()))
	self.layout:Layout()
end

vgui.Register("mLogs_advSearchTags", PANEL, "DPanel")
local PANEL = {}

function PANEL:Init()
	self.scroll = self:Add("mLogs_scrollPanel")
	self.layout = self.scroll:Add("DIconLayout")
	self.layout:SetSpaceY(-1)
end

function PANEL:AddCriteria(data)
	if (self.limit and #self.layout:GetChildren() > self.limit) then return end

	for k, v in pairs(self.layout:GetChildren() or {}) do
		if (ValidPanel(v) and v:GetText() == data.str) then return end
	end

	local btn = self.layout:Add("mLogs_button")
	btn:SetText(data.str)
	btn:SetFont("mLogs_clearText")
	btn:SetLeftAlign(true)
	btn:SetOutline(true)
	btn.extraData = data

	btn.DoClick = function(s)
		s:Remove()
		self:InvalidateLayout()
	end

	btn.PaintOver = function(self, w, h)
		if (self.Hovered) then
			surface.SetDrawColor(color_white)
			surface.SetMaterial(mLogs.getPNG("icon16/cross.png"))
			local size = h * 0.7
			surface.DrawTexturedRect(w - size - 4, h * 0.5 - size * 0.5, size, size)
		end
	end
end

function PANEL:GetCriteria()
	local crit = {}

	for k, v in pairs(self.layout:GetChildren()) do
		if (ValidPanel(v) and v.extraData) then
			table.insert(crit, v.extraData)
		end
	end

	return crit
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	draw.RoundedBox(0, 0, 0, w, h * 0.15, mLogs.config.colors.hover)
	draw.SimpleText(mLogs.getLang("criteria"), "mLogs_clearText", w * 0.5, h * 0.075, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	self.scroll:SetPos(0, h * 0.15)
	self.scroll:SetSize(w, h * 0.85)

	for k, v in pairs(self.layout:GetChildren() or {}) do
		v:SetSize(w, 24)
	end

	self.layout:SetSize(w, select(2, self.layout:ChildrenSize()))
	self.layout:Layout()
end

vgui.Register("mLogs_advSearchCriteria", PANEL, "DPanel")