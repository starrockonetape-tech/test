--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logscategory.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:53: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_cColor", "Color")
AccessorFunc(PANEL, "m_sText", "Text")
AccessorFunc(PANEL, "m_sSelectedHook", "SelectedHook")

function PANEL:Init()
	self:SetColor(color_white)
	self:SetText("")
	self.hooks = self:Add("DIconLayout")
	self.hooks:SetSpaceY(0)
end

function PANEL:SetCategory(categoryData)
	self.categoryData = categoryData
	self:SetColor(categoryData.color)
	self:SetText(categoryData.name)

	for k, v in pairs(categoryData.hooks) do
		if (v.disabled) then continue end
		local pnl = self.hooks:Add("mLogs_logsHook")
		pnl:SetData(v)
		pnl:SetColor(categoryData.color)

		pnl.DoClick = function()
			if (self.OnSelectHook) then
				self.OnSelectHook(categoryData, v)
			end
		end
	end

	self:InvalidateLayout()
end

function PANEL:GetCategory()
	return self.categoryData
end

function PANEL:SetInternalHook(tag)
	for k, v in pairs(self.hooks:GetChildren()) do
		local data = v.GetData and v:GetData()

		if (data and data.tag and data.tag == tag) then
			v:SetClicked(true)
		else
			v:SetClicked(false)
		end
	end
end

function PANEL:ClearInternalHook()
	for k, v in pairs(self.hooks:GetChildren()) do
		v:SetClicked(false)
	end
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, 38, self:GetColor())
	draw.SimpleText(self:GetText() or "", "mLogs_category", w * 0.5, 21, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	local prefHeight = 38
	self.hooks:SetPos(0, prefHeight)
	self.hooks:SetSize(w, h)

	if (#self.hooks:GetChildren() > 0) then
		for k, v in pairs(self.hooks:GetChildren()) do
			v:SetSize(w, 28)
		end
	end

	self.hooks:SetSize(w, select(2, self.hooks:ChildrenSize()))
	prefHeight = prefHeight + select(2, self.hooks:ChildrenSize())
	self.prefHeight = prefHeight
end

vgui.Register("mLogs_logsCategory", PANEL, "DPanel")