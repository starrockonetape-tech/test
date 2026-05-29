--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/entities/zfs_mixer.lua
	trace: [C]
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

AddCSLuaFile()
local BaseClass = baseclass.Get("zfs_anim")
ENT.Spawnable = false
ENT.Base = "zfs_anim"
ENT.Type = "anim"
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
ENT.PrintName = "Mixer"
ENT.Category = "Zeros FruitSlicer"
ENT.Model = "models/zerochain/fruitslicerjob/fs_mixer.mdl"

if CLIENT then return end

function ENT:Use(activator, caller)
    local shop = self:GetParent()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    if not IsValid(shop) then return end

    if shop:GetClass() ~= "zfs_shop" then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

    // If the shop is not a public entity and the player dont owns it then stop
    if shop:GetPublicEntity() == false and not zclib.Player.IsOwner(activator, shop) then
        zclib.Notify(activator, zfs.language.Shop.NotOwner, 1)
        return
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

    if (shop:GetIsBusy()) then return end

    if (shop:GetCurrentState() == 11) then
        zfs.Shop.StartMixer(shop)
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7
