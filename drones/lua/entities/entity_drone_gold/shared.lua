--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_drone_gold/shared.lua
	trace: addons/drones/lua/entities/entity_drone_gold/cl_init.lua:5: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-21 03:57

local BaseClass = baseclass.Get("entity_drone_base")
ENT.Base = "entity_drone_base"

ENT.Author			= "Vyn & Anthon"
ENT.Instructions	= "I wanna fly awaaaay"
ENT.Spawnable		= true
ENT.AutomaticFrameAdvance = true
ENT.PrintName = "Gold Drone"
ENT.Category = "Drone"

-- Drone specific settings

ENT.Skin = 5

-- Gold Drone specific settings

ENT.Help = AVDrones.Lang.GoldDroneDescription