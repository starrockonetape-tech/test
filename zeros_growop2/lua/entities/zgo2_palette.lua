--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/entities/zgo2_palette.lua
	trace: [C]
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

AddCSLuaFile()
local BaseClass = baseclass.Get("zgo2_item_base")
ENT.Type                    = "anim"
ENT.Base                    = "zgo2_item_base"
ENT.AutomaticFrameAdvance   = false
ENT.PrintName               = "Palette"
ENT.Author                  = "ZeroChain"
ENT.Category                = "Zeros GrowOP 2"
ENT.Spawnable               = true
ENT.AdminSpawnable          = false
ENT.Model                   = "models/zerochain/props_growop2/zgo2_palette.mdl"
ENT.RenderGroup             = RENDERGROUP_BOTH

function ENT:CanProperty(ply)
    return ply:IsSuperAdmin()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:CanTool(ply, tab, str)
    return ply:IsSuperAdmin()
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function ENT:CanDrive(ply)
    return false
end

if SERVER then
	function ENT:Initialize()
		zgo2.Palette.Initialize(self)
	end

	function ENT:OnRemove()
		zgo2.Palette.OnRemove(self)
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

	function ENT:AcceptInput(inputName, activator, caller, data)
		if inputName == "Use" and IsValid(activator) and activator:IsPlayer() and activator:Alive() then
			zgo2.Palette.OnUse(self, activator)
		end
	end

	function ENT:StartTouch(other)
		zgo2.Palette.OnStartTouch(self, other)
	end

	function ENT:UpdateTransmitState()
		return TRANSMIT_ALWAYS
	end
else
	function ENT:Initialize()
		zgo2.Palette.Initialize(self)
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

	function ENT:Draw()
		self:DrawModel()
	end

	function ENT:OnRemove()
		zgo2.Palette.OnRemove(self)
	end

	function ENT:Think()
		zgo2.Palette.Think(self)
	end
end
