--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/fps.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:29: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

local frames = 0
local startTime = SysTime()
local MIN_INTERVAL = 30
local lastSent = 0

hook.Add("Think", "InfraFPSCounter", function()
	frames = frames + 1
end)

net.Receive("InfraFPSReq", function()
	local now = SysTime()
	if now - lastSent < MIN_INTERVAL then return end
	lastSent = now

	local elapsed = now - startTime
	local fps = 0
	if elapsed > 0 then
		fps = math.Clamp(math.floor(frames / elapsed), 0, 1023)
	end

	frames = 0
	startTime = now

	net.Start("InfraFPSResp")
	net.WriteUInt(fps, 10)
	net.SendToServer()
end)
