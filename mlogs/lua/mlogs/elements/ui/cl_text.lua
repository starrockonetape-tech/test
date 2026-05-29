--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_text.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:74: in main chunk
]]

local PANEL = {}
AccessorFunc(PANEL, "m_lColor", "LastColor")

function PANEL:Init()
	self.layout = self:Add("DIconLayout")
	self:SetFont(mLogs.getLogFont() or "mLogs_smaller")
	self:SetMouseInputEnabled(false)
	self:Clear()
end

function PANEL:SetFont(font)
	self.font = font
	surface.SetFont(font)
	self.layout:SetSpaceX(select(1, surface.GetTextSize(" ")))
end

function PANEL:GetFont()
	return self.font
end

function PANEL:GetText()
	return self.rawText
end

function PANEL:Clear()
	self.layout:Clear()
	self:SetLastColor(color_white)
	self.rawText = ""
end

function PANEL:ParseData(data)
	self:Clear()

	for _, v in pairs(data) do
		if (type(v) == "table" and v.r) then
			self:SetLastColor(v)
		elseif (type(v) == "string") then
			self:AddString(v)
		end
	end
end

function PANEL:AddString(str)
	local txt = self.layout:Add("DLabel")
	txt:SetFont(self:GetFont())
	txt:SetTextColor(self:GetLastColor())
	txt:SetText(str)
	txt:SizeToContents()
	self.rawText = self.rawText .. " " .. str
end

function PANEL:Paint(w, h)
end

function PANEL:PerformLayout(w, h)
	self.layout:SetSize(w * 5, h)
end

vgui.Register("mLogs_text", PANEL, "DPanel")