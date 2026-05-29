--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/entities/zfs_shop/cl_init.lua
	trace: [C]
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

include("shared.lua")

function ENT:Draw()
	self:DrawModel()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b

function ENT:DrawTranslucent()
	self:Draw()
end

function ENT:Initialize()
	zfs.Shop.Initialize(self)
end

function ENT:Think()
	zfs.Shop.Think(self)
	self:SetNextClientThink(CurTime())
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

	return true
end

function ENT:OnRemove()
	zfs.Shop.OnRemove(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
