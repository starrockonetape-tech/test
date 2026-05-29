--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/avdrones/core/view/cl_init.lua
	trace: addons/drones/lua/avdrones/loader.lua:52: in function 'LoadModule'
	addons/drones/lua/avdrones/loader.lua:72: in function 'LoadModules'
	addons/drones/lua/avdrones/loader.lua:91: in main chunk
	[C]: in function 'include'
	addons/drones/lua/autorun/avdrones_startload.lua:8: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-17 02:23

hook.Add("CalcView", "AVDrones.CalcView", function(ply, pos, angles, fov)
	if AVDrones.IsDroneActive() then
		local bone = AVDrones.GetDrone():LookupBone("body");
		if not bone then return end
		local pos, ang = AVDrones.GetDrone():GetBonePosition(bone);
		local view = {}
		view.origin = pos;
		view.angles = LocalPlayer():EyeAngles();
		return view
	end
end)

hook.Add("ShouldDrawLocalPlayer", "AVDrones.ShouldDrawLocalPlayer", function(ply)
	if AVDrones.IsDroneActive() then
		return true
	end
end)