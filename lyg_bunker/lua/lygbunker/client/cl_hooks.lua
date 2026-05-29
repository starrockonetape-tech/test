--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/lygbunker/client/cl_hooks.lua
	trace: addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:16: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:23: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:27: in main chunk
]]

LYGBunker.w, LYGBunker.h = ScrW(), ScrH()
hook.Add("OnScreenSizeChanged", "LYGBunker:RefreshVariables", function(w, h)
	LYGBunker.w, LYGBunker.h = w, h
	table.Empty(LYGBunker.Fonts)
end)