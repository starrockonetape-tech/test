--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/avdrones/core/net/cl_init.lua
	trace: addons/drones/lua/avdrones/loader.lua:52: in function 'LoadModule'
	addons/drones/lua/avdrones/loader.lua:72: in function 'LoadModules'
	addons/drones/lua/avdrones/loader.lua:91: in main chunk
	[C]: in function 'include'
	addons/drones/lua/autorun/avdrones_startload.lua:8: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-21 03:10

net.Receive("AVDrones.ActivateDrone", function()
	local value = net.ReadBool()
	AVDrones.SetDroneActive(value)
end)

net.Receive("AVDrones.LinkDrone", function()
	local drone = net.ReadEntity()
	AVDrones.LinkDrone(drone)
end)