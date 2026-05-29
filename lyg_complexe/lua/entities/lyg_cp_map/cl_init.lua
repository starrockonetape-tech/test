--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_map/cl_init.lua
	trace: [C]
]]

include("shared.lua")

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

local material = Material("materials/lyg_complexe/rp_rockford_v2b.png")

local mapMin = Vector(-15205, -15215, 0)
local mapMax = Vector(14600, 15215, 0)
local mapSize = mapMax - mapMin

local scaleFactor = 3.2

local playerPositions = {}

local function updatePlayerPositions()
    playerPositions = {}
    for _, ply in ipairs(player.GetAll()) do
        table.insert(playerPositions, ply:GetPos())
    end
end

timer.Create("UpdatePlayerPositionsTimer", 15, 0, updatePlayerPositions)

local function worldToMap(pos)
    local normalizedPos = (pos - mapMin) / mapSize
    local mapPosX = (normalizedPos.x * 800 * scaleFactor) - 400 * scaleFactor
    local mapPosY = 400 * scaleFactor - (normalizedPos.y * 800 * scaleFactor)
    return Vector(mapPosX, mapPosY, 0)
end

local function drawTexturedCircle(x, y, radius, material)
    local seg = 128 
    surface.SetMaterial(material)
    surface.SetDrawColor(255, 255, 255, 255)

    for i = 0, seg do
        local a = math.rad((i / seg) * -360)
        local a_next = math.rad(((i + 1) / seg) * -360)
        
        local x1, y1 = x + math.sin(a) * radius, y + math.cos(a) * radius
        local x2, y2 = x + math.sin(a_next) * radius, y + math.cos(a_next) * radius

        local u1, v1 = (math.sin(a) + 1) / 2, (math.cos(a) + 1) / 2
        local u2, v2 = (math.sin(a_next) + 1) / 2, (math.cos(a_next) + 1) / 2

        surface.DrawPoly({
            {x = x, y = y, u = 0.5, v = 0.5},
            {x = x1, y = y1, u = u1, v = v1},
            {x = x2, y = y2, u = u2, v = v2},
        })
    end
end

function ENT:Draw()
    if not LYGComplexe.pData then return end
    if self:GetPos():DistToSqr(LocalPlayer():GetPos()) > 600 * 600 then return end
    if not LYGComplexe:HasUpgradeCl(16) then return end
    self:DrawModel()

    local pos = self:GetPos()
    local ang = self:GetAngles()

    pos = pos + ang:Up() * 2.5

    cam.Start3D2D(pos, ang, 0.1)
        draw.NoTexture()
        drawTexturedCircle(0, 0, 400 * scaleFactor, material)

        surface.SetDrawColor(255, 0, 34)
        for _, playerPos in ipairs(playerPositions) do
            local mapPos = worldToMap(playerPos)
            if mapPos:Distance(Vector(0, 0, 0)) <= 400 * scaleFactor then
                surface.DrawRect(mapPos.x - 2 * scaleFactor, mapPos.y - 2 * scaleFactor, 4 * scaleFactor, 4 * scaleFactor)
            end
        end
    cam.End3D2D()
end
