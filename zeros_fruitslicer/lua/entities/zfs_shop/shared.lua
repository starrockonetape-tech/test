--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/entities/zfs_shop/shared.lua
	trace: addons/zeros_fruitslicer/lua/entities/zfs_shop/cl_init.lua:6: in main chunk
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Spawnable = true
ENT.RenderGroup = RENDERGROUP_OPAQUE
ENT.PrintName = "Smoothie Stand"
ENT.Author = "ClemensProduction aka Zerochain"
ENT.Information = "info"
ENT.Category = "Zeros FruitSlicer"
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74ab0b3c578467905e9a4de9a1946afcd49bbea67939ba5db3c8c04b0909c19f

function ENT:CanProperty(ply)
    return ply:IsSuperAdmin()
end

function ENT:CanTool(ply, tab, str)
    return ply:IsSuperAdmin()
end

function ENT:CanDrive(ply)
    return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "CurrentState")
	self:NetworkVar("Int", 1, "SmoothieID")
	self:NetworkVar("Int", 2, "ToppingID")
	self:NetworkVar("Int", 3, "CustomPrice")
	self:NetworkVar("Bool", 0, "IsBusy")
	self:NetworkVar("Bool", 1, "PublicEntity")
	self:NetworkVar("Entity", 1, "OccupiedPlayer")
	self:NetworkVar("Entity", 2, "PushPlayer")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

	if SERVER then

		self:SetCurrentState(-1)
		self:SetSmoothieID(0)
		self:SetToppingID(0)
		self:SetCustomPrice(0)
		self:SetIsBusy(false)
		self:SetPublicEntity(false)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

		self:SetOccupiedPlayer(NULL)
		self:SetPushPlayer(NULL)
	end
end
