--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/pcasino/lua/entities/pcasino_sign_wall_logo/shared.lua
	trace: addons/pcasino/lua/entities/pcasino_sign_wall_logo/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Sign Wall Logo"
ENT.Author = "Owain Owjo & The One Free-Man"
ENT.Category = "pCasino"
ENT.Spawnable = false
ENT.AdminSpawnable = false

PerfectCasino.Core.RegisterEntity("pcasino_sign_wall_logo", {
},
"models/freeman/owain_casinosign_wall.mdl")