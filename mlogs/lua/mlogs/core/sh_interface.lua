--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/core/sh_interface.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:8: in main chunk
]]

mLogs.interfaces = mLogs.interfaces or {}

function mLogs.AddInterface(command, callback, cooldown)
	mLogs.interfaces[command] = {
		command = command,
		callback = callback,
		cooldown = cooldown
	}
end