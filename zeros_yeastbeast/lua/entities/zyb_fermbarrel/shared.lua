--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/entities/zyb_fermbarrel/shared.lua
	trace: addons/zeros_yeastbeast/lua/entities/zyb_fermbarrel/cl_init.lua:6: in main chunk
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_yeastbeast/yb_barrel.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "Fermentation Barrel"
ENT.Category = "Zeros YeastBeast"
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "YeastAmount")
    self:NetworkVar("Int", 1, "WaterAmount")
    self:NetworkVar("Int", 3, "SugarAmount")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1

    self:NetworkVar("Int", 4, "Stage")
    self:NetworkVar("Int", 5, "ShakeProgress")

    self:NetworkVar("Float", 0, "FermentingTime")
    self:NetworkVar("Int", 6, "YeastStew")

    self:NetworkVar("Bool", 0, "HideUI")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c549b4e0a8f1dbb5464ae023e438e41c4e3ac47b3a518b13542efae2cbae50f

    self:NetworkVar("Int", 7, "DirtLevel")
    self:NetworkVar("Bool", 1, "Filling")


    if (SERVER) then
        self:SetFilling(false)
        self:SetHideUI(false)
        self:SetYeastAmount(0)
        self:SetWaterAmount(0)
        self:SetSugarAmount(0)
        self:SetStage(0)
        self:SetDirtLevel(0)
        self:SetShakeProgress(0)
        self:SetFermentingTime(-1)
        self:SetYeastStew(0)
    end
end
