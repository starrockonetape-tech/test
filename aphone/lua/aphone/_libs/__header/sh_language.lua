--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/aphone/lua/aphone/_libs/__header/sh_language.lua
	trace: addons/aphone/lua/autorun/aphone_loader.lua:20: in function 'include_dir'
	addons/aphone/lua/autorun/aphone_loader.lua:36: in function 'include_dir'
	addons/aphone/lua/autorun/aphone_loader.lua:62: in main chunk
]]

function aphone.L(key, ...)
    if !aphone.LanguageTable[key] then
        print("[APhone] There a error with the language's text : " .. key)
    end

    return ... and string.format( aphone.LanguageTable[key], ... ) or aphone.LanguageTable[key]
end