--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/zfruitslicer/util/sh_precache.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:33: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:78: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

AddCSLuaFile()

util.PrecacheModel("models/zerochain/fruitslicerjob/fs_shop_glass.mdl")
util.PrecacheModel("models/zerochain/fruitslicerjob/fs_fruitpile.mdl")
util.PrecacheModel("models/zerochain/fruitslicerjob/fs_wheel.mdl")

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0


//Sell
game.AddParticles( "particles/zfruitslicer_sell_vfx.pcf")
PrecacheParticleSystem( "zfs_sell_effect" )
PrecacheParticleSystem( "zfs_shop_trail" )

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455


//Frezze Effect
game.AddParticles( "particles/zfruitslicer_frezze_vfx.pcf")
PrecacheParticleSystem( "zfs_frozen_effect" )

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7

//Benefits
game.AddParticles( "particles/zfruitslicer_benefits_effects.pcf")
PrecacheParticleSystem( "zfs_money_effect" )
PrecacheParticleSystem( "zfs_energetic" )
PrecacheParticleSystem( "zfs_health_effect" )
PrecacheParticleSystem( "zfs_ghost_effect" )

//Sweetener
game.AddParticles( "particles/zfruitslicer_sweetener_vfx.pcf")
PrecacheParticleSystem( "zfs_sweetener_coffee" )
PrecacheParticleSystem( "zfs_sweetener_milk" )
PrecacheParticleSystem( "zfs_sweetener_chocolate" )

//Melon
game.AddParticles( "particles/zfruitslicer_melon_vfx.pcf")
PrecacheParticleSystem( "zfs_melon" )

//Banana
game.AddParticles( "particles/zfruitslicer_banana_vfx.pcf")
PrecacheParticleSystem( "zfs_banana" )
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

//Coconut
game.AddParticles( "particles/zfruitslicer_coconut_vfx.pcf")
PrecacheParticleSystem( "zfs_coconut" )

//Kiwi
game.AddParticles( "particles/zfruitslicer_kiwi_vfx.pcf")
PrecacheParticleSystem( "zfs_kiwi" )

//Strawberry
game.AddParticles( "particles/zfruitslicer_strawberry_vfx.pcf")
PrecacheParticleSystem( "zfs_strawberry" )

//Orange
game.AddParticles( "particles/zfruitslicer_orange_vfx.pcf")
PrecacheParticleSystem( "zfs_orange" )
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
