--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/entities/mining_shop/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
	render.SuppressEngineLighting(true)
	self:DrawModel()
	render.SuppressEngineLighting(false)
end

function ENT:Initialize()
	self.inside = ClientsideModel("models/jimmytxi/lpdrp/shop/shop_stencil.mdl", RENDERGROUP_OPAQUE)
	self.inside:SetPos(self:GetPos())
	self.inside:SetAngles(self:GetAngles())
	self.inside:SetNoDraw(true)

	EPMining.Players.Model[self:EntIndex()] = self
end


function ENT:Think()
	if not IsValid(self.inside) then return end
	self.inside:SetPos(self:GetPos())
	self.inside:SetAngles(self:GetAngles())
end

function ENT:OnRemove()
	if IsValid(self.inside) then self.inside:Remove() end
	EPMining.Players.Model[self:EntIndex()] = nil
end

