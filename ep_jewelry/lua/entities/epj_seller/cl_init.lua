--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/entities/epj_seller/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local color_background = Color(39, 39, 39)
local color_header = Color(140, 0, 255)
local color_box = Color(54, 54, 54)
local color_text = Color(255, 255, 255)
local color_text_faded = Color(255, 255, 255, 156)
local color_commission = Color(237, 105, 81)
local color_interact = Color(72, 223, 147)

local offset = Vector(0, 0, 85)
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

    local fee = EPJewelry.Config.LaunderingFee or 0.30

    cam.Start3D2D(pos, ang3D2D, 0.05)
        draw.RoundedBox(6, -210, -40, 420, 220, color_background)
        draw.RoundedBoxEx(6, -210, -40, 420, 15, color_header, true, true, false, false)

        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.seller_title"), EPLIB.Fonts.Get(16), 0, 10, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.seller_subtitle"), EPLIB.Fonts.Get(10), 0, 50, color_text_faded, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.RoundedBox(4, -125, 75, 250, 30, color_box)
        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.seller_commission"):format(math.floor(fee * 100)), EPLIB.Fonts.Get(10), 0, 90, color_commission, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        if distance < (150 * 150) then
            draw.RoundedBox(8, -110, 120, 220, 38, color_interact)
            draw.RoundedBox(8, -108, 122, 216, 34, Color(54, 54, 54, 157))
            draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.use_sell"), EPLIB.Fonts.Get(8), 0, 127, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
    cam.End3D2D()
end
