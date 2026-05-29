--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/tbfy_shared/lua/autorun/sh_loadtbfyshared.lua
	trace: [C]
]]


if SERVER then
	include("tbfy_shared/sv_tbfyshared.lua")
	include("tbfy_shared/sh_tbfyshared.lua")
	
	AddCSLuaFile("tbfy_shared/sh_tbfyshared.lua")
	AddCSLuaFile("tbfy_shared/cl_tbfyshared.lua")
elseif CLIENT then
	include("tbfy_shared/sh_tbfyshared.lua")
    include("tbfy_shared/cl_tbfyshared.lua")	
end