--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/loggers/awarn/__category.lua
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
mLogs.addCategory("AWarn2", "awarn2", Color(1, 50, 67), function() return AWarn ~= nil end, true) -- Name -- Color -- Check -- delayed

mLogs.addCategoryDefinitions("awarn2", {
	aw2warns = function(data)
		return mLogs.doLogReplace({"^admin", "warned", "^target", "for", "^reason"}, data)
	end,
	aw2unwarn = function(data)
		return mLogs.doLogReplace({"^admin", "deleted warn of", "^target", "warned for", "^reason", "by", "^oadmin"}, data)
	end
})