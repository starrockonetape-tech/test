--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_propertysheet.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:80: in main chunk
]]

local BaseClass = baseclass.Get("DPropertySheet")
local PANEL = {}

function PANEL:Init()
end

function PANEL:Paint(w, h)
	local ActiveTab = self:GetActiveTab()
	local Offset = 0

	if (ActiveTab) then
		Offset = ActiveTab:GetTall() - 8
	end

	draw.RoundedBox(0, 0, Offset, w, h - Offset, mLogs.config.colors.panel)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

function PANEL:AddSheet(label, panel, material, NoStretchX, NoStretchY, Tooltip)
	if (not IsValid(panel)) then return end
	local Sheet = {}
	Sheet.Name = label
	Sheet.Tab = vgui.Create("mLogs_propertySheet_tab", self)
	Sheet.Tab:SetTooltip(Tooltip)
	Sheet.Tab:Setup(label, self, panel, material)
	Sheet.Panel = panel
	Sheet.Panel.NoStretchX = NoStretchX
	Sheet.Panel.NoStretchY = NoStretchY
	Sheet.Panel:SetPos(self:GetPadding(), 20 + self:GetPadding())
	Sheet.Panel:SetVisible(false)
	panel:SetParent(self)
	table.insert(self.Items, Sheet)

	if (not self:GetActiveTab()) then
		self:SetActiveTab(Sheet.Tab)
		Sheet.Panel:SetVisible(true)
	end

	self.tabScroller:AddPanel(Sheet.Tab)

	return Sheet
end

vgui.Register("mLogs_propertySheet", PANEL, "DPropertySheet")
local BaseClass = baseclass.Get("DTab")
local PANEL = {}

function PANEL:Paint(w, h)
	if (self:GetPropertySheet():GetActiveTab() == self) then
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.hover)
	end

	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.panel)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

vgui.Register("mLogs_propertySheet_tab", PANEL, "DTab")