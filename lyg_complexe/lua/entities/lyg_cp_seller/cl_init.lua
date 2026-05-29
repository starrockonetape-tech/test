--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_seller/cl_init.lua
	trace: [C]
]]

include("shared.lua")

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT


-- Define localized colors at the top for easier modification
local COLOR_BG = Color(30, 30, 40, 230)
local COLOR_ORANGE = EPLIB.Colors.Get("orange")
local COLOR_BOX = Color(58, 58, 58)
local COLOR_PATTERN = Color(100, 100, 100, 45)
local COLOR_WHITE = Color(255, 255, 255)
local COLOR_TEXT = Color(255, 255, 255)
local COLOR_DESC = Color(200, 200, 200)

function ENT:Draw()
    self:DrawModel()

    local ply = LocalPlayer()
    local dist = ply:GetPos():DistToSqr(self:GetPos())
    if dist > 50000 then return end -- 500 units

    local ang = LocalPlayer():EyeAngles()
    local pos = self:GetPos() + Vector(-5, 0, 80)

    ang:RotateAroundAxis(ang:Right(), 90)
    ang:RotateAroundAxis(ang:Up(), -90)

    cam.Start3D2D(pos, Angle(0, ang.y, 90), 0.1)
        surface.SetDrawColor(COLOR_BG)
        draw.RoundedBox(4, -125, -38, 350, 80, COLOR_ORANGE)
        draw.RoundedBox(0, -120, -38, 340, 80, COLOR_BOX)
        EPLIB.UI.drawRoundedMaterial(-120, -38, 340, 80, 4, EPLIB.Materials.Get("line_big_patern"), COLOR_PATTERN, 348, 348)

        surface.SetDrawColor(COLOR_WHITE)
        LYGLIB.DrawMaterial("bunker.png", -110, -24, 48, 48)
        draw.SimpleText("Vendeur de Complexe", EPLIB.Fonts.Get(10), -50, -18, COLOR_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        -- Description
        draw.SimpleText("Achetez votre complexes ici.", EPLIB.Fonts.Get(6), -50, 10, COLOR_DESC, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    cam.End3D2D()
end
