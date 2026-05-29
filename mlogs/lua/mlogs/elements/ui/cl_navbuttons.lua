--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_navbuttons.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:83: in main chunk
]]

local PANEL = {}

function PANEL:Init()
	self.back = self:Add("mLogs_button")
	self.back:SetText("<")

	self.back.DoClick = function()
		if (self.OnBack) then
			self.OnBack()
		end
	end

	self.forward = self:Add("mLogs_button")
	self.forward:SetText(">")

	self.forward.DoClick = function()
		if (self.OnForward) then
			self.OnForward()
		end
	end
end

function PANEL:Paint(w, h)
end

function PANEL:PerformLayout(w, h)
	self.back:SetSize(w * 0.5 - 1, h)
	self.forward:SetPos(w * 0.5 + 1)
	self.forward:SetSize(w * 0.5 - 1, h)
end

vgui.Register("mLogs_navButtons", PANEL, "DPanel")