--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/util/sh_convar.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:63: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

if CLIENT then
    zclib.Convar.Create("zgo2_cl_smoothgrow", "1", {FCVAR_ARCHIVE})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

	zclib.Convar.Create("zgo2_cl_dynlight", "0", {FCVAR_ARCHIVE})
	zclib.Convar.Create("zgo2_cl_lightsprite", "1", {FCVAR_ARCHIVE})
	zclib.Convar.Create("zgo2_cl_lightbeam", "1", {FCVAR_ARCHIVE})
	zclib.Convar.Create("zgo2_cl_drawskank", "1", {FCVAR_ARCHIVE})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

else
	zclib.Convar.Create("zgo2_sv_growspeed", "1", {FCVAR_ARCHIVE})
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7
