--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/crate/sh_crate.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:102: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Crate = zgo2.Crate or {}
zgo2.Crate.List = zgo2.Crate.List or {}

/*
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

	Players can use crates to easly move multiple weedbranches
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

*/
zgo2.Crate.Spots = {
	[1] = Vector(10,0,5),
	[2] = Vector(0,0,5),
	[3] = Vector(-10,0,5),

	[4] = Vector(5,0,7),
	[5] = Vector(-5,0,7),

	[6] = Vector(10,0,10),
	[7] = Vector(0,0,10),
	[8] = Vector(-10,0,10),

	[9] = Vector(5,0,12),
	[10] = Vector(-5,0,12),

	[11] = Vector(10,0,15),
	[12] = Vector(0,0,15),
	[13] = Vector(-10,0,15),
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

	[14] = Vector(5,0,17),
	[15] = Vector(-5,0,17),
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

	[16] = Vector(10,0,20),
	[17] = Vector(0,0,20),
	[18] = Vector(-10,0,20),

	[19] = Vector(5,0,22),
	[20] = Vector(-5,0,22),

	[21] = Vector(10,0,25),
	[22] = Vector(0,0,25),
	[23] = Vector(-10,0,25),
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	[24] = Vector(5,0,27),
	[25] = Vector(-5,0,27),
}
