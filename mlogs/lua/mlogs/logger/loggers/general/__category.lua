--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/loggers/general/__category.lua
	trace: addons/mlogs/lua/mlogs/logger/sh_logger.lua:198: in function 'loadLoggers'
	addons/mlogs/lua/mlogs/logger/sh_logger.lua:266: in main chunk
	[C]: in function 'include'
	addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:17: in main chunk
]]

--[[
	mLogs 2 (M4D Logs 2)
	Created by M4D | http://m4d.one/ | http://steamcommunity.com/id/m4dhead |
	Copyright © 2018 M4D.one All Rights Reserved
	All 3rd party content is public domain or used with permission
	M4D.one is the copyright holder of all code below. Do not distribute in any circumstances.
--]]
mLogs.addCategory(mLogs.getLogTranslation("general"), "general", Color(38, 166, 91), nil, nil, 100)

mLogs.addCategoryDefinitions("general", {
	connects = function(data) return mLogs.doLogReplace((mLogs.getLogTranslation(data.c and "connect_server" or "disconnect_server")), data) end,
	kd = function(data) return mLogs.doLogReplace(mLogs.getLogTranslation(type(data.attacker) == "string" and data.attacker == "suicide" and "kill_suicide" or data.owner and "kill_owner" or data.inflictor and (data.attacker and "kill_inflictor" or "kill_no_player") or "kill"), data) end,
	-- suicide -- has weapon -- simple kill no weapon
	dmg = function(data) return mLogs.doLogReplace(mLogs.getLogTranslation(type(data.attacker) == "string" and data.attacker == "self" and (data.inflictor and "dmg_self_inflictor" or "dmg_self") or data.owner and "dmg_owner" or data.inflictor and (data.attacker and "dmg_inflictor" or "dmg_no_player") or "dmg"), data) end,
	chat = function(data)
		return mLogs.doLogReplace({"^player1", ":", "^msg"}, data)
	end,
	pickups = function(data) return mLogs.doLogReplace(mLogs.getLogTranslation("pickup"), data) end,
})