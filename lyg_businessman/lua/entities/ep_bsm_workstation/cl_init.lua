--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/entities/ep_bsm_workstation/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local color_circle = Color(0, 255, 128, 154)
local color_background = Color(39, 39, 39)
local color_header = Color(255, 123, 0)
local color_box = Color(54, 54, 54)
local color_icon = Color(255, 255, 255)
local color_text = Color(255, 255, 255)
local color_text_faded = Color(255, 255, 255, 156)
local color_legal = Color(48, 223, 121)
local color_illegal = Color(231, 51, 19)
local color_legal_dark = Color(54, 54, 54, 157)
local color_progress_bg = Color(54, 54, 54)
local color_progress_fill = Color(255, 145, 0)
local color_production_fill = Color(70, 123, 192)
local color_level_fill = Color(72, 223, 147)
local color_grey_72 = Color(95,92,92)

function ENT:Draw()
    self:DrawModel()
    local distance = LocalPlayer():GetPos():DistToSqr(self:GetPos())
    if distance > 190000 then return end
    
    local typeb = self:GetEPLibNWVar("Type", "legal")
    local progress = self:GetEPLibNWVar("Progress", 0)
    local job = self:GetEPLibNWVar("Job", 1)
    local level = self:GetEPLibNWVar("Level", 0)
    local product = self:GetEPLibNWVar("Production", 0)

    local ang = self:GetAngles()
    local pos = self:GetPos() + ang:Up() * 0.1 + ang:Forward() * 30

    ang:RotateAroundAxis(ang:Forward(), 0)
    ang:RotateAroundAxis(ang:Right(), 0)

    cam.Start3D2D(pos, ang, 0.1)

        draw.RoundedBox(450, -325, -175, 450, 450, color_circle)

    cam.End3D2D()

    local textPos = self:GetPos() + ang:Up() * 25 + ang:Forward() * -17.5 + ang:Right() * -4.9
    local textAng = self:GetAngles()

    textAng:RotateAroundAxis(textAng:Right(), 90)
    textAng:RotateAroundAxis(textAng:Up(), -90)

    cam.Start3D2D(textPos, textAng, 0.045)
        draw.RoundedBox(6, -450, -30, 900, 440, color_background)
        draw.RoundedBoxEx(6, -450, -30, 900, 15, color_header, true, true, false, false)

        draw.RoundedBox(8, -400, 20, 160, 160, color_box)
        surface.SetMaterial(EPLIB.Materials.Get("backpack"))
        surface.SetDrawColor(color_icon)
        surface.DrawTexturedRect(-385, 34, 128, 128)

        draw.RoundedBox(8, -200, 20, 600, 160, color_box)

        draw.SimpleText(EPBusiness.Config.JobWorker[typeb][job].name, EPLIB.Fonts.Get(22), -190, 50, color_text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(EPBusiness.Config.JobWorker[typeb][job].desc, EPLIB.Fonts.Get(10), -190, 90, color_text_faded, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.RoundedBox(4, -135, 118, 320, 45, color_grey_72)
        draw.SimpleText(EPBusiness.Config.JobWorker[typeb][job].need, EPLIB.Fonts.Get(14), 25, 140, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        if typeb == "legal" then
            draw.RoundedBox(8, 243, 135, 150, 38, color_legal)
            draw.RoundedBox(8, 245, 138, 146, 32, color_legal_dark)
            draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.legal"), EPLIB.Fonts.Get(10), 318, 142, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        else
            draw.RoundedBox(8, 243, 135, 150, 38, color_illegal)
            draw.RoundedBox(8, 245, 138, 146, 32, color_legal_dark)
            draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.illegal"), EPLIB.Fonts.Get(8), 318, 142, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end

        draw.RoundedBox(4, -400, 200, 800, 50, color_progress_bg)
        draw.RoundedBox(4, -400, 200, 8 * progress, 50, color_progress_fill)
        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.progress"), EPLIB.Fonts.Get(10), 0, 225, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.RoundedBox(4, -400, 260, 800, 50, color_progress_bg)
        draw.RoundedBox(4, -400, 260, 80 * product, 50, color_production_fill)
        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.production"), EPLIB.Fonts.Get(10), 0, 285, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        
        draw.RoundedBox(4, -400, 320, 800, 50, color_progress_bg)
        draw.RoundedBox(4, -400, 320, 8 * level, 50, color_level_fill)
        draw.SimpleText(EPLIB.Lang.Get("EPbusinessman.ui.level"), EPLIB.Fonts.Get(10), 0, 345, color_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)        
    cam.End3D2D()
end
