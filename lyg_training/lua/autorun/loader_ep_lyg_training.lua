--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_training/lua/autorun/loader_ep_lyg_training.lua
	trace: [C]
]]

LYGTraining = LYGTraining or {}

local function loadFiles(path)
	if SERVER then
		local files = file.Find(path .. "/client/*.lua", "LUA")

		for _, file in ipairs(files) do
			AddCSLuaFile(path .. "/client/" .. file)
		end

		files = file.Find(path .. "/client/modules/*.lua", "LUA")

		for _, file in ipairs(files) do
			AddCSLuaFile(path .. "/client/modules/" .. file)
		end

		files = file.Find(path .. "/shared/*.lua", "LUA")

		for _, file in ipairs(files) do
			AddCSLuaFile(path .. "/shared/" .. file)
			include(path .. "/shared/" .. file)
		end

		files = file.Find(path .. "/server/*.lua", "LUA")

		for _, file in ipairs(files) do
			include(path .. "/server/" .. file)
		end
	else
		local files = file.Find(path .. "/client/*.lua", "LUA")

		for _, file in ipairs(files) do
			include(path .. "/client/" .. file)
		end
		
		files = file.Find(path .. "/shared/*.lua", "LUA")

		for _, file in ipairs(files) do
			include(path .. "/shared/" .. file)
		end
	end
end

print("=========== LYG EP LYGTraining ===============")
loadFiles("lyg_training")
print("=========== LYG EP LYGTraining ===============")