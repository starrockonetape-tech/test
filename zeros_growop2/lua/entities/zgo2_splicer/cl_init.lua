--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/entities/zgo2_splicer/cl_init.lua
	trace: [C]
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

include("shared.lua")

function ENT:Initialize()
	zgo2.Splicer.Initialize(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

function ENT:Draw()
	self:DrawModel()
	zgo2.Splicer.OnDraw(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:Think()
	zgo2.Splicer.OnThink(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:OnRemove()
	zgo2.Splicer.OnRemove(self)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7
