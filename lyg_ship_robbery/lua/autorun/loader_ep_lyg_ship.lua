--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_ship_robbery/lua/autorun/loader_ep_lyg_ship.lua
	trace: [C]
]]

Instant = Instant or {}

local function loadFiles(path)
    if SERVER then
        local files = file.Find(path..'/client/*.lua', 'LUA')
        for _, file in ipairs(files) do
            AddCSLuaFile(path..'/client/'..file)
            print(path..'/client/'..file)
        end
        local files = file.Find(path..'/shared/*.lua', 'LUA')
        for _, file in ipairs(files) do
            AddCSLuaFile(path..'/shared/'..file)
            print(path..'/shared/'..file)

        end

        local files = file.Find(path..'/server/*.lua', 'LUA')
        for _, file in ipairs(files) do
            include(path..'/server/'..file)
            print(path..'/server/'..file)
        end
        local files = file.Find(path..'/shared/*.lua', 'LUA')
        for _, file in ipairs(files) do
            include(path..'/shared/'..file)
            print(path..'/shared/'..file)
        end
    else
        local files = file.Find(path..'/client/*.lua', 'LUA')
        for _, file in ipairs(files) do
            include(path..'/client/'..file)
            print(path..'/client/'..file)
        end
        local files = file.Find(path..'/shared/*.lua', 'LUA')
        for _, file in ipairs(files) do
            include(path..'/shared/'..file)
            print(path..'/shared/'..file)
        end
    end
end
print("=========== LYG EP SHIP ===============")
loadFiles("lyg_ship")
print("=========== LYG EP SHIP ===============")
