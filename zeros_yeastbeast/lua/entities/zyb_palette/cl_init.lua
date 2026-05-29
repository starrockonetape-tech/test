--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_palette/cl_init.lua
	trace: [C]
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

include("shared.lua")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:Draw()
	self:DrawModel()
end

function ENT:DrawTranslucent()
	self:Draw()
end

function ENT:Initialize()
	self.Count_Y = 0
	self.Count_X = 0
	self.Count_Z = 0

	self.LastCrateCount = 0
end

function ENT:CrateChangeUpdater()
	local crateCount = self:GetCrateCount()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	if self.LastCrateCount ~= crateCount then
		self.LastCrateCount = crateCount

		self:UpdateClientProps()
	end
end

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:Think()
	if zyb.f.InDistance(LocalPlayer():GetPos(), self:GetPos(), 1000) then
		self:CrateChangeUpdater()
	else
		self:RemoveClientModels()
		self.ClientProps = {}
		self.LastCrateCount = -1
	end
end

function ENT:UpdateClientProps()
	self:RemoveClientModels()

	self.ClientProps = {}

	if self.LastCrateCount > 0 then
		for i = 1, self.LastCrateCount do
			self:CreateClientCrate(i)
		end
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

function ENT:OnRemove()
	self:RemoveClientModels()
end

function ENT:CreateClientCrate(cratecount)

	local pos = self:GetPos() - self:GetRight() * 25 - self:GetForward() * 50 + self:GetUp() * 3
	local ang = self:GetAngles()

	if self.Count_X >= 2 then
		self.Count_X = 1
		self.Count_Y = self.Count_Y + 1
	else
		self.Count_X = self.Count_X + 1
	end

	if self.Count_Y >= 3 then
		self.Count_Y = 0
		self.Count_Z = self.Count_Z + 1
	end

	pos = pos + self:GetForward() * 33 * self.Count_X
	pos = pos + self:GetRight() * 25 * self.Count_Y
	pos = pos + self:GetUp() * 13.5 * self.Count_Z


	local crate = ents.CreateClientProp()
	crate:SetAngles(ang)
	crate:SetPos(pos)
	crate:SetModel("models/zerochain/props_yeastbeast/yb_jarcrate_full.mdl")

	crate:Spawn()
	crate:Activate()

	crate:SetRenderMode(RENDERMODE_NORMAL)
	crate:SetParent(self)

	table.insert(self.ClientProps, crate)
end

function ENT:RemoveClientModels()
	self.Count_Y = 0
	self.Count_X = 0
	self.Count_Z = 0
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

	if self.ClientProps and table.Count(self.ClientProps) > 0 then
		for k, v in pairs(self.ClientProps) do
			if IsValid(v) then
				v:Remove()
			end
		end
	end
end
