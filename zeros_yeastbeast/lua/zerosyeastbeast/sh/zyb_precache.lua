--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/zerosyeastbeast/sh/zyb_precache.lua
	trace: addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:34: in function 'LoadFile'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:43: in function 'LoadAllFiles'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:61: in function 'Initialize'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:82: in function <addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:81>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

AddCSLuaFile()

game.AddParticles("particles/zyb_vfx.pcf")
game.AddParticles("particles/zyb_clean.pcf")

PrecacheParticleSystem( "yb_yeast" )
PrecacheParticleSystem( "yb_yeastgrinding" )
PrecacheParticleSystem( "yb_steamjet" )
PrecacheParticleSystem( "yb_heaterflame" )
PrecacheParticleSystem( "yb_mash" )
PrecacheParticleSystem( "yb_moonshine" )
PrecacheParticleSystem( "yb_water" )
PrecacheParticleSystem( "yb_sugar" )
PrecacheParticleSystem( "yb_yeast_fill" )
PrecacheParticleSystem( "yb_overheat" )
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

PrecacheParticleSystem( "zyb_cleaning" )
PrecacheParticleSystem( "yb_fermenting" )
PrecacheParticleSystem( "yb_jar_explode" )
PrecacheParticleSystem( "yb_explosion" )
PrecacheParticleSystem( "yb_explosion_spill" )

game.AddParticles("particles/zyb_sell.pcf")
PrecacheParticleSystem( "zyb_sell" )

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2

util.PrecacheModel("models/zerochain/props_yeastbeast/yb_barrel_liquid.mdl")
util.PrecacheModel("models/zerochain/props_yeastbeast/yb_jar.mdl")
util.PrecacheModel("models/zerochain/props_yeastbeast/yb_firepit.mdl")
util.PrecacheModel("models/zerochain/props_yeastbeast/yb_yeastblock.mdl")
util.PrecacheModel("models/zerochain/props_yeastbeast/yb_jarcrate_full.mdl")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- fffa2277bd964baf87a9249f9eba06e573e6425ca8b6fb8e5822a029936abbf1
