--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/entities/epj_bag/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local color_background = Color(39, 39, 39)
local color_header = Color(140, 0, 255)
local color_box = Color(54, 54, 54)
local color_text = Color(255, 255, 255)
local color_text_faded = Color(255, 255, 255, 156)
local color_value = Color(72, 223, 147)

local offset = Vector(0, 0, 25)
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

    local totalValue = self:GetEPLibNWVar("totalValue", 0)
    local itemCount = self:GetEPLibNWVar("itemCount", 0)
    local maxItems = EPJewelry.Config.BagMaxItems or 10

    cam.Start3D2D(pos, ang3D2D, 0.06)
        draw.RoundedBox(6, -150, -35, 300, 100, color_background)
        draw.RoundedBoxEx(6, -150, -35, 300, 15, color_header, true, true, false, false)

        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.bag_loot"), EPLIB.Fonts.Get(12), 0, -5, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.bag_objects"):format(itemCount, maxItems), EPLIB.Fonts.Get(8), 0, 20, color_text_faded, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.RoundedBox(4, -70, 38, 140, 22, color_box)
        draw.SimpleText(DarkRP.formatMoney(totalValue), EPLIB.Fonts.Get(8), 0, 49, color_value, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    cam.End3D2D()
end
