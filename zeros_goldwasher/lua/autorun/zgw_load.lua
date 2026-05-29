--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/autorun/zgw_load.lua
	trace: [C]
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

local DebugPrint = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

local function NicePrint(txt)
    if DebugPrint == false then return end

    if SERVER then
        MsgC(Color(84, 150, 197), txt .. "\n")
    else
        MsgC(Color(193, 193, 98), txt .. "\n")
    end
end

local function PreLoadFile(path)
    if CLIENT then
        include(path)
    else
        AddCSLuaFile(path)
        include(path)
    end
end

local function LoadFiles(path)
    local files, _ = file.Find(path .. "/*", "LUA")

    for _, v in ipairs(files) do
        if string.sub(v, 1, 3) == "sh_" then
            if CLIENT then
                include(path .. "/" .. v)
            else
                AddCSLuaFile(path .. "/" .. v)
                include(path .. "/" .. v)
            end

            NicePrint("// Loaded " .. string.sub(v, 1, 38) .. string.rep(" ", 38 - v:len()) .. " //")
        end
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

    for _, v in ipairs(files) do
        if string.sub(v, 1, 3) == "cl_" then
            if CLIENT then
                include(path .. "/" .. v)
                NicePrint("// Loaded " .. string.sub(v, 1, 38) .. string.rep(" ", 38 - v:len()) .. " //")
            else
                AddCSLuaFile(path .. "/" .. v)
            end
        elseif string.sub(v, 1, 3) == "sv_" then
            include(path .. "/" .. v)
            NicePrint("// Loaded " .. string.sub(v, 1, 38) .. string.rep(" ", 38 - v:len()) .. " //")
        end
    end
end

local function Initialize()
	NicePrint(" ")
	NicePrint("///////////////////////////////////////////////////")
	NicePrint("////////////// Zero´s Gold Digger //////////////////")
	NicePrint("///////////////////////////////////////////////////")
	NicePrint("//                                               //")

	PreLoadFile("sh_zgw_config.lua")
    PreLoadFile("sv_zgw_hooks.lua")

	LoadFiles("zgoldwash/util")
	LoadFiles("zgoldwash/util/player")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

	LoadFiles("zgoldwash/map")
	LoadFiles("zgoldwash/lantern")
	LoadFiles("zgoldwash/sieve")
	LoadFiles("zgoldwash/shovel")
	LoadFiles("zgoldwash/bucket")
	LoadFiles("zgoldwash/jar")
	LoadFiles("zgoldwash/rubbermat")
	LoadFiles("zgoldwash/goldwasher")
	NicePrint("//                                               //")
	NicePrint("///////////////////////////////////////////////////")
	NicePrint("///////////////////////////////////////////////////")

	if DebugPrint == false then
		if SERVER then
			MsgC(Color(84, 150, 197), "Zeros Gold Digger - Loaded\n")
		else
			MsgC(Color(193, 193, 98), "Zeros Gold Digger - Loaded\n")
		end
	end
end

timer.Simple(0, function()
    if zclib == nil then
        local function Warning(ply, msg)
            if DarkRP and DarkRP.notify then
                DarkRP.notify(ply, 1, 8, msg)
            else
                ply:ChatPrint(msg)
            end
        end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

        MsgC(Color(255, 0, 0), "[Zero´s Gold Digger] > Zeros Lua Libary not found!")
        MsgC(Color(255, 0, 0), "https://steamcommunity.com/sharedfiles/filedetails/?id=2532060111")

        if CLIENT then
            surface.PlaySound("common/warning.wav")
        end

        if SERVER then
            for k, v in ipairs(player.GetAll()) do
                if IsValid(v) then
                    Warning(v, "[Zero´s Gold Digger] > Zeros Lua Libary not found!")
                    Warning(v, "https://steamcommunity.com/sharedfiles/filedetails/?id=2532060111")
                end
            end
        end

        return
    end

    Initialize()
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a
