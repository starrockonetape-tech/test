--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_drone_police/shared.lua
	trace: addons/drones/lua/entities/entity_drone_police/cl_init.lua:5: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-17 06:29

ENT.Base = "entity_drone_base"
local BaseClass = baseclass.Get("entity_drone_base")

ENT.Author			= "Vyn & Anthon"
ENT.Instructions	= "I wanna fly awaaaay"
ENT.Spawnable		= true
ENT.AutomaticFrameAdvance = true
ENT.PrintName = "Police Drone"
ENT.Category = "Drone"

function ENT:SetupDataTables()
	BaseClass.SetupDataTables(self)
	self:AddNetworkVar("Int", "StunDuration")
end

-- Drone specific settings

ENT.Skin = 3
ENT.BodygroupId = 1
ENT.BodygroupValue = 1

-- Police Drone specific settings

ENT.Properties = ENT.Properties or {}
ENT.Properties.StunDuration = 10

ENT.Help = AVDrones.Lang.PoliceDroneDescription