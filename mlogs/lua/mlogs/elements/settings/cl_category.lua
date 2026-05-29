--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/cl_category.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:73: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_cColor", "Color")
AccessorFunc(PANEL, "m_sText", "Text")
AccessorFunc(PANEL, "m_sSelectedHook", "SelectedHook")

function PANEL:Init()
	self:SetColor(color_white)
	self:SetText("")
	self.subs = self:Add("DIconLayout")
	self.subs:SetSpaceY(0)
end

function PANEL:SetCategory(categoryData)
	self.categoryData = categoryData
	self:SetColor(categoryData.color)
	self:SetText(categoryData.name)
	local cats = table.ClearKeys(categoryData.sub or {})
	table.sort(cats, function(a, b) return (a.weight or 1) > (b.weight or 1) end)

	for k, v in pairs(cats) do
		local pnl = self.subs:Add("mLogs_settingsSub")
		pnl:SetData(v)
		pnl:SetColor(categoryData.color)

		pnl.DoClick = function()
			if (self.OnSelectSub) then
				self.OnSelectSub(categoryData, v)
			end
		end
	end

	self:InvalidateLayout()
end

function PANEL:GetCategory()
	return self.categoryData
end

function PANEL:SetInternalSub(tag)
	for k, v in pairs(self.subs:GetChildren()) do
		local data = v.GetData and v:GetData()

		if (data and data.tag and data.tag == tag) then
			v:SetClicked(true)
		else
			v:SetClicked(false)
		end
	end
end

function PANEL:ClearInternalSub()
	for k, v in pairs(self.subs:GetChildren()) do
		v:SetClicked(false)
	end
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, 38, self:GetColor())
	draw.SimpleText(self:GetText() or "", "mLogs_category", w * 0.5, 21, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	local prefHeight = 38
	self.subs:SetPos(0, prefHeight)
	self.subs:SetSize(w, h)

	if (#self.subs:GetChildren() > 0) then
		for k, v in pairs(self.subs:GetChildren()) do
			v:SetSize(w, 28)
		end
	end

	self.subs:SetSize(w, select(2, self.subs:ChildrenSize()))
	prefHeight = prefHeight + select(2, self.subs:ChildrenSize())
	self.prefHeight = prefHeight
end

vgui.Register("mLogs_settingsCategory", PANEL, "DPanel")