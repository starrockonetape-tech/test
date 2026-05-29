--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/entities/zgo2_joint_ent/shared.lua
	trace: addons/zeros_growop2/lua/entities/zgo2_joint_ent/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

ENT.Type                    = "anim"
ENT.Base                    = "base_anim"
ENT.AutomaticFrameAdvance   = false
ENT.PrintName               = "Joint"
ENT.Author                  = "ZeroChain"
ENT.Category                = "Zeros GrowOP 2"
ENT.Spawnable               = false
ENT.AdminSpawnable          = false
ENT.Model                   = "models/zerochain/props_growop2/zgo2_joint.mdl"
ENT.RenderGroup             = RENDERGROUP_OPAQUE
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf


function ENT:SetupDataTables()
    self:NetworkVar("Int", 1, "WeedID")
    self:NetworkVar("Int", 2, "WeedTHC")
    self:NetworkVar("Int", 3, "WeedAmount")
    self:NetworkVar("Bool", 0, "IsBurning")

    if (SERVER) then
        self:SetWeedID(-1)
        self:SetWeedTHC(-1)
        self:SetWeedAmount(0)
        self:SetIsBurning(false)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7
