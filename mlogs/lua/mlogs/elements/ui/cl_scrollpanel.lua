--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_scrollpanel.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:78: in main chunk
]]

local BaseClass = baseclass.Get("DScrollPanel")
local PANEL = {}

function PANEL:Init()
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

function PANEL:PerformLayout(w, h)
	BaseClass.PerformLayout(self, w, h)
end

vgui.Register("mLogs_scrollPanel", PANEL, "DScrollPanel")