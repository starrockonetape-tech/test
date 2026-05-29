--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_listview_column.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:85: in main chunk
]]

local BaseClass = baseclass.Get("DListView_Column")
local PANEL = {}
AccessorFunc(PANEL, "m_sFont", "Font")

function PANEL:Init()
	if (self.Header) then
		self.Header:Remove()
		self.Header = nil
	end

	self.Header = self:Add("mLogs_button")

	self.Header.DoClick = function()
		self:DoClick()
	end

	self.Header.DoRightClick = function()
		self:DoRightClick()
	end

	self.Header:SetFont("mLogs_smaller")
	self.Header.Paint = function() end
	self.DraggerBar = vgui.Create("DListView_DraggerBar", self)
	self:SetMinWidth(10)
	self:SetMaxWidth(1920 * 10)
end

function PANEL:SetFont(font)
	self.Header:SetFont(font)
end

function PANEL:Paint(w, h)
end

vgui.Register("mLogs_listView_column", PANEL, "DListView_Column")
local PANEL = {}
AccessorFunc(PANEL, "m_sText", "Text")
AccessorFunc(PANEL, "m_sFont", "Font")

function PANEL:Init()
	self:SetText("")
	self:SetFont("mLogs_smaller")
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.head)
	draw.SimpleText(self:GetText(), self:GetFont(), w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	surface.SetDrawColor(mLogs.config.colors.uiBorder)
	surface.DrawOutlinedRect(0, 0, w, h)
end

vgui.Register("mLogs_listView_label", PANEL, "DPanel")
local PANEL = {}

function PANEL:Init()
	self.Header = self:Add("mLogs_listView_label")
	self.DraggerBar = vgui.Create("DListView_DraggerBar", self)
	self:SetMinWidth(10)
	self:SetMaxWidth(1920 * 10)
end

function PANEL:Paint(w, h)
end

vgui.Register("mLogs_listView_columnPlain", PANEL, "mLogs_listView_column")