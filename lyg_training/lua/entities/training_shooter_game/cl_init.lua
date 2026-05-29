--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_training/lua/entities/training_shooter_game/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local cylinderColor = Color(255, 153, 0, 73)
local cylinderRadius = 25
local cylinderHeight = 20
local cylinderSegments = 40

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT


function ENT:DrawTranslucent()
    if not IsValid(LocalPlayer()) then return end
    if LocalPlayer():GetPos():DistToSqr(self:GetPos()) > 1200000 then return end
    self:DrawModel()
    

    local pos = self:GetPos()
    local ang = self:GetAngles()
    local offset = Vector(50, 0, 0)
    pos = pos + ang:Forward() * 40 + ang:Up() * 0 + ang:Right() * 40 

    self:DrawCylinder(pos, ang, cylinderRadius, cylinderHeight, cylinderSegments, cylinderColor)
end

function ENT:DrawCylinder(pos, ang, radius, height, segments, color)
    local angleIncrement = (2 * math.pi) / segments

    cam.Start3D()
        render.SetColorMaterial()

        for i = 0, segments - 1 do
            local theta = i * angleIncrement
            local nextTheta = (i + 1) * angleIncrement
            local x1, y1 = math.cos(theta) * radius, math.sin(theta) * radius
            local x2, y2 = math.cos(nextTheta) * radius, math.sin(nextTheta) * radius

            local vertex1 = pos + Vector(x1, y1, 0)
            local vertex2 = pos + Vector(x2, y2, 0)
            local vertex3 = pos + Vector(x2, y2, height)
            local vertex4 = pos + Vector(x1, y1, height)

            render.DrawQuad(vertex1, vertex2, vertex3, vertex4, color)
            render.DrawQuad(vertex1, vertex4, vertex3, vertex2, color)
        end
    cam.End3D()
end
