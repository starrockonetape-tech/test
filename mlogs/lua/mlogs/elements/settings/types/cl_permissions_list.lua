--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_permissions_list.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:63: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_Title", "Title")

function PANEL:Init()
	self:SetTitle("")
	self.scroll = self:Add("mLogs_scrollPanel")
	self.layout = self.scroll:Add("DIconLayout")
	self.layout:SetSpaceY(-1)
end

function PANEL:GetPermissions()
	local perms = {}

	for k, v in pairs(self.layout:GetChildren()) do
		if (v.extraData) then
			table.insert(perms, v.extraData)
		end
	end

	return perms
end

function PANEL:AddPermission(key)
	local btn = self.layout:Add("mLogs_button")
	btn:SetText(mLogs.permissions.conversions[key] or key)
	btn:SetFont("mLogs_clearText")
	btn:SetLeftAlign(true)
	btn:SetOutline(true)
	btn.extraData = key

	btn.DoClick = function(s)
		s:Remove()
		self:OnPermissionSelect(key)
		self:InvalidateLayout()
	end
end

function PANEL:OnPermissionSelect()
end

function PANEL:Clear()
	self.layout:Clear()
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	draw.RoundedBox(0, 0, 0, w, h * 0.1, mLogs.config.colors.hover)
	draw.SimpleText(self:GetTitle(), "mLogs_clearText", w * 0.5, h * 0.05, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	self.scroll:SetPos(0, h * 0.1)
	self.scroll:SetSize(w, h * 0.9)

	for k, v in pairs(self.layout:GetChildren() or {}) do
		v:SetSize(w, 24)
	end

	self.layout:SetSize(w, select(2, self.layout:ChildrenSize()))
	self.layout:Layout()
end

vgui.Register("mLogs_settingsOption_permissions_list", PANEL, "DPanel")