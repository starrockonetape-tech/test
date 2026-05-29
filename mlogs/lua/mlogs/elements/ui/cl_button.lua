--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_button.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:90: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_bClicked", "Clicked")
AccessorFunc(PANEL, "m_cBGColor", "BGColor")
AccessorFunc(PANEL, "m_cHoverColor", "HoverColor")
AccessorFunc(PANEL, "m_cTextColor", "TextColor")
AccessorFunc(PANEL, "m_sFont", "Font")
AccessorFunc(PANEL, "m_sIcon", "Icon")
AccessorFunc(PANEL, "m_bOutline", "Outline", FORCE_BOOL)

function PANEL:Init()
	self:SetMouseInputEnabled(true)
	self:SetCursor("hand")
	self:SetFont("mLogs_default")
end

function PANEL:SetLeftAlign(bool)
	self.lAlign = bool
end

function PANEL:Paint(w, h)
	if (self.Hovered or self:GetClicked()) then
		draw.RoundedBox(0, 0, 0, w, h, self:GetHoverColor() or mLogs.config.colors.hover)
	else
		draw.RoundedBox(0, 0, 0, w, h, self:GetBGColor() or mLogs.config.colors.head)
	end

	if (self:GetOutline()) then
		surface.SetDrawColor(mLogs.config.colors.uiBorder)
		surface.DrawOutlinedRect(0, 0, w, h)
	end

	if (self:GetIcon()) then
		surface.SetMaterial(mLogs.GetPNG(self:GetIcon()))
		surface.SetDrawColor(color_white)
		surface.DrawTexturedRect(w * 0.2, h * 0.2, w * 0.7, h * 0.7)
	elseif (self.txt) then
		draw.SimpleText(self.txt, self:GetFont(), self.lAlign and 4 or w * 0.5, h * 0.5, self:GetTextColor() or color_white, self.lAlign and TEXT_ALIGN_LEFT or TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
end

function PANEL:SetText(txt)
	self.txt = txt
end

function PANEL:GetText()
	return self.txt
end

function PANEL:OnMousePressed(enum)
	if (self.DoClick and enum == MOUSE_LEFT) then
		self.DoClick(self)
	elseif (self.DoRightClick and enum == MOUSE_RIGHT) then
		self.DoRightClick(self)
	end
end

vgui.Register("mLogs_button", PANEL, "DPanel")