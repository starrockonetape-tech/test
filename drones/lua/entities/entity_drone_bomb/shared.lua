--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_drone_bomb/shared.lua
	trace: addons/drones/lua/entities/entity_drone_bomb/cl_init.lua:5: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-21 04:36

local BaseClass = baseclass.Get("entity_drone_base")
ENT.Base = "entity_drone_base"

ENT.Author			= "Vyn & Anthon"
ENT.Instructions	= "I wanna fly awaaaay"
ENT.Spawnable		= true
ENT.AutomaticFrameAdvance = true
ENT.PrintName = "Bomb Drone"
ENT.Category = "Drone"

-- Drone specific settings

ENT.Skin = 8

-- Bomb Drone specific settings

function ENT:SetupDataTables()
	BaseClass.SetupDataTables(self)
	self:AddNetworkVar("Int", "Magnitude")
	self:AddNetworkVar("Float", "ExplosionDelay")
end

ENT.Properties = ENT.Properties or {}
ENT.Properties.Magnitude = 200 -- Magnitude
ENT.Properties.ExplosionDelay = 1 -- Seconds

ENT.Help = AVDrones.Lang.BombDroneDescription