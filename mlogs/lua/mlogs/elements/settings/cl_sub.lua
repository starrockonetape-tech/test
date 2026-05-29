--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/settings/cl_sub.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:70: in main chunk
]]

local PANEL = {}
local BaseClass = baseclass.Get("mLogs_button")
AccessorFunc(PANEL, "m_cColor", "Color")
AccessorFunc(PANEL, "m_sText", "Text")

function PANEL:Init()
	self:SetColor(color_white)
	self:SetText("")
	self.gradTime = 0.1
end

function PANEL:SetData(data)
	self:SetText(data.name)
	self.data = data
end

function PANEL:GetData()
	return self.data
end

function PANEL:Paint(w, h)
	BaseClass.Paint(self, w, h)

	if (not self.Hovered and self.LastHovered) then
		self.LastHovered = nil
	elseif (self.Hovered and not self.LastHovered) then
		self.LastHovered = CurTime()
	end

	if (self.LastHovered or self:GetClicked()) then
		local frac = self:GetClicked() and 1 or math.Clamp((CurTime() - self.LastHovered) / self.gradTime, 0, 1)
		surface.SetDrawColor(self:GetColor())
		surface.SetMaterial(mLogs.getPNG("vgui/gradient-l"))
		surface.DrawTexturedRect(0, 0, self:GetClicked() and w * 0.5 or Lerp(frac, 0, w * 0.5), h)
	end

	draw.SimpleText(self:GetText() or "", "mLogs_hook", 8, h * 0.5, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	draw.RoundedBox(0, 0, h - 1, w, 1, mLogs.config.colors.panel)
end

function PANEL:PerformLayout(w, h)
end

vgui.Register("mLogs_settingsSub", PANEL, "mLogs_button")