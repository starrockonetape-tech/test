--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bunker/lua/autorun/lygbunker_loader.lua
	trace: [C]
]]

LYGBunker = LYGBunker or {}

local function recursiveLoad(path)
	local files, dirs = file.Find(path.."/*", "LUA")

	for _, fileName in ipairs(files) do
		local filePath = ("%s/%s"):format(path, fileName)
		local shouldSend = SERVER and not fileName:StartWith("sv_")
		local shouldInclude = (SERVER and not fileName:StartWith("cl_")) or (CLIENT and not fileName:StartWith("sv_"))

		if shouldSend then
			AddCSLuaFile(filePath)
		end

		if shouldInclude then
			include(filePath)
		end
	end

	for _, dirName in ipairs(dirs) do
		local dirPath = ("%s/%s"):format(path, dirName)

		recursiveLoad(dirPath)
	end
end

recursiveLoad("lygbunker")