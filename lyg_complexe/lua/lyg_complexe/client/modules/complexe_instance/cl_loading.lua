--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_instance/cl_loading.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:61: in main chunk
]]

function LYGComplexe:getCameraPoints()
    local origin = LYGComplexe.Config.InitComplexe.pos
    return {
        origin + Vector(-1237.473755, -845.612305, 109.380859),
        origin + Vector(-1215.445801, 620.187012, -44.828613),
    }
end

local cameraPoints = LYGComplexe:getCameraPoints()
local currentPoint = 1
local nextPoint = 2
local transitionTime = 5

function LYGComplexe:EnterInstanceCam()
    timer.Simple(0.2, function()
        timer.Simple(5, function()
            LYGComplexe:ExitInstanceCam()
        end)
        startTime = CurTime()
        hook.Add("CalcView", "LYGComplexe:SmoothCameraView", function(ply, pos, angles, fov)
            if not ply:Alive() then return end
            
            local progress = (CurTime() - startTime) / transitionTime
            if progress > 1 then
                currentPoint = nextPoint
                nextPoint = nextPoint + 1
                if nextPoint > #cameraPoints then
                    nextPoint = 1
                end
                startTime = CurTime()
                progress = 0
            end

            local currentPos = cameraPoints[currentPoint]
            local targetPos = cameraPoints[nextPoint]
            local camPos = LerpVector(progress, currentPos, targetPos)
            local camAngles = (targetPos - currentPos):Angle()

            local view = {
                origin = camPos,
                angles = camAngles,
                fov = fov,
                drawviewer = true
            }
            return view
        end)
    end)
 
end


function LYGComplexe:ExitInstanceCam()
    hook.Remove("CalcView", "LYGComplexe:SmoothCameraView")
end

