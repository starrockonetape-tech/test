--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logsadvance.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:55: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_sFont", "Font")

function PANEL:Init()
	self:SetFont("mLogs_help")
	self:SetMouseInputEnabled(true)
	self.direction = ">"
	self.tags = self:Add("mLogs_advSearchTags")

	self.tags.OnAdd = function(data)
		self.criteria:AddCriteria(data)
	end

	self.criteria = self:Add("mLogs_advSearchCriteria")
	self.criteria.limit = 10
	self.searchA = self:Add("mLogs_button")
	self.searchA:SetText("Search Deep Storage")
	self.searchA:SetOutline(true)

	self.searchA.DoClick = function()
		self:Search(true)
	end

	self.search = self:Add("mLogs_button")
	self.search:SetText("Search")
	self.search:SetOutline(true)

	self.search.DoClick = function()
		self:Search()
	end

	self.txtQuery = self:Add("mLogs_stringEntry")
	self.txtQuery:SetFont("mLogs_clearText")
	self.txtQuery:SetPlaceholder(mLogs.getLang("additional_text"))
	self.close = self:Add("mLogs_button")
	self.close:SetText("X")

	self.close.DoClick = function()
		self:Remove()
	end
end

function PANEL:Search(isDeep)
	if (not self.OnPage) then return end
	isDeep = tobool(isDeep)
	local criteria = self.criteria:GetCriteria() or {}
	local send = {}

	for k, v in pairs(criteria) do
		if (v.category and v.data) then
			table.insert(send, {
				type = v.category,
				data = v.data
			})
		end
	end

	local queryString = self.txtQuery:GetText() or ""

	local req = {
		type = "advanced",
		data = send
	}

	self.OnPage("logs", isDeep and "storage" or "all", req)
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	local mouseX = select(1, gui.MousePos())
	local panelX = select(1, self:GetPos())
	local panelHalfX = w * 0.5
	local panelXTotal = panelX + panelHalfX

	if (mouseX >= panelX and mouseX <= panelXTotal) then
		self.direction = ">"
	elseif (mouseX >= panelXTotal and mouseX <= panelX + w) then
		self.direction = "<"
	end

	draw.SimpleText(self.direction, "DermaDefault", w * 0.5, h * 0.4, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	draw.SimpleText(mLogs.getLang("advanced_search"), "mLogs_large", 4, h * 0.05, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	draw.RoundedBox(0, 0, h * 0.1, w, 1, mLogs.config.colors.border)
end

function PANEL:PerformLayout(w, h)
	self.close:SetSize(h * 0.1, h * 0.1)
	self.close:SetPos(w - self.close:GetWide(), 0)
	self.tags:SetPos(w * 0.03, h * 0.15)
	self.tags:SetSize(w * 0.45, h * 0.5)
	self.criteria:SetPos(w * 0.52, h * 0.15)
	self.criteria:SetSize(w * 0.45, h * 0.5)
	self.txtQuery:SetPos(w * 0.03, h * 0.7)
	self.txtQuery:SetSize(w * 0.94, h * 0.1)
	self.searchA:SetPos(w * 0.03, h * 0.85)
	self.searchA:SetSize(w * 0.47, h * 0.1)
	self.search:SetPos(w * 0.5 - 1, h * 0.85)
	self.search:SetSize(w * 0.47 + 1, h * 0.1)
end

function PANEL:Think()
	local mousex = math.Clamp(gui.MouseX(), 1, ScrW() - 1)
	local mousey = math.Clamp(gui.MouseY(), 1, ScrH() - 1)

	if (self.Dragging) then
		local x = mousex - self.Dragging[1]
		local y = mousey - self.Dragging[2]
		x = math.Clamp(x, 0, ScrW() - self:GetWide())
		y = math.Clamp(y, 0, ScrH() - self:GetTall())
		self:SetPos(x, y)
	end

	if (self.Hovered and mousey < (self.y + 24)) then
		self:SetCursor("sizeall")

		return
	end

	self:SetCursor("arrow")
end

function PANEL:OnMousePressed()
	if (gui.MouseY() < (self.y + 24)) then
		self.Dragging = {gui.MouseX() - self.x, gui.MouseY() - self.y}

		self:MouseCapture(true)

		return
	end
end

function PANEL:OnMouseReleased()
	self.Dragging = nil
	self:MouseCapture(false)
end

vgui.Register("mLogs_advancedSearch", PANEL, "EditablePanel")