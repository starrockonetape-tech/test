--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_main_npc/lua/autorun/main_npc_loader.lua
	trace: [C]
]]

MNPC = MNPC or {}

local skip = {}
local function recursiveLoad(path)

	local files, dirs = file.Find(path.."/*", "LUA")
	
	for _, fName in ipairs(files) do 
	
		local fPath = path.."/"..fName
		if skip[fPath] then continue end

		if SERVER then 

			if not string.StartWith(fName, "cl_") then 

				include(fPath)

			end 

			if not string.StartWith(fName, "sv_") then 

				AddCSLuaFile(fPath)

			end 

		else 

			if not string.StartWith(fName, "sv_") then 

				include(fPath)

			end 

		end 
		
	end
	
	for _, dName in ipairs(dirs) do 

		recursiveLoad(path.."/"..dName)

	end

end

recursiveLoad("mnpc")
