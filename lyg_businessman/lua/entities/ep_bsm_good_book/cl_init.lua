--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/entities/ep_bsm_good_book/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local color_box = Color(66, 228, 134)
local color_box_border = Color(39, 39, 39)

local offset = Vector(2, 2, 10)
local ang3D2D = Angle(0, 0, 90)
function ENT:Draw()
    self:DrawModel()

    local distance = LocalPlayer():GetPos():DistToSqr(self:GetPos())
    if distance > 190000 then return end

    local pos = self:GetPos() + offset

    local ang = LocalPlayer():EyeAngles()
    ang:RotateAroundAxis(ang:Forward(), 90)
    ang:RotateAroundAxis(ang:Right(), 90)
    ang3D2D.y = ang.y

    cam.Start3D2D(pos, ang3D2D, 0.05)
        draw.RoundedBox(5, -135, -200, 400, 97, color_box)
        draw.RoundedBox(5, -135, -210, 400, 100, color_box_border)
        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ent.goodbook"), EPLIB.Fonts.Get(18), 60, -160, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    cam.End3D2D()
end
