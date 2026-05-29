--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/logger/loggers/ulx/__category.lua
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
mLogs.addCategory("ULX", "ulx", Color(31, 58, 147), function() return ULib ~= nil end, true) -- Name -- Color -- Check -- delayed

mLogs.addCategoryDefinitions("ulx", {
	ulxcommand = function(data)
		return mLogs.doLogReplace({"^player1", "ran the command:", "^command", "^args"}, data)
	end,
})