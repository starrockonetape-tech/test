--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/autorun/seller_loader.lua
	trace: [C]
]]

-- Made by Léo#4128
-- https://github.com/Leo-GMprog
SL = SL or {}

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

recursiveLoad("seller")
