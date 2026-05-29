--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/autorun/zyb_load.lua
	trace: [C]
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

zyb = zyb or {}
zyb.f = zyb.f or {}

local function NicePrint(txt)
	if SERVER then
		MsgC(Color(193, 120, 98), txt .. "\n")
	else
		MsgC(Color(193, 193, 98), txt .. "\n")
	end
end

local IgnoreFileTable = {}
function zyb.f.PreLoadFile(fdir,afile,info)
	IgnoreFileTable[afile] = true
	zyb.f.LoadFile(fdir,afile,info)
end

function zyb.f.LoadFile(fdir,afile,info)

	if info then
		local nfo = "// [ Initialize ]: " .. afile .. string.rep( " ", 30 - afile:len() ) .. "//"
		NicePrint(nfo)
	end

	if SERVER then
		AddCSLuaFile(fdir .. afile)
	end

	include(fdir .. afile)
end

function zyb.f.LoadAllFiles(fdir)
	local files, dirs = file.Find(fdir .. "*", "LUA")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b

	for _, afile in ipairs(files) do
		if string.match(afile, ".lua") and not IgnoreFileTable[afile] then
			zyb.f.LoadFile(fdir,afile)
		end
	end

	for _, dir in ipairs(dirs) do
		zyb.f.LoadAllFiles(fdir .. dir .. "/")
	end
end

// Initializes the Script
function zyb.f.Initialize()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
	zyb.f.PreLoadFile("zerosyeastbeast/sh/","zyb_materials.lua")
	zyb.f.PreLoadFile("zerosyeastbeast/sh/","zyb_config.lua")

	zyb.f.LoadAllFiles("zyb_languages/")


	zyb.f.LoadAllFiles("zerosyeastbeast/sh/")
	if SERVER then
		zyb.f.LoadAllFiles("zerosyeastbeast/sv/")
	end
	zyb.f.LoadAllFiles("zerosyeastbeast/cl/")

	NicePrint("/////////////// Zeros Yeastbeast loaded //////////////////")
end

if SERVER then
	timer.Simple(0,function()
		zyb.f.Initialize()
	end)
else

	// This needs to be called instantly on client since client settings wont work otherwhise
	zyb.f.PreLoadFile("zerosyeastbeast/sh/","zyb_materials.lua",false)
	zyb.f.PreLoadFile("zerosyeastbeast/cl/","zyb_fonts_cl.lua",false)
	zyb.f.PreLoadFile("zerosyeastbeast/cl/","zyb_settings_cl.lua",false)

	timer.Simple(0,function()
		zyb.f.Initialize()
	end)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c549b4e0a8f1dbb5464ae023e438e41c4e3ac47b3a518b13542efae2cbae50f
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2
