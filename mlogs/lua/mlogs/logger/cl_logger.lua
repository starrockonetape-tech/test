--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/cl_logger.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:27: in main chunk
]]

mLogs.logger.logListeners = mLogs.logger.logListeners or {}

function mLogs.addLogRequestListener(panel)
	mLogs.logger.logListeners[panel] = true
end

function mLogs.removeLogRequestListener(panel)
	mLogs.logger.logListeners[panel] = nil
end

function mLogs.getHookFromTag(category, tag)
	if not mLogs.categories[category] then return false end

	for _, Hook in pairs(mLogs.categories[category].hooks) do
		if (Hook.tag == tag) then
			return {
				name = Hook.name,
				tag = Hook.tag,
				category = category
			}
		end
	end
end

mLogs.AddInterface("logs_request", function()
	local pageInfo, slogData = net.ReadTable(), net.ReadString()
	if not pageInfo or not slogData then return end
	local logData = mLogs.decompress(slogData or "")

	if (pageInfo and logData) then
		for _, pnl in pairs(table.GetKeys(mLogs.logger.logListeners)) do
			if (ValidPanel(pnl) and pnl.OnReceiveLogs) then
				pnl:OnReceiveLogs(pageInfo, logData)
			end
		end
	end
end)

hook.Run("mLogs_systemInit")