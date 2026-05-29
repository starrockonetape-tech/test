--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/entities/cw_ammo_kit_regular/shared.lua
	trace: addons/ws_cw/lua/entities/cw_ammo_kit_regular/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "cw_ammo_ent_base"
ENT.PrintName = "Ammo kit"
ENT.Author = "Spy"
ENT.Spawnable = true
ENT.AdminSpawnable = true 
ENT.Category = "CW 2.0 Ammo"

ENT.ResupplyMultiplier = 12 -- max amount of mags the player can take from the ammo entity before it considers him as 'full'
ENT.AmmoCapacity = 10 -- max amount of resupplies before this entity dissapears
ENT.HealthAmount = 75 -- the health of this entity
ENT.ExplodeRadius = 256
ENT.ExplodeDamage = 75
ENT.ResupplyTime = 0.4 -- time in seconds between resupply sessions
ENT.Model = "models/Items/BoxMRounds.mdl"