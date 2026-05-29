--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_custom/cl_custom_light.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:59: in main chunk
]]

local fadeColor = Color(0, 0, 0) 
local fadeSpeed = 3

local function UpdateFadeColor()
    fadeColor.r = math.abs(math.sin(CurTime() * fadeSpeed) * 255)
    fadeColor.g = math.abs(math.sin(CurTime() * fadeSpeed + 2) * 255)
    fadeColor.b = math.abs(math.sin(CurTime() * fadeSpeed + 4) * 255)
end

function LYGComplexe:CustomColor(id)
    id = (id == 0) and 1 or id
    if id == 10 then
        UpdateFadeColor()
        return fadeColor
    end
    return LYGComplexe.Config.Custom.colors[id][2]
end

hook.Add("PostDrawTranslucentRenderables", "RenderLaserBeams", function()
	if not LYGComplexe.pData then return end
    if not LYGComplexe.inComplexe then return end
    if LYGComplexe:HasUpgradeCl(4) then
        cam.Start3D()
        for _, config in ipairs(LYGComplexe.Config.Custom.laserConfigs) do
            render.SetMaterial(Material("effects/blueblacklargebeam"))
            render.DrawBeam(config.startPos, config.endPos, config.beamWidth, 0, 1, LYGComplexe:CustomColor(LYGComplexe.pData.color))
        end
        cam.End3D()
    end
end)

concommand.Add("getpostrace", function(ply)
    if not IsValid(ply) then return end

    local trace = ply:GetEyeTrace()
    local hitPos = trace.HitPos

    print(hitPos)
end)
