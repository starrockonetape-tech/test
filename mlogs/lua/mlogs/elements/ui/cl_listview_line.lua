--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_listview_line.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:84: in main chunk
]]

local PANEL = {}

function PANEL:Init()
end

function PANEL:Paint()
end

function PANEL:SetText()
	if (ValidPanel(self.txtLabel)) then
		self.txtLabel:Remove()
		self.txtLabel = nil
	end

	local val = self.Value

	if (type(val) == "table") then
		self.type = val.type

		if (val.type == "number") then
			self.txtLabel = self:Add("mLogs_numberEntry")
			self.txtLabel:SetValue(val.value)
			self.GetValue = function(s) return self.txtLabel:GetValue() end
		elseif (val.type == "img_button") then
			self.txtLabel = self:Add("DImageButton")
			self.txtLabel:SetImage(val.image)

			self.txtLabel.DoClick = function()
				val.doClick(self:GetParent())
			end
		end
	else
		self.txtLabel = self:Add("mLogs_stringEntry")
		self.txtLabel:SetValue(tostring(val))
		self.GetValue = function(s) return self.txtLabel:GetValue() end
	end

	self.txtLabel:SetFont(mLogs.getLogFont() or "mLogs_logFont")
	self:InvalidateLayout()
end

function PANEL:PerformLayout(w, h)
	if (ValidPanel(self.txtLabel)) then
		if (self.type == "img_button") then
			self.txtLabel:SetSize(16, 16)
		else
			self.txtLabel:SetSize(w * 0.9, h * 0.7)
		end

		self.txtLabel:SetPos(w * 0.5 - self.txtLabel:GetWide() * 0.5, h * 0.5 - self.txtLabel:GetTall() * 0.5)
	end
end

vgui.Register("mLogs_listView_lineEditable", PANEL, "DPanel")
local PANEL = {}

function PANEL:Init()
	self:SetTextInset(5, 0)
	self:SetFont(mLogs.getLogFont() or "mLogs_logFont")
	self:SetTextColor(color_white)
end

vgui.Register("mLogs_listView_lineLabel", PANEL, "DLabel")
local BaseClass = baseclass.Get("DListViewLine")
local PANEL = {}
AccessorFunc(PANEL, "m_bEditable", "Editable")

function PANEL:Init()
	self:SetSelectable(true)
	self:SetMouseInputEnabled(true)
	self.Columns = {}
	self.Data = {}
end

function PANEL:Paint(w, h)
	if (self.m_bAlt) then
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.tableAlternate)
	else
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.panel)
	end

	if (self.Hovered) then
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.hover)
	end

	if (self:IsSelected()) then
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.tableHighlight)
	end
end

function PANEL:SetColumnText(i, strText)
	if (type(strText) == "Panel") then
		if (IsValid(self.Columns[i])) then
			self.Columns[i]:Remove()
		end

		strText:SetParent(self)
		self.Columns[i] = strText
		self.Columns[i].Value = strText

		return
	end

	if (type(strText) == "table") then
		if (IsValid(self.Columns[i])) then
			self.Columns[i]:Remove()
		end

		self.Columns[i] = vgui.Create("mLogs_text", self)
		self.Columns[i]:SetMouseInputEnabled(false)
		self.Columns[i]:ParseData(strText)
		self.Columns[i].Value = self.Columns[i]:GetText()

		return
	end

	if (not IsValid(self.Columns[i])) then
		if (self:GetEditable()) then
			self.Columns[i] = vgui.Create("mLogs_listView_lineEditable", self)
			self.Columns[i]:SetMouseInputEnabled(true)
			self.Columns[i]:SetKeyboardInputEnabled(true)
		else
			self.Columns[i] = vgui.Create("mLogs_listView_lineLabel", self)
			self.Columns[i]:SetMouseInputEnabled(false)
		end
	end

	self.Columns[i].Value = strText
	self.Columns[i]:SetText(tostring(strText))

	return self.Columns[i]
end

PANEL.SetValue = PANEL.SetColumnText

function PANEL:SetTextColor(col)
	for k, v in pairs(self.Columns) do
		v:SetTextColor(col)
	end
end

vgui.Register("mLogs_listView_line", PANEL, "DListViewLine")