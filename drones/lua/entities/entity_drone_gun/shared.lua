--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_drone_gun/shared.lua
	trace: addons/drones/lua/entities/entity_drone_gun/cl_init.lua:5: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-02-20 04:39

local BaseClass = baseclass.Get("entity_drone_base")
ENT.Base = "entity_drone_base"

ENT.Author			= "Vyn & Anthon"
ENT.Instructions	= "I wanna fly awaaaay"
ENT.Spawnable		= true
ENT.AutomaticFrameAdvance = true
ENT.PrintName = "Gun Drone"
ENT.Category = "Drone"

-- Drone specific settings


function ENT:SetupDataTables()
	BaseClass.SetupDataTables(self)
	self:AddNetworkVar("Int", "BulletDamage")
	self:AddNetworkVar("Vector", "BulletSpread")
	self:AddNetworkVar("Float", "FireRate")
	self:AddNetworkVar("String", "FireSoundPath")
end

ENT.Skin = 7
ENT.BodygroupId = 1
ENT.BodygroupValue = 1

ENT.PrimaryActionType = AVDrones.ACTIONTYPE_CONTINUOUS

-- Gun Drone specific settings

ENT.Properties = ENT.Properties or {}
ENT.Properties.BulletDamage = 20
ENT.Properties.BulletSpread = Vector(0.01, 0.01, 0)
ENT.Properties.FireRate = 20
ENT.Properties.FireSoundPath = "weapons/ar1/ar1_dist1.wav"


ENT.Help = AVDrones.Lang.GunDroneDescription