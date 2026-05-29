--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_distillery/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_distillery/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_yeastbeast/yb_distillery_heater.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Distillery"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_BOTH
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:SetupDataTables()
	self:NetworkVar("Entity", 0, "Cooler")
	self:NetworkVar("Entity", 1, "Condenser")
	self:NetworkVar("Int", 1, "YeastStew")
	self:NetworkVar("Int", 2, "PressureLevel")
	self:NetworkVar("Int", 3, "Fuel")

	self:NetworkVar("Bool", 0, "Depressuring")

	if (SERVER) then
		self:SetYeastStew(0)
		self:SetPressureLevel(0)
		self:SetFuel(0)
		self:SetDepressuring(false)
	end
end


function ENT:OnPressureValve(ply)
	local trace = ply:GetEyeTrace()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

	if zyb.f.InDistance(self:LocalToWorld(Vector(0, -30, 103)), trace.HitPos, 15) then
		return true
	else
		return false
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
