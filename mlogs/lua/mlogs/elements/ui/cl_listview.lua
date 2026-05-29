--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_listview.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:86: in main chunk
]]

local BaseClass = baseclass.Get("DListView")
local PANEL = {}
AccessorFunc(PANEL, "m_cBGColor", "BGColor")
AccessorFunc(PANEL, "m_bEditable", "Editable")

function PANEL:Init()
	self:SetBGColor(mLogs.config.colors.panel)
	self:SetEditable(false)
	self:SetHeaderHeight(20)
	self:SetDataHeight(24)
	local color = mLogs.config.colors.scrollGrip
	self.VBar:SetHideButtons(true)
	self.VBar:SetWide(5)
	self.VBar.Paint = function() end
	self.alpha = color.a
	self.oldY = 0
	self.lastChange = CurTime()

	self.VBar.btnGrip.Paint = function(s, w, h)
		if (s.y ~= self.oldY) then
			self.lastChange = CurTime()
			self.alpha = color.a
		end

		local time = CurTime() - (self.lastChange + 4)

		if (self.alpha > 0 and (CurTime() - self.lastChange) > 3 and time < 0) then
			self.alpha = Lerp(math.abs(time), 0, color.a)
		end

		self.oldY = s.y
		draw.RoundedBox(0, 0, 0, w, h, Color(color.r, color.b, color.g, self.alpha))
	end
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, self:GetBGColor())
end

function PANEL:AddColumn(strName, iPosition)
	local pColumn = nil

	if (self.m_bSortable) then
		pColumn = vgui.Create("mLogs_listView_column", self)
	else
		pColumn = vgui.Create("mLogs_listView_columnPlain", self)
	end

	pColumn:SetName(strName)
	pColumn:SetZPos(10)

	if (iPosition) then
		table.insert(self.Columns, iPosition, pColumn)

		for i = 1, #self.Columns do
			self.Columns[i]:SetColumnID(i)
		end
	else
		local ID = table.insert(self.Columns, pColumn)
		pColumn:SetColumnID(ID)
	end

	self:InvalidateLayout()

	return pColumn
end

function PANEL:AddLine(...)
	self:SetDirty(true)
	self:InvalidateLayout()
	local Line = vgui.Create("mLogs_listView_line", self.pnlCanvas)
	local ID = table.insert(self.Lines, Line)
	Line:SetListView(self)
	Line:SetID(ID)
	Line:SetEditable(self:GetEditable())

	for k, v in pairs(self.Columns) do
		Line:SetColumnText(k, "")
	end

	for k, v in pairs({...}) do
		Line:SetColumnText(k, v)
	end

	local SortID = table.insert(self.Sorted, Line)

	if (SortID % 2 == 1) then
		Line:SetAltLine(true)
	end

	return Line
end

function PANEL:Clear()
	BaseClass.Clear(self)
end

function PANEL:PerformLayout(w, h)
	local Wide = self:GetWide()
	local YPos = 0

	if (IsValid(self.VBar)) then
		self.VBar:SetPos(self:GetWide() - 4, 0)
		self.VBar:SetSize(4, self:GetTall())
		self.VBar:SetUp(self.VBar:GetTall() - self:GetHeaderHeight(), self.pnlCanvas:GetTall())
		YPos = self.VBar:GetOffset()

		if (self.VBar.Enabled) then
			Wide = Wide - 4
		end
	end

	if (self.m_bHideHeaders) then
		self.pnlCanvas:SetPos(0, YPos)
	else
		self.pnlCanvas:SetPos(0, YPos + self:GetHeaderHeight())
	end

	self.pnlCanvas:SetSize(Wide, self.pnlCanvas:GetTall())
	self:FixColumnsLayout()

	if (self:GetDirty(true)) then
		self:SetDirty(false)
		local y = self:DataLayout()
		self.pnlCanvas:SetTall(y)
		self:InvalidateLayout(true)
	end
end

vgui.Register("mLogs_listView", PANEL, "DListView")