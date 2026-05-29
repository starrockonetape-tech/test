--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_logo/cl_init.lua
	trace: [C]
]]

include("shared.lua")

-- Palette must match cl_management.lua
local LOGO_PALETTE = {
    [0] = Color(0, 0, 0, 0),
    [1] = Color(255, 255, 255),
    [2] = Color(30, 30, 30),
    [3] = Color(220, 40, 40),
    [4] = Color(40, 140, 220),
    [5] = Color(72, 223, 147),
    [6] = Color(255, 200, 0),
    [7] = Color(140, 0, 255),
    [8] = Color(255, 130, 0),
    [9] = Color(255, 70, 180),
    [10] = Color(0, 200, 200),
    [11] = Color(100, 60, 30),
    [12] = Color(80, 80, 80),
    [13] = Color(160, 160, 160),
    [14] = Color(0, 80, 160),
    [15] = Color(0, 120, 50),
    [16] = Color(120, 0, 0),
}

local GRID_SIZE = 64

local function CharToPixel(ch)
    local b = string.byte(ch)
    if b >= 48 and b <= 57 then return b - 48 end
    if b >= 97 and b <= 103 then return b - 87 end
    return 0
end

-- Cached RT per owner
local logoRTs = {}

local function GetLogoRT(ownerSid, logoData)
    if not logoData or #logoData ~= GRID_SIZE * GRID_SIZE then return nil end

    local cache = logoRTs[ownerSid]
    if cache and cache.data == logoData and cache.rt then
        return cache.rt
    end

    local rtName = "LYGLogo_" .. ownerSid
    local rt = GetRenderTargetEx(rtName, 512, 512, RT_SIZE_NO_CHANGE, MATERIAL_RT_DEPTH_NONE, 2, CREATERENDERTARGETFLAGS_UNFILTERABLE_OK, IMAGE_FORMAT_RGBA8888)
    if not rt then return nil end

    local cellPx = 512 / GRID_SIZE

    render.PushRenderTarget(rt)
    render.Clear(0, 0, 0, 0)
    cam.Start2D()
        for y = 1, GRID_SIZE do
            for x = 1, GRID_SIZE do
                local i = (y - 1) * GRID_SIZE + x
                local ci = CharToPixel(logoData:sub(i, i))
                if ci > 0 and LOGO_PALETTE[ci] then
                    local c = LOGO_PALETTE[ci]
                    local px = (x - 1) * cellPx
                    local py = (y - 1) * cellPx
                    surface.SetDrawColor(c.r, c.g, c.b, 255)
                    surface.DrawRect(px, py, cellPx, cellPx)
                end
            end
        end
    cam.End2D()
    render.PopRenderTarget()

    local mat = CreateMaterial("LYGLogoMat_" .. ownerSid, "UnlitGeneric", {
        ["$basetexture"] = rtName,
        ["$translucent"] = 1,
        ["$vertexalpha"] = 1,
    })

    logoRTs[ownerSid] = {data = logoData, rt = rt, mat = mat}
    return rt
end

function ENT:Draw()
    self:DrawModel()

    if not LYGComplexe.inComplexe then return end
    if not LYGComplexe.pData then return end

    local lp = LocalPlayer()
    if not IsValid(lp) then return end
    if self:GetPos():DistToSqr(lp:GetPos()) > 1800 * 2800 then return end

    -- Get owner's logo data
    local ownerSid = lp:GetNWString("LYGComplexe:Owner", "")
    if ownerSid == "" then return end

    local logoData = nil

    -- Check live cache first
    if LYGComplexe.LogoCache[ownerSid] and LYGComplexe.LogoCache[ownerSid].data then
        logoData = LYGComplexe.LogoCache[ownerSid].data
    elseif LYGComplexe.pData.data and LYGComplexe.pData.data.logo then
        logoData = LYGComplexe.pData.data.logo
    end

    if not logoData or #logoData ~= GRID_SIZE * GRID_SIZE then return end

    -- Check if all transparent
    if string.find(logoData, "^0+$") then return end

    local rt = GetLogoRT(ownerSid, logoData)
    if not rt then return end

    local cache = logoRTs[ownerSid]
    if not cache or not cache.mat then return end

    local pos = self:GetPos() + self:GetUp() * 1.5
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Up(), 90)

    local scale = 0.12

    cam.Start3D2D(pos, ang, scale)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.SetMaterial(cache.mat)
        surface.DrawTexturedRect(-256, -256, 512, 512)
    cam.End3D2D()
end
