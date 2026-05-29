--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/permissions/cl_permissions.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:13: in main chunk
]]

mLogs.permissions.listeners = mLogs.permissions.listeners or {}

function mLogs.addPermissionsRequestListener(panel)
	mLogs.permissions.listeners[panel] = true
end

function mLogs.removePermissionsRequestListener(panel)
	mLogs.permissions.listeners[panel] = nil
end

mLogs.AddInterface("permissions_get", function()
	local _type, tag, perms = net.ReadString(), net.ReadString(), net.ReadTable()
	if (not (_type and tag and perms)) then return end

	for _, pnl in pairs(table.GetKeys(mLogs.permissions.listeners)) do
		if (ValidPanel(pnl) and pnl.OnReceivePerms) then
			pnl:OnReceivePerms(_type, tag, perms)
		end
	end
end)

mLogs.AddInterface("permissions_targets", function()
	local targets = net.ReadTable()
	mLogs.permissions.targets = targets
	if (not (targets)) then return end

	for _, pnl in pairs(table.GetKeys(mLogs.permissions.listeners)) do
		if (ValidPanel(pnl) and pnl.OnReceiveTargets) then
			pnl:OnReceiveTargets(targets)
		end
	end
end)