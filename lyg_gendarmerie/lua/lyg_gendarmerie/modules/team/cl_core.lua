--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/modules/team/cl_core.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:6: in function 'ClientFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:51: in main chunk
]]

local TEAM_COLORS = {
    [1] = Color(33,150,243),
    [2] = Color(76,175,80),
    [3] = Color(255,193,7),
    [4] = Color(244,67,54),
    [5] = Color(156,39,176),
    [6] = Color(121,85,72),
    [7] = Color(34,170,46),
    [8] = Color(255,0,255),
}


local function IsGendarme(ply)
    return IsValid(ply) and ply:IsPlayer() and DarkRP and ply.isCP and ply:isCP()
end

local _unit = {}
local function GetUnitCircle(segs)
    if _unit[segs] then return _unit[segs] end
    local t = {}
    for i = 0, segs do
        local a = (i/segs) * math.pi * 2
        t[i] = {math.cos(a), math.sin(a)}
    end
    _unit[segs] = t
    return t
end

local innerV = Vector()
local outerV = Vector()

local function DrawEntityCircle(ent, col, radius, segments, thickness)
    if not IsValid(ent) then return end
    segments  = math.max(8, segments or 32)
    radius    = radius or 36
    thickness = thickness or 3

    local pos = ent:GetPos()
    pos.z = pos.z + 1.5

    local innerR = radius - thickness * 0.5
    local outerR = radius + thickness * 0.5
    local unit   = GetUnitCircle(segments)

    local ilx, ily, olx, oly
    for i = 0, segments do
        local u = unit[i]
        local c, s = u[1], u[2]

        innerV.x = pos.x + c * innerR
        innerV.y = pos.y + s * innerR
        innerV.z = pos.z

        outerV.x = pos.x + c * outerR
        outerV.y = pos.y + s * outerR
        outerV.z = pos.z

        if ilx then
            render.DrawQuad(
                Vector(olx, oly, pos.z),
                Vector(ilx, ily, pos.z),
                innerV,
                outerV,
                col
            )
        end

        ilx, ily = innerV.x, innerV.y
        olx, oly = outerV.x, outerV.y
    end
end

LYGGMEP.gendarmeCacheData = {}
local nextCacheUpdate = 0

function LYGGMEP.UpdateGendarmeCache()
    LYGGMEP.gendarmeCacheData = {}
    for _, ply in ipairs(player.GetAll()) do
        if IsGendarme(ply) then
            table.insert(LYGGMEP.gendarmeCacheData, ply)
        end
    end
    nextCacheUpdate = CurTime() + 10
end
LYGGMEP.hudVisible = true
local nextCheck = 0
hook.Add("PlayerButtonDown", "LYGGMEP_ToggleGendarmeMenu", function(ply, button)
    if not IsGendarme(ply) then return end
    if input.GetKeyName(button) ~= EP.config["GMHUD"] then return end
    if CurTime() < nextCheck then return end
    nextCheck = CurTime() + 1.5
    LYGGMEP.hudVisible = not LYGGMEP.hudVisible
    print("LYGGMEP Hud Visible:", LYGGMEP.hudVisible)
end)

hook.Add("PostDrawOpaqueRenderables", "LYGGMEP_DrawTeamRings", function()
    local lp = LocalPlayer()
    if not (IsValid(lp) and lp:IsPlayer() and lp:isCP()) then return end
    if not LYGGMEP.hudVisible then return end
    if CurTime() >= nextCacheUpdate then
        LYGGMEP.UpdateGendarmeCache()
    end

    local maxDistSqr = 2000 * 2000
    local r = 20
    local segs = 32
    local thick = 3
    local lpPos = lp:GetPos()

    render.SetColorMaterial()

    for _, ply in ipairs(LYGGMEP.gendarmeCacheData) do
        if IsValid(ply) and ply:Alive() then
            if lpPos:DistToSqr(ply:GetPos()) <= maxDistSqr then
                local teamId = (ply.GetEPLibNWVar and ply:GetEPLibNWVar("LYGGMEP:Team", 0))
                    or ply:GetNWInt("LYGGMEP:Team", 0)
                DrawEntityCircle(ply, TEAM_COLORS[teamId] or TEAM_COLORS[0], r, segs, thick)
            end
        end
    end
end)

LYGGMEP.UpdateGendarmeCache()
