--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/entities/zgo2_tent/shared.lua
	trace: addons/zeros_growop2/lua/entities/zgo2_tent/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

ENT.Type                    = "anim"
ENT.Base                    = "base_anim"
ENT.AutomaticFrameAdvance   = false
ENT.PrintName               = "Tent"
ENT.Author                  = "ZeroChain"
ENT.Category                = "Zeros GrowOP 2"
ENT.Spawnable               = false
ENT.AdminSpawnable          = false
ENT.Model                   = "models/zerochain/props_growop2/zgo2_tent01.mdl"
ENT.RenderGroup             = RENDERGROUP_OPAQUE
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

function ENT:SetupDataTables()
	self:NetworkVar("Int", 1, "TentID")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

	if SERVER then
		self:SetTentID(1)
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:CanProperty(ply)
    return ply:IsSuperAdmin()
end

function ENT:CanTool(ply, tab, str)
    return ply:IsSuperAdmin()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:CanDrive(ply)
    return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7
