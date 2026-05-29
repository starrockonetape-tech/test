--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/core/cl_interface.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:10: in main chunk
]]

net.Receive("mLogs_interface", function()
	local command = net.ReadString()
	local cmd = mLogs.interfaces[command]
	if not cmd then return end
	cmd.callback()
end)

function mLogs.InteractInterface(command, writeFn)
	net.Start("mLogs_interface")
	net.WriteString(command)
	writeFn()
	net.SendToServer()
end