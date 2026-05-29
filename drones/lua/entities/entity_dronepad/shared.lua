--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_dronepad/shared.lua
	trace: addons/drones/lua/entities/entity_dronepad/cl_init.lua:5: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-17 01:36

ENT.Base = "base_gmodentity"

ENT.Author			= "Vyn & Anthon"
ENT.Instructions	= "Restore Health and Energy"
ENT.Spawnable		= true
ENT.AutomaticFrameAdvance = true
ENT.PrintName = "Drone Pad"
ENT.Category = "Drone"

-- Gold Drone specific settings

ENT.Help = AVDrones.Lang.GoldDroneDescription

ENT.Model = "models/anthon/drone_pad.mdl"