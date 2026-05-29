--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_popup.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:81: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_sTitle", "Title")

function PANEL:Init()
	self.startTime = CurTime()
	self.header = self:Add("DPanel")

	self.header.Paint = function(s, w, h)
		draw.SimpleText(self:GetTitle() or "", "mLogs_large", w * 0.5, h * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		draw.RoundedBox(0, 0, h - 2, w, 2, mLogs.config.colors.border)
	end

	self.message = self:Add("DLabel")
	self.message:SetFont("mLogs_small")
	self.message:SetAutoStretchVertical(true)
	self.message:SetWrap(true)
	self.message:SetTextColor(color_white)
	self.confirm = self:Add("mLogs_button")
	self.confirm:SetText("Ok")

	self.confirm.DoClick = function()
		self:Remove()
	end
end

function PANEL:SetDuration(num)
	if (num and num > 0) then
		self.EndDuration = CurTime() + num

		timer.Simple(num, function()
			if (ValidPanel(self)) then
				self:Remove()
			end
		end)
	end
end

function PANEL:SetMessage(msg)
	self.message:SetText(msg)
end

function PANEL:Paint(w, h)
	Derma_DrawBackgroundBlur(self, self.startTime)
	draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
	draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)

	if (self.EndDuration) then
		self.confirm:SetText("Ok (" .. math.Round(self.EndDuration - CurTime()) .. ")")
	end
end

function PANEL:PerformLayout(w, h)
	self.header:SetSize(w, h * 0.2)
	self.message:SetPos(w * 0.02, h * 0.2 + 8)
	self.message:SetWide(w * 0.94)
	self.message:SizeToContentsY()
	self.confirm:SetSize(w, h * 0.2)
	self.confirm:SetPos(0, h - self.confirm:GetTall())
end

local function MoveThink(anim, panel, fraction)
	if (not anim.currentSize) then
		anim.currentSize = {
			w = 0,
			h = 0
		}
	end

	local newW = mLogs.easeInOutBack(fraction * anim.duration, anim.currentSize.w, anim.endSize.w - anim.currentSize.w, anim.duration)
	local newH = mLogs.easeInOutBack(fraction * anim.duration, anim.currentSize.h, anim.endSize.h - anim.currentSize.h, anim.duration)
	panel:SetSize(newW, newH)
	panel:Center()
end

function PANEL:easeInOutBack(w, h, length, delay, ease, callback)
	local anim = self:NewAnimation(length, delay, ease, callback)
	anim.duration = length

	anim.endSize = {
		w = w,
		h = h
	}

	anim.Think = MoveThink
end

vgui.Register("mLogs_popup", PANEL, "DPanel")