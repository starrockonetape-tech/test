--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/entities/ep_bsm_worker/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local colorBackground = Color(39, 39, 39)
local colorHeader = Color(255, 123, 0)
local colorIntelligenceBar = Color(63, 207, 111)
local colorIntelligenceBackground = Color(56, 97, 70)
local colorManufacturingBar = Color(197, 74, 74)
local colorManufacturingBackground = Color(114, 64, 64)
local colorIdeologicalBar = Color(199, 159, 74)
local colorIdeologicalBackground = Color(104, 88, 55)
local colorCreativityBar = Color(199, 78, 179)
local colorCreativityBackground = Color(99, 60, 92)
local colorLegal = Color(57, 214, 109)
local colorIllegal = Color(231, 51, 19)
local colorOverlay = Color(54, 54, 54, 157)
local colorText = color_white

local offset = Vector(0, 0, 80)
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

    local intelligence = self:GetEPLibNWVar("Intelligence", 0)
    local Manufacturing = self:GetEPLibNWVar("Manufacturing", 0)
    local ideological = self:GetEPLibNWVar("Ideological", 0)
    local creativity = self:GetEPLibNWVar("Creativity", 0)
    local typeb = self:GetEPLibNWVar("Type", "legal")

    cam.Start3D2D(pos, ang3D2D, 0.05)
        draw.RoundedBox(6, -160, -40, 320, 470, colorBackground)
        draw.RoundedBoxEx(6, -160, -40, 320, 10, colorHeader, true, true, false, false)

        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.intelligence") .. ": " .. intelligence, EPLIB.Fonts.Get(10), 0, 0, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        draw.RoundedBox(4, -100, 40, 200, 20, colorIntelligenceBackground)
        draw.RoundedBox(4, -100, 40, 200 * (intelligence / 10), 20, colorIntelligenceBar)

        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.manufacturing") .. ": " .. Manufacturing, EPLIB.Fonts.Get(10), 0, 80, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        draw.RoundedBox(4, -100, 120, 200, 20, colorManufacturingBackground)
        draw.RoundedBox(4, -100, 120, 200 * (Manufacturing / 10), 20, colorManufacturingBar)

        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.ideological") .. ": " .. ideological, EPLIB.Fonts.Get(10), 0, 160, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        draw.RoundedBox(4, -100, 200, 200, 20, colorIdeologicalBackground)
        draw.RoundedBox(4, -100, 200, 200 * (ideological / 10), 20, colorIdeologicalBar)

        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.creativity") .. ": " .. creativity, EPLIB.Fonts.Get(10), 0, 240, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        draw.RoundedBox(4, -100, 280, 200, 20, colorCreativityBackground)
        draw.RoundedBox(4, -100, 280, 200 * (creativity / 10), 20, colorCreativityBar)
        
        if typeb == "legal" then
            draw.RoundedBox(8, -100, 330, 200, 60, colorLegal)
            draw.RoundedBox(8, -98, 332, 196, 56, colorOverlay)
            draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.legal"), EPLIB.Fonts.Get(10), 0, 345, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        else
            draw.RoundedBox(8, -100, 330, 200, 60, colorIllegal)
            draw.RoundedBox(8, -98, 332, 196, 56, colorOverlay)
            draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.illegal"), EPLIB.Fonts.Get(10), 0, 345, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
    cam.End3D2D()
end
