--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logsinfo.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:51: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	mLogs.logger.updateLocalState()
	self.basicInfo = self:Add("mLogs_logsInfo_basic")
	self.fullLog = self:Add("mLogs_stringEntry")
	self.fullLog:SetMultiline(true)
	self.fullLog.AllowInput = function() return true end
	self.fullLog:SetFont("mLogs_fullLog")
	self.cardList = self:Add("mLogs_logsInfo_cards")
end

function PANEL:Paint(w, h)
	if (mLogs.config.blur.bg) then
		mLogs.drawBlur(self, w, h)
	else
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
		draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	end

	if (not self.logData) then
		draw.SimpleText(mLogs.getLang("select_log_info"), "mLogs_large", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

		return
	end
end

function PANEL:SetLog(logData, hookData)
	self.logData = logData
	self.hookData = hookData
	self.categoryData = mLogs.categories[hookData.category] or {}
	self.basicInfo:SetInfo(hookData.name, self.categoryData.color or nil, logData.time)
	self.fullLog:SetText(logData.str)
	self.cardList:SetData(logData.raw and logData.raw.data)
end

function PANEL:PerformLayout(w, h)
	self.basicInfo:SetSize(w * 0.2, h)
	self.fullLog:SetPos(w * 0.2, 0)
	self.fullLog:SetSize(w * 0.35, h)
	self.cardList:SetSize(w * 0.45, 48)
	self.cardList:SetPos(w * 0.55, h * 0.5 - self.cardList:GetTall() * 0.5)
end

vgui.Register("mLogs_logsInfo", PANEL, "DPanel")
local PANEL = {}

function PANEL:Init()
	self.Category = self:Add("mLogs_button")
	self.Category:SetOutline(true)
	self.Time = self:Add("mLogs_button")
	self.Time:SetOutline(true)
end

function PANEL:SetInfo(category, color, time)
	if (color) then
		self.Category:SetBGColor(color)
		self.Category:SetHoverColor(Color(color.r - 10, color.g - 10, color.b - 10, color.a - 10))
	end

	self.Category:SetText(category)

	self.Category.DoClick = function()
		mLogs.copy(category)
	end

	self.Time:SetText(time)

	self.Time.DoClick = function()
		mLogs.copy(time)
	end
end

function PANEL:Paint(w, h)
end

function PANEL:PerformLayout(w, h)
	self.Category:SetSize(w, h * 0.5)
	self.Time:SetPos(0, h * 0.5 - 1)
	self.Time:SetSize(w, h * 0.5 + 1)
end

vgui.Register("mLogs_logsInfo_basic", PANEL, "DPanel")
local PANEL = {}

function PANEL:Init()
	self.layout = self:Add("mLogs_horizontalScroller")
	self.layout:SetOverlap(-14)
end

function PANEL:SetData(data)
	if (not data) then return end
	self.layout:Clear()

	for k, v in pairs(data or {}) do
		if (type(v) ~= "table" or not v.type) then continue end

		if (mLogs.getDefinitionCard(v.type)) then
			local cardData = mLogs.getDefinitionCard(v.type)(self, v)

			if (cardData) then
				self:CreateCard(cardData)
			end
		end
	end

	self:InvalidateLayout()
end

function PANEL:CreateCard(cardData)
	local card = self.layout:Add("mLogs_logsInfo_card")
	self.layout:AddPanel(card)
	card:SetData(cardData)
end

function PANEL:Paint(w, h)
end

local cardWidth = 196

function PANEL:PerformLayout(w, h)
	self.layout:SetSize(w, h)

	for k, v in pairs(self.layout.Panels or {}) do
		if (ValidPanel(v)) then
			v:InvalidateLayout(true)
			v:SetSize(cardWidth + (v.extraW or 0), h)
		end
	end

	self.layout:InvalidateLayout()
end

vgui.Register("mLogs_logsInfo_cards", PANEL, "DPanel")
local PANEL = {}

function PANEL:Init()
	self.Header = self:Add("mLogs_button")
	self.Header:SetOutline(true)
	self.Header:SetFont("mLogs_cardText")
	self.Header:SetLeftAlign(true)

	self.Header.DoClick = function(s)
		mLogs.copy(s:GetText())
	end

	self.Desc = self:Add("mLogs_button")
	self.Desc:SetOutline(true)
	self.Desc:SetFont("mLogs_cardText")
	self.Desc:SetLeftAlign(true)

	self.Desc.DoClick = function(s)
		mLogs.copy(s:GetText())
	end

	self.layout = self:Add("DIconLayout")
	self.layout:SetSpaceX(4)
	self.layout:SetSpaceY(4)
	self.iconSize = 16
end

function PANEL:SetData(data)
	if (not data) then return end

	if (ValidPanel(data.img)) then
		data.img:SetParent(self)
		self.img = data.img
	end

	self.Header:SetText(data.header)
	self.Desc:SetText(data.desc)
	self.layout:Clear()

	for k, v in pairs(data.tags or {}) do
		local icon = self.layout:Add("DImageButton")
		icon:SetSize(self.iconSize, self.iconSize)
		icon:SetImage(v.icon)
		icon:SetTooltip(v.str)

		icon.DoClick = function()
			mLogs.copy(v.str)
		end
	end
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.panel)
end

function PANEL:PerformLayout(w, h)
	if (ValidPanel(self.img)) then
		self.img:SetSize(h, h)
	end

	self.Header:SetSize(cardWidth - h, h * 0.5)
	self.Header:SetPos(h, 0)
	self.Desc:SetSize(cardWidth - h, h * 0.5 - 1)
	self.Desc:SetPos(h, h * 0.5 + 1)
	self.layout:SetPos(cardWidth + 4, 4)
	local num = #self.layout:GetChildren()
	local even = num % 2 == 0
	local totalW = ((even and 14 or 18) + self.layout:GetSpaceX()) * #self.layout:GetChildren() * 0.5
	self.layout:SetSize(totalW + (num > 0 and 4 or 0), h - 8)
	self.layout:Layout()
	self.extraW = self.layout:GetWide() + (num > 0 and 8 or 0)
end

vgui.Register("mLogs_logsInfo_card", PANEL, "DPanel")