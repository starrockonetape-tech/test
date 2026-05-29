--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/entities/lyg_patrol_map/cl_init.lua
	trace: [C]
]]

include("shared.lua")

local mapMat = Material("materials/lyg_complexe/rp_rockford_v2b.png")
local mapMin = Vector(-15205, -15215, 0)
local mapMax = Vector(14600, 15215, 0)
local mapSize = mapMax - mapMin

local TEAM_COLORS = {
    [0] = Color(200, 200, 200),
    [1] = Color(33, 150, 243),
    [2] = Color(76, 175, 80),
    [3] = Color(255, 193, 7),
    [4] = Color(244, 67, 54),
    [5] = Color(156, 39, 176),
    [6] = Color(121, 85, 72),
    [7] = Color(34, 170, 46),
    [8] = Color(255, 0, 255),
}

local CALL_COLORS = {
    [1] = Color(0, 150, 136, 255),
    [2] = Color(33, 150, 243, 255),
    [3] = Color(255, 193, 7, 255),
    [4] = Color(244, 67, 54, 255),
    [5] = Color(156, 39, 176, 255),
    [6] = Color(121, 85, 72, 255),
    [7] = Color(255, 255, 255, 255),
    [8] = Color(255, 120, 60, 255),
}

-- Cached colors
local COLOR_BG = Color(49, 49, 49, 250)
local COLOR_WHITE = Color(255, 255, 255, 255)
local COLOR_WHITE_50 = Color(255, 255, 255, 50)
local COLOR_WHITE_150 = Color(255, 255, 255, 150)
local COLOR_CALL_BG = Color(30, 30, 32, 200)
local COLOR_CALL_DEFAULT = Color(244, 67, 54, 255)

local function IsGendarme(ply)
    return IsValid(ply) and ply:IsPlayer() and DarkRP and ply.isCP and ply:isCP()
end

local function GetTeam(ply)
    return (ply.GetEPLibNWVar and ply:GetEPLibNWVar("LYGGMEP:Team", 0)) or ply:GetNWInt("LYGGMEP:Team", 0)
end

local function WorldToScreen2D(pos, x, y, w, h)
    local nx = (pos.x - mapMin.x) / math.max(1e-6, mapSize.x)
    local ny = (pos.y - mapMin.y) / math.max(1e-6, mapSize.y)

    nx = math.Clamp(nx, 0, 1)
    ny = math.Clamp(ny, 0, 1)

    local sx = x + nx * w
    local sy = y + (1 - ny) * h
    return sx, sy
end

local cache = { players = {}, nextAt = 0 }
local function RefreshGendarmes()
    local t = {}
    for _, p in ipairs(player.GetAll()) do
        if IsGendarme(p) and p:Alive() then
            t[#t + 1] = p
        end
    end
    cache.players = t
    cache.nextAt = CurTime() + 0.5
end

function ENT:Initialize()
    self.ScreenWidth = 800
    self.ScreenHeight = 450
    self.ScreenOffset = Vector(10, 0, 55)
    self.ScreenAngle = Angle(270, 0, 90)
    self.ScreenScale = 0.02
end

function ENT:Draw()
    self.ScreenWidth = 598
    self.ScreenHeight = 325
    self.ScreenOffset = Vector(1, -0.2, 33)
    self.ScreenAngle = Angle(270, 0, 90)
    self.ScreenScale = 0.02
    self:DrawModel()

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local dist = lp:GetPos():DistToSqr(self:GetPos())
    if dist > 1500 * 1500 then return end

    local pos = self:GetPos() + self:GetForward() * self.ScreenOffset.x + self:GetRight() * self.ScreenOffset.y + self:GetUp() * self.ScreenOffset.z
    local ang = self:GetAngles()
    ang:RotateAroundAxis(self:GetUp(), self.ScreenAngle.y)
    ang:RotateAroundAxis(self:GetRight(), self.ScreenAngle.p)
    ang:RotateAroundAxis(self:GetForward(), self.ScreenAngle.r)

    cam.Start3D2D(pos, ang, self.ScreenScale)
        self:DrawScreen()
    cam.End3D2D()
end

function ENT:DrawScreen()
    local w, h = self.ScreenWidth, self.ScreenHeight
    local scale = 10

    w = w * scale
    h = h * scale

    draw.RoundedBox(64, -w / 2, -h / 2, w, h, COLOR_BG)

    local headerH = 40

    local padding = 0
    local availW = w - padding * 2
    local availH = h - headerH - padding * 2
    local mapSize = math.min(availW, availH)  -- Keep it square
    
    local mapX = -mapSize / 2
    local mapY = -h / 2 + headerH + padding + (availH - mapSize) / 2
    local mapW = mapSize
    local mapH = mapSize

    surface.SetMaterial(mapMat)
    surface.SetDrawColor(COLOR_WHITE)
    surface.DrawTexturedRect(mapX, mapY, mapW, mapH)

    surface.SetDrawColor(COLOR_WHITE_50)
    surface.DrawOutlinedRect(mapX, mapY, mapW, mapH, 2)

    if CurTime() >= cache.nextAt then
        RefreshGendarmes()
    end

    local dotSize = 16
    for i = 1, #cache.players do
        local p = cache.players[i]
        if IsValid(p) then
            local px, py = WorldToScreen2D(p:GetPos(), mapX, mapY, mapW, mapH)
            local t = math.Clamp(GetTeam(p) or 0, 0, 8)
            local col = TEAM_COLORS[t] or TEAM_COLORS[0]

            surface.SetDrawColor(col)
            surface.DrawRect(px - dotSize / 2, py - dotSize / 2, dotSize, dotSize)

            -- Draw outline
            surface.SetDrawColor(COLOR_WHITE_150)
            surface.DrawOutlinedRect(px - dotSize / 2, py - dotSize / 2, dotSize, dotSize, 1)
        end
    end

    local calls = LYGGMEP and LYGGMEP.activeCalls or {}
    local callSize = 64
    for i, call in ipairs(calls) do
        if call.pos and (call.srvNow + 180) > CurTime() then
            local cx, cy = WorldToScreen2D(call.pos, mapX, mapY, mapW, mapH)
            local col = CALL_COLORS[i] or COLOR_CALL_DEFAULT
            draw.RoundedBox(callSize / 2, cx - callSize / 2, cy - callSize / 2, callSize, callSize, col)
            draw.RoundedBox(callSize / 2 - 3, cx - callSize / 2 + 3, cy - callSize / 2 + 3, callSize - 6, callSize - 6, COLOR_CALL_BG)
            draw.SimpleText("!", EPLIB.Fonts.Get(18), cx, cy, col, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            draw.SimpleText(call.caller or "Inconnu", "DermaDefault", cx, cy + callSize / 2 + 5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
    end
end
