--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/logs/cl_logs.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:57: in main chunk
]]

local BaseClass = baseclass.Get("mLogs_contentBase")
mLogs.categoryWeight = mLogs.categoryWeight or {}
local PANEL = {}

function PANEL:Init()
	self:SetTitleVisible(false)
	self.sidebar = self:Add("mLogs_sidebar")
	local cats = table.ClearKeys(mLogs.categories)
	table.sort(cats, function(a, b) return (mLogs.categoryWeight[a.tag] or a.weight or 1) > (mLogs.categoryWeight[b.tag] or b.weight or 1) end)

	for _, data in pairs(cats) do
		self:AddCategory(data)
	end

	self.logOptions = self.scroll:Add("mLogs_logsOptions")

	self.logOptions.OnPage = function(req)
		self.logView:FetchLogs(self.sh[1], self.sh[2], req)
	end

	self.logOptions.OnPageOverride = function(c_tag, h_tag, req)
		self:SelectHook(c_tag, h_tag, req)
	end

	self.logView = self.scroll:Add("mLogs_logsView")

	self.logView.OnPageData = function(pageData)
		self.logOptions:SetPageData(pageData, self.sh and self.sh[3] or false)
	end

	self:SelectHook("logs", "all")
end

function mLogs.createLogInfoPanel()
	if (not ValidPanel(mLogs.mainFrame)) then return end
	if (mLogs.logInfo and ValidPanel(mLogs.logInfo)) then return end
	local mPX, mPY = mLogs.mainFrame:GetPos()
	local mSW, mSH = mLogs.mainFrame:GetSize()
	mLogs.logInfo = vgui.Create("mLogs_logsInfo")
	mLogs.logInfo:SetVisible(false)
	mLogs.logInfo:SetPos(mPX, mPY + mSH + ScrH() * 0.015)
	mLogs.logInfo:SetSize(mSW, ScrH() * 0.12)
end

function PANEL:OnShowPanel()
	if (ValidPanel(mLogs.logInfo)) then return end
	mLogs.createLogInfoPanel()
end

function PANEL:SelectHook(categoryName, tag, query)
	if (self.sh and self.sh[1] == categoryName and self.sh[2] == tag and not query) then return end

	for k, v in pairs(self.sidebar:GetItems()) do
		if (v.pnl and ValidPanel(v.pnl)) then
			local pnl = v.pnl

			if (pnl:GetCategory() and pnl:GetCategory().tag == categoryName) then
				pnl:SetInternalHook(tag)
			else
				pnl:ClearInternalHook()
			end
		end
	end

	self.logView:FetchLogs(categoryName, tag, query)

	self.sh = {categoryName, tag, query}
end

function PANEL:AddCategory(data)
	local pnl = self.sidebar:Add("mLogs_logsCategory")
	pnl:SetCategory(data)

	pnl.OnSelectHook = function(category, hookData)
		self:SelectHook(category.tag, hookData.tag)
	end

	self.sidebar:AddItem(pnl, nil, 42, 1)
end

function PANEL:Paint(w, h)
	BaseClass.Paint(self, w, h)
end

function PANEL:OnRemove()
	if (ValidPanel(mLogs.logInfo)) then
		mLogs.logInfo:Remove()
	end
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
	self.sidebar:SetSize(w * 0.2, h)
	self.yPos = self.yPos + self.ySpacing
	self.logView:SetPos(w * 0.2 + w * 0.5 - w * self.pM * 0.5, self.yPos)
	self.logView:SetSize(w * self.pM - w * 0.2, h * 0.82)
	self.yPos = self.yPos + h * 0.82
	self.yPos = self.yPos + self.ySpacing
	self.logOptions:SetPos(w * 0.2 + w * 0.5 - w * self.pM * 0.5, self.yPos)
	self.logOptions:SetSize(w * self.pM - w * 0.2, h * 0.12)
	self.yPos = self.yPos + h * 0.12

	if (ValidPanel(mLogs.mainFrame) and ValidPanel(mLogs.logInfo)) then
		local mPX, mPY = mLogs.mainFrame:GetPos()
		local mSW, mSH = mLogs.mainFrame:GetSize()
		mLogs.logInfo:SetPos(mPX, mPY + mSH + ScrH() * 0.015)
		mLogs.logInfo:SetSize(mSW, ScrH() * 0.12)
	end
end

vgui.Register("mLogs_logs", PANEL, "mLogs_contentBase")