--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/entities/zmlab2_dropoff/shared.lua
	trace: addons/zeros_methlab2/lua/entities/zmlab2_dropoff/cl_init.lua:6: in main chunk
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.Model = "models/zerochain/props_methlab/zmlab2_dropoff.mdl"
ENT.AutomaticFrameAdvance = true
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "DropOff"
ENT.Category = "Zeros Methlab 2"
ENT.RenderGroup = RENDERGROUP_OPAQUE

function ENT:SetupDataTables()
    self:NetworkVar("Bool", 1, "IsClosed")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    if (SERVER) then
        self:SetIsClosed(true)
    end
end

function ENT:GravGunPunt()
	return false
end
function ENT:GravGunPickupAllowed()
	return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 66bb3c50f04e66f4742d40f853d8c1a1ea6d03f6af1097f48fd69172f40c300e

function ENT:CanProperty(ply)
    return zclib.Player.IsAdmin(ply)
end

function ENT:CanTool(ply, tab, str)
    return zclib.Player.IsAdmin(ply)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:CanDrive(ply)
    return zclib.Player.IsAdmin(ply)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
