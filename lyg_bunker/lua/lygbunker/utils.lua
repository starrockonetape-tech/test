--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/lygbunker/utils.lua
	trace: addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:16: in function 'recursiveLoad'
	addons/lyg_bunker/lua/autorun/lygbunker_loader.lua:27: in main chunk
]]

function LYGBunker:GetColor(colorName)
	return self.Constants["colors"][colorName]
end

function LYGBunker:GetMaterial(materialName)
	return self.Constants["materials"][materialName]
end
