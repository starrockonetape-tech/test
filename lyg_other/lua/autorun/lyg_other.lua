--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/autorun/lyg_other.lua
	trace: [C]
]]

local function recursiveLoad(path)
	local files, dirs = file.Find(path .. "/*", "LUA")

	for i = 1, #files do
		local prefix = files[i]:sub(1, 2)
		local fullname = path .. "/" .. files[i]

		if prefix == "sv" and SERVER then
			include(fullname)
			continue
		end

		if prefix == "sh" then
			AddCSLuaFile(fullname)
			include(fullname)
			continue
		end

		if prefix == "cl" then
			AddCSLuaFile(fullname)

			if CLIENT then
				include(fullname)
			end
		end
	end

	for i = 1, #dirs do
		recursiveLoad(path .. "/" .. dirs[i])
	end
end

if LYGInfra then
	recursiveLoad("other")
	LYGInfra.console("other", "Loaded")
else
	hook.Add("LYGInfraLoaded", "LYGOthers", function()
		recursiveLoad("other")
		LYGInfra.console("other", "Loaded")
	end)
end