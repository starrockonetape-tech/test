--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/settings/cl_settings.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:48: in main chunk
]]

mLogs.settings.listeners = mLogs.logger.listeners or {}

function mLogs.addSettingRequestListener(panel)
	mLogs.settings.listeners[panel] = true
end

function mLogs.removeSettingRequestListener(panel)
	mLogs.settings.listeners[panel] = nil
end

mLogs.AddInterface("settings_request", function()
	local s_tag, settings = net.ReadString(), net.ReadTable()
	if (not (s_tag and settings)) then return end

	for _, pnl in pairs(table.GetKeys(mLogs.settings.listeners)) do
		if (ValidPanel(pnl) and pnl.OnReceiveSettings) then
			pnl:OnReceiveSettings(s_tag, settings)
		end
	end
end)

local c_tag = "client"

function mLogs.settings.clientInit()
	if not sql.TableExists("mlogs_settings") then
		sql.Query("CREATE TABLE mlogs_settings (s_tag string, o_tag string, data string, PRIMARY KEY (s_tag,o_tag))")
	end

	timer.Simple(1, function()
		mLogs.settings.loadSettings()
	end)
end

function mLogs.settings.loadSettings()
	local settings = sql.Query("SELECT * FROM `mlogs_settings`")

	if (settings and settings[1]) then
		for _, v in pairs(settings) do
			local d = mLogs.settings.getOption(c_tag, v.s_tag, v.o_tag)
			if (not d) then continue end
			local t = mLogs.settings.getType(d.type)
			if (not t) then continue end
			local val = v.data

			if (t.sqlGet) then
				val = t.sqlGet(v.data)
			end

			d.set(val)
		end
	end
end

mLogs.settings.clientInit()

function mLogs.settings.localSave(s_tag, data, callback)
	for o_tag, value in pairs(data) do
		local d = mLogs.settings.getOption(c_tag, s_tag, o_tag)
		if (not d) then continue end
		local t = mLogs.settings.getType(d.type)
		if (not t) then continue end
		d.set(value)

		if (t.sqlSet) then
			value = t.sqlSet(value)
		end

		if (value) then
			sql.Query("REPLACE INTO `mlogs_settings` (`s_tag`, `o_tag`, `data`) VALUES (" .. sql.SQLStr(s_tag) .. ", " .. sql.SQLStr(o_tag) .. ", " .. sql.SQLStr(value) .. ");")
		end
	end

	if (callback) then
		callback()
	end
end