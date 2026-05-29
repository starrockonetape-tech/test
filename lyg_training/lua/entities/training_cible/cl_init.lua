--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_training/lua/entities/training_cible/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
    if not IsValid(LocalPlayer()) then return end
    if LocalPlayer():GetPos():DistToSqr(self:GetPos()) > 1200000 then return end
    self:DrawModel()

    local pos = self:GetPos() + self:GetUp() * 5  + self:GetRight() * 5 + self:GetForward() * 0
    local ang = self:GetAngles() 

    ang:RotateAroundAxis(ang:Forward(), 0)
    ang:RotateAroundAxis(ang:Right(), 0)
    ang:RotateAroundAxis(ang:Up(), 0)

    local entname = "Vie de la Cible"
    local money = 0
    local font = LYGUI.getFont(10)


    local boxWidth = 200
    local life = self:GetValue()
    cam.Start3D2D(pos, ang, 0.4)

        -- status braquage
        draw.RoundedBox(4, -60, 40, 120, 20, Color(0, 0, 0, 113))
        draw.RoundedBox(8, -50, 47.5, 100, 5, Color(134, 134, 134, 182))
        draw.RoundedBox(8, -50, 47.5, 100 / 10 * life, 5, Color(0, 255, 106))
	cam.End3D2D()
end
