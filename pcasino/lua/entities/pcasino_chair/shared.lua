--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/pcasino/lua/entities/pcasino_chair/shared.lua
	trace: addons/pcasino/lua/entities/pcasino_chair/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Sign Plaque"
ENT.Author = "Owain Owjo & The One Free-Man"
ENT.Category = "pCasino"
ENT.Spawnable = false
ENT.AdminSpawnable = false


PerfectCasino.Core.RegisterEntity("pcasino_chair", {
},
"models/freeman/owain_casino_stool.mdl")