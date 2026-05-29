--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_sidebar.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:77: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	self.items = {}
	self.scroll = self:Add("mLogs_scrollPanel")
	self.layout = self.scroll:Add("DIconLayout")
	self.layout:SetSpaceY(4)
end

function PANEL:ResetLayout()
	self.layout:Clear()
	self:InvalidateLayout()
end

function PANEL:AddItem(pnl, w, h, wMul, hMul)
	table.insert(self.items, {
		pnl = self.layout:Add(pnl),
		wMul = wMul,
		hMul = hMul,
		w = w,
		h = h
	})
end

function PANEL:GetItems()
	return self.items
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.sidebar)
end

function PANEL:PerformLayout(w, h)
	self.scroll:SetSize(w, h)
	self.layout:SetSize(w, h)

	if (#self.items > 0) then
		for k, v in pairs(self.items) do
			v.pnl:SetSize(v.pnl.prefWidth or v.w or w * v.wMul, v.pnl.prefHeight or v.h or h * v.hMul)
		end
	end

	self.layout:SetSize(w, select(2, self.layout:ChildrenSize()))
	self.layout:Layout()
end

function PANEL:SetView(pnl)
	self.view = pnl
end

vgui.Register("mLogs_sidebar", PANEL, "DPanel")