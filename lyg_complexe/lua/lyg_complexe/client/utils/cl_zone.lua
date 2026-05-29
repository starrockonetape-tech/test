--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/utils/cl_zone.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:76: in main chunk
]]

local Zones = {}
local nextID = 1
local enteredZones = {}

function LYGComplexe.CreateZone(pos, radius, func)
    local id = nextID
    nextID = nextID + 1

    Zones[id] = {
        id = id,
        pos = pos,
        radius = radius,
        func = func
    }

    return id
end

function LYGComplexe.RemoveZone(id)
    Zones[id] = nil
end



hook.Add("PostDrawTranslucentRenderables", "LYGComplexe:DrawAndCheckZones", function()
    if table.IsEmpty(Zones) then return end
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local plyPos = ply:GetPos()

    for id, zone in pairs(Zones) do
        local distSqr = plyPos:DistToSqr(zone.pos)
        if distSqr > 2000 * 2000 then continue end

        render.SetColorMaterial()
        render.DrawSphere(zone.pos, zone.radius, 30, 30, Color(226, 161, 75, 119))

        local distSqr = plyPos:DistToSqr(zone.pos)
        local radiusSqr = zone.radius * zone.radius
        local isInZone = distSqr <= radiusSqr

        if isInZone and not enteredZones[id] then
            enteredZones[id] = true
            if zone.func then
                zone.func(ply)
            end
        elseif not isInZone and enteredZones[id] then
            enteredZones[id] = nil
        end
    end
end)
