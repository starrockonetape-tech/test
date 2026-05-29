--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/gprotect/lua/g_protect/sh_util.lua
	trace: lua/slib/sh_util.lua:30: in function 'loadFile'
	lua/slib/sh_util.lua:50: in function 'loadFolder'
	addons/gprotect/lua/autorun/gprotect_loader.lua:2: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	lua/slib/sh_util.lua:706: in main chunk
	[C]: in function 'include'
	lua/autorun/slib_loader.lua:9: in function 'slibInit'
	lua/autorun/slib_loader.lua:17: in main chunk
]]

gProtect.returnStatements = function(fallback, bad, ...)
    local args = {...}

    for k, v in pairs(args) do
        if isfunction(v) then v = v() end
        if v == bad then return bad end
    end

    return fallback
end
