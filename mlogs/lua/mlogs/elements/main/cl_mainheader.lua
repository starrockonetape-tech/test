--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/main/cl_mainheader.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:59: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	self.close = self:Add("mLogs_button")
	self.close:SetText("X")
	self.logs = self:Add("mLogs_button")
	self.logs:SetText(mLogs.getLang("logs"))
	self.logs:SetClicked(true)
	self.settings = self:Add("mLogs_button")
	self.settings:SetText(mLogs.getLang("settings"))
end

function PANEL:SetClosePanel(pnl)
	self.close.DoClick = function(btn)
		if (ValidPanel(pnl)) then
			pnl:Close()
		end
	end

	self.logs.DoClick = function(btn)
		if (ValidPanel(pnl)) then
			pnl:SwitchPanel("mLogs_logs")
			self.logs:SetClicked(true)
			self.settings:SetClicked(false)
		end
	end

	self.settings.DoClick = function(btn)
		if (ValidPanel(pnl)) then
			pnl:SwitchPanel("mLogs_settings")
			self.logs:SetClicked(false)
			self.settings:SetClicked(true)
		end
	end
end

function PANEL:Paint(w, h)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.head)
	draw.SimpleText(mLogs.getLang("mlogs"), "mLogs_Logo", w * 0.01, h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
end

function PANEL:PerformLayout(w, h)
	self.close:SetSize(h, h)
	local totalW = w - self.close:GetWide()
	self.close:SetPos(totalW, 0)
	self.settings:SetSize(w * 0.15, h)
	totalW = totalW - self.settings:GetWide()
	self.settings:SetPos(totalW, 0)
	self.logs:SetSize(w * 0.15, h)
	totalW = totalW - self.logs:GetWide()
	self.logs:SetPos(totalW, 0)
end

vgui.Register("mLogs_mainHeader", PANEL, "DPanel")