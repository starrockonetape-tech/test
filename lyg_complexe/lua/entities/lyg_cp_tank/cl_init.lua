--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_tank/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local COLOR_BG       = Color(20, 20, 25, 230)
local COLOR_CYAN     = Color(0, 180, 220)
local COLOR_ORANGE   = Color(226, 161, 75)
local COLOR_GREEN    = Color(72, 223, 147)
local COLOR_RED      = Color(220, 60, 60)
local COLOR_WHITE    = Color(255, 255, 255)
local COLOR_GRAY     = Color(180, 180, 180)
local COLOR_BAR_BG   = Color(40, 40, 50)

function ENT:Initialize()
    self.lerpStored = 0
end

function ENT:Draw()
    self:DrawModel()

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local distSqr = lp:GetPos():DistToSqr(self:GetPos())
    if distSqr > 800 * 800 then return end

    local stored = LYGComplexe.PetroleumStock or 0
    local maxStorage = LYGComplexe.Config and LYGComplexe.Config.Petroleum and LYGComplexe.Config.Petroleum.Tank and LYGComplexe.Config.Petroleum.Tank.MaxStorage or 50

    self.lerpStored = Lerp(FrameTime() * 5, self.lerpStored or 0, stored)

    local pos = self:GetPos() + self:GetUp() * 50  + self:GetRight() * -90
    local ang = self:GetAngles()
    local drawAng = Angle(0, ang.y + 180, 90)

    cam.Start3D2D(pos, drawAng, 0.07)
        local w, h = 380, 220
        local x0, y0 = -w / 2, -h / 2

        draw.RoundedBox(8, x0, y0, w, h, COLOR_BG)

        draw.RoundedBoxEx(8, x0, y0, w, 6, EPLIB.Colors.Get("orange"), true, true, false, false)

        -- Title
        draw.SimpleText("CUVE DE STOCKAGE", EPLIB.Fonts.Get(10, "Gotham Bold", true), x0 + w / 2, y0 + 35, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local tankCX = x0 + w / 2
        local tankCY = y0 + 100
        local tankR = 50
        local fillRatio = math.Clamp(self.lerpStored / math.max(1, maxStorage), 0, 1)

        draw.RoundedBox(tankR, tankCX - tankR, tankCY - tankR, tankR * 2, tankR * 2, COLOR_BAR_BG)

  

        draw.SimpleText(stored, EPLIB.Fonts.Get(14, "Gotham Bold", true), tankCX, tankCY - 5, COLOR_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText("/ " .. maxStorage, EPLIB.Fonts.Get(6, "Gotham Bold", true), tankCX, tankCY + 20, COLOR_GRAY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local carrying = LYGComplexe.PetroleumCarrying or 0
        if carrying > 0 then
            local pulse = math.abs(math.sin(CurTime() * 3)) * 80 + 175
            draw.SimpleText("APPUYEZ [E] POUR DÉPOSER", EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + w / 2, y0 + h - 25, Color(72, 223, 147, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        else
            draw.SimpleText("Rapportez des barils ici", EPLIB.Fonts.Get(6, "Gotham Bold", true), x0 + w / 2, y0 + h - 25, COLOR_GRAY, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    cam.End3D2D()
end
