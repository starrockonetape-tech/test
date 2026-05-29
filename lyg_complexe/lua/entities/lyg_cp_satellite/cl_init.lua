--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_satellite/cl_init.lua
	trace: [C]
]]

include("shared.lua")

EPLIB.Materials.Set("LYGComplexe:SatelliteIcon", "materials/lyg_complexe/icons/link.png")

local lastClickTime = 0
local clickCooldown = 1

function ENT:Draw()
    self:DrawModel()

    local pos = self:GetPos() + self:GetForward() * -4 + self:GetUp() * 35 + self:GetRight() * -3
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Up(), 270)
    ang:RotateAroundAxis(ang:Forward(), 31.5)
    ang:RotateAroundAxis(ang:Right(), 0)

    local shootPos = LocalPlayer():GetShootPos()
    local aimVector = LocalPlayer():GetAimVector()
    local planeNormal = ang:Up()
    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, planeNormal)
    local isCursorActive = false

    if intersectPos then
        local localHitPos = WorldToLocal(intersectPos, Angle(0, 0, 0), pos, ang)
        local cursorX, cursorY = localHitPos.x / 0.05, -localHitPos.y / 0.05
        if cursorX >= -130 and cursorX <= 250 and cursorY >= 10 and cursorY <= 70 then
            isCursorActive = true
        end
    end

    cam.Start3D2D(pos, ang, 0.05)
        -- Check if player has satellite upgrade (bit 16)
        if not LYGComplexe:HasUpgradeCl(16) then
            draw.RoundedBox(32, -220, -260, 560, 350, Color(37, 37, 37))
            draw.RoundedBoxEx(15, -210, -260, 540, 8, Color(80, 80, 90), true, true, false, false)

            -- Lock icon
            draw.RoundedBox(16, 20, -200, 80, 64, Color(80, 80, 90))
            draw.RoundedBox(12, 35, -240, 50, 50, Color(100, 100, 110))
            draw.RoundedBox(8, 45, -230, 30, 35, Color(37, 37, 37))
            draw.RoundedBox(6, 52, -175, 16, 16, Color(50, 50, 55))

            draw.SimpleText("Verrouillé", EPLIB.Fonts.Get(14), 60, -40, Color(220, 60, 60), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            local pulse = math.abs(math.sin(CurTime() * 2)) * 60 + 140
            draw.SimpleText("Module Satellite requis", EPLIB.Fonts.Get(8), 60, 20, Color(180, 180, 180, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("Achetez-le dans les améliorations", EPLIB.Fonts.Get(6), 60, 55, Color(150, 150, 150, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        else
            draw.RoundedBox(32, -220, -260, 560, 350, Color(37, 37, 37))
            draw.RoundedBoxEx(15, -210, -260, 540, 8, Color(51, 113, 228), true, true, false, false)

            -- Icon
            draw.RoundedBox(10, -5, -220, 130, 130, Color(77, 77, 77, 145))
            surface.SetDrawColor(255, 255, 255, 255)
            surface.SetMaterial(EPLIB.Materials.Get("LYGComplexe:SatelliteIcon"))
            surface.DrawTexturedRect(-5, -220, 130, 130)

            -- Title
            draw.SimpleText("Satellite", EPLIB.Fonts.Get(14), 60, -40, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            -- Button
            draw.RoundedBox(12, -130, 10, 380, 60, isCursorActive and Color(51, 113, 228, 136) or Color(51, 113, 228))
            draw.SimpleText("Rechercher", EPLIB.Fonts.Get(12), 60, 40, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    cam.End3D2D()

    if not LYGComplexe:HasUpgradeCl(16) then return end

    local useKey = input.LookupBinding("+use")
    if useKey then
        local keyCode = input.GetKeyCode(useKey)
        if input.IsKeyDown(keyCode) and isCursorActive and (CurTime() - lastClickTime) > clickCooldown then
            lastClickTime = CurTime()
            LYGComplexe:OpenSatelliteMenu()
        end
    end
end
