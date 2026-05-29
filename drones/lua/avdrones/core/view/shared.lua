--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/avdrones/core/view/shared.lua
	trace: addons/drones/lua/avdrones/loader.lua:55: in function 'LoadModule'
	addons/drones/lua/avdrones/loader.lua:72: in function 'LoadModules'
	addons/drones/lua/avdrones/loader.lua:91: in main chunk
	[C]: in function 'include'
	addons/drones/lua/autorun/avdrones_startload.lua:8: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-15 09:57

hook.Add("Move", "AVDrones.FinishMove", function(ply, mv)
	if SERVER then
		if ply.isUsingDrone then
			mv:SetVelocity(Vector(0, 0, 0))
			return true
		end
	end
	if CLIENT then
		if AVDrones.IsDroneActive() then
			mv:SetVelocity(Vector(0, 0, 0))
			return true
		end
	end
end)
