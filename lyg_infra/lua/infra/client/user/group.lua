--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/user/group.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:27: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

net.Receive("FADMIN_SendGroups", function()
	net.Start("InfraGroup")
	net.SendToServer()
end)

net.Receive("InfraGroup", function()
	local len = net.ReadUInt(5)

	for i = 1, len do
		CAMI.RegisterUsergroup({
			["Name"] = net.ReadString(),
			["Inherits"] = net.ReadString()
		}, "infra")
	end
end)