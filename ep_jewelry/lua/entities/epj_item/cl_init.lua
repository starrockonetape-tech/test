--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/entities/epj_item/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local color_background = Color(39, 39, 39)
local color_header = Color(140, 0, 255)
local color_box = Color(54, 54, 54)
local color_text = Color(255, 255, 255)
local color_value = Color(72, 223, 147)

local offset = Vector(0, 0, 20)
local ang3D2D = Angle(0, 0, 90)

function ENT:Draw()
    local itemType = self:GetEPLibNWVar("itemType", "")
    local itemConfig = EPJewelry.Config.Item[itemType]

    if itemConfig and itemConfig.color then
        render.SetColorModulation(itemConfig.color.r / 255, itemConfig.color.g / 255, itemConfig.color.b / 255)
        self:DrawModel()
        render.SetColorModulation(1, 1, 1)
    else
        self:DrawModel()
    end

    if not itemConfig then return end

    local distance = LocalPlayer():GetPos():DistToSqr(self:GetPos())
    if distance > 120000 then return end

    local pos = self:GetPos() + offset

    local ang = LocalPlayer():EyeAngles()
    ang:RotateAroundAxis(ang:Forward(), 90)
    ang:RotateAroundAxis(ang:Right(), 90)
    ang3D2D.y = ang.y

    local price = itemConfig.price or 0
    local name = itemConfig.name or "Bijou"

    cam.Start3D2D(pos, ang3D2D, 0.05)
        draw.RoundedBox(6, -80, -25, 160, 70, color_background)
        draw.RoundedBoxEx(6, -80, -25, 160, 15, color_header, true, true, false, false)

        draw.SimpleText(name, EPLIB.Fonts.Get(14), 0, 5, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.RoundedBox(4, -50, 20, 100, 20, color_box)
        draw.SimpleText(DarkRP.formatMoney(price), EPLIB.Fonts.Get(8), 0, 30, color_value, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    cam.End3D2D()
end
