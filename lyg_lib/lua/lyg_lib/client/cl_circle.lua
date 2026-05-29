--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/cl_circle.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:33: in main chunk
]]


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

LYGLIB.DrawCircle = DrawEntityCircle