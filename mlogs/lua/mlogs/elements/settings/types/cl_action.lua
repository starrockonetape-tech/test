--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/types/cl_action.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:69: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_settingsBase")

function PANEL:Init()
	self.action = self:Add("mLogs_button")
	self.action:SetOutline(true)
end

function PANEL:GetData()
end

function PANEL:OnOption(option, data, cat)
	if (data == nil) then return end
	if (not cat[2]) then return end
	if (cat[1] == "client") then return end
	self.action:SetText(data)

	self.action.DoClick = function()
		if (option.are_you_sure_msg) then
			mLogs.query(mLogs.getLang("are_you_sure"), option.are_you_sure_msg, "Yes", function()
				self:SendAction(cat[2], option.tag)
			end, "No", function() end)
		else
			self:SendAction(cat[2], option.tag)
		end
	end
end

function PANEL:SendAction(cat, tag)
	mLogs.InteractInterface("settings_action", function()
		net.WriteString(cat)
		net.WriteString(tag)
	end)
end

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

vgui.Register("mLogs_settingsOption_action", PANEL, "mLogs_settingsBase")