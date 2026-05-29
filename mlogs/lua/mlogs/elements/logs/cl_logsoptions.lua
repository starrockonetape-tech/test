--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logsoptions.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:50: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	self.pageData = {
		page = 1,
		totalPages = 1,
		query = ""
	}

	self.navButtons = self:Add("mLogs_navButtons")

	self.navButtons.OnForward = function()
		self:UpdateLogSelection(true)
	end

	self.navButtons.OnBack = function()
		self:UpdateLogSelection(false)
	end

	self.advSearch = self:Add("mLogs_button")
	self.advSearch:SetOutline(true)
	self.advSearch:SetFont("mLogs_logButtons")
	self.advSearch:SetText("+")
	self.advSearch:SetTooltip(mLogs.getLang("advanced_search"))

	self.advSearch.DoClick = function()
		if (ValidPanel(mLogs.advancedSearch)) then
			mLogs.advancedSearch:MoveToFront()

			return
		end

		mLogs.advancedSearch = vgui.Create("mLogs_advancedSearch")
		mLogs.advancedSearch:SetSize(ScrW() * 0.4, ScrH() * 0.45)
		mLogs.advancedSearch:Center()
		mLogs.advancedSearch:MakePopup()

		mLogs.advancedSearch.OnPage = function(c_tag, h_tag, req)
			if (self.OnPageOverride) then
				self.OnPageOverride(c_tag, h_tag, req)
			end
		end
	end

	self.iSearch = self:Add("mLogs_stringEntry")
	self.iSearch:SetFont("mLogs_clearText")
	self.iSearch:SetPlaceholder(mLogs.getLang("quick_search"))
	self.iSearch.lastString = ""
	self.iSearch.lastTime = CurTime()

	self.iSearch.Think = function(s)
		local str = s:GetText() or ""

		if (str ~= s.lastString) then
			s.lastString = str
			s.lastTime = CurTime()
			s.lastSearch = nil
		end

		if (str ~= "" and s.lastSearch ~= str and str ~= self.pageData.query and (CurTime() - s.lastTime) > 1.5) then
			self:UpdateLogSelection(nil, nil, str)
			s.lastSearch = str
		end
	end

	self.jump = self:Add("mLogs_button")
	self.jump:SetOutline(true)
	self.jump:SetFont("mLogs_logButtons")
	self.jump:SetText(mLogs.getLang("jump"))

	self.jump.DoClick = function()
		mLogs.stringRequest(mLogs.getLang("jump_to_page"), mLogs.getLang("jump_to_page_desc"), nil, function(txt)
			if (not tonumber(txt)) then return end
			self:UpdateLogSelection(nil, tonumber(txt))
		end, function() end, mLogs.getLang("jump"), nil, true)
	end
end

function PANEL:OnRemove()
	if (ValidPanel(mLogs.advancedSearch)) then
		mLogs.advancedSearch:Remove()
	end
end

function PANEL:UpdateLogSelection(forwardOrBack, forcePage, query, fq)
	if not self.OnPage then return end

	if (fq) then
		self.OnPage(fq)

		return
	end

	local req = {
		query = query or "",
		page = 1
	}

	local newPage = 1

	if (forcePage) then
		newPage = forcePage
	else
		local page = self.pageData.page or 1
		newPage = (forwardOrBack == nil and page) or (page + ((forwardOrBack and 1) or -1))
	end

	req.page = math.Clamp(newPage, 1, (self.pageData.totalPages or 1))

	if (self.advQuery) then
		local page = req.page
		req = self.advQuery
		req.page = page
	elseif (self.iSearch:GetText()) then
		req.query = self.iSearch:GetText()
		req.type = "quick"
	end

	if (self:CheckSame(req)) then return end
	self.OnPage(req)
end

function PANEL:CheckSame(req)
	return (req.type and req.type == "advanced" or req.query == (self.pageData.query or "")) and req.page == (self.pageData.page or 1)
end

function PANEL:SetPageData(pageData, queryDetails)
	self.pageData = pageData
	local q = pageData.query or ""

	if (self.iSearch:GetText() ~= q) then
		self.iSearch:SetText(q)
	end

	if (queryDetails) then
		self.advQuery = queryDetails
	else
		self.advQuery = nil
	end
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.panel)
	draw.SimpleText(mLogs.getLang("page_x_x", self.pageData.page, self.pageData.totalPages), "mLogs_small", w * 0.1 + w * 0.02, h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	local currentW = 12
	self.navButtons:SetSize(w * 0.1, h * 0.6)
	self.navButtons:SetPos(currentW, h * 0.5 - self.navButtons:GetTall() * 0.5)
	currentW = currentW + w * 0.1
	local icurrentW = w - 12
	self.advSearch:SetSize(w * 0.03, h * 0.6)
	icurrentW = icurrentW - self.advSearch:GetWide()
	self.advSearch:SetPos(icurrentW, h * 0.5 - self.navButtons:GetTall() * 0.5)
	self.iSearch:SetSize(w * 0.35, h * 0.6)
	icurrentW = icurrentW - self.iSearch:GetWide() + 1
	self.iSearch:SetPos(icurrentW, h * 0.5 - self.navButtons:GetTall() * 0.5)
	self.jump:SetSize(w * 0.1, h * 0.6)
	icurrentW = icurrentW - self.jump:GetWide() + 1
	self.jump:SetPos(icurrentW, h * 0.5 - self.navButtons:GetTall() * 0.5)
end

vgui.Register("mLogs_logsOptions", PANEL, "DPanel")