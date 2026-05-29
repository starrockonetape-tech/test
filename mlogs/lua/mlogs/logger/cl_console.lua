--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/cl_console.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:29: in main chunk
]]

mLogs.console = mLogs.console or {}
mLogs.console.showLogs = mLogs.console.showLogs ~= nil and mLogs.console.showLogs or true

mLogs.AddInterface("console_print", function()
	local tag, dataStr = net.ReadString(), net.ReadString()
	if (not (dataStr and tag)) then return end
	if (tag == "log" and not mLogs.console.showLogs) then return end
	local data = mLogs.decompress(dataStr)
	if (not data) then return end

	for k, v in pairs(data) do
		mLogs.Print(v)
	end
end)