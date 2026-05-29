--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_main_npc/lua/entities/main_npc/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local offset = Vector(0, 0, 80)
local orange = Color(255, 138, 8)

function ENT:Draw()
	self:DrawModel()

	local origin = self:GetPos()

	if LocalPlayer():GetPos():DistToSqr(self:GetPos()) > 500000 then return end

	self.up = self.up or self:OBBMaxs().z + 6

	local pos = origin + offset
	local ang = LocalPlayer():GetAngles()
	ang.p = 0
	ang:RotateAroundAxis(ang:Forward(), 90)
	ang:RotateAroundAxis(ang:Right(), 90)

	local text = "[LYG] Menu"

	surface.SetFont("MNPC:NPC")
	local w, h = surface.GetTextSize(text)
	local pad = 16
	w = w + pad * 2
	h = h + pad * 2

	cam.Start3D2D(pos, ang, 0.04)

		draw.RoundedBox(8, -w * 0.5, -pad, w, h, orange)
		draw.SimpleText(text, "MNPC:NPC", 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

	cam.End3D2D()
end