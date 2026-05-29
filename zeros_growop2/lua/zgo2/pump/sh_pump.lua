--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/pump/sh_pump.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:103: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Pump = zgo2.Pump or {}
zgo2.Pump.List = zgo2.Pump.List or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

/*

	Pumps move water from watertanks to pots
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

*/
function zgo2.Pump.IsInput(Pump,ent)
	if not IsValid(ent) then return false end
	if string.sub(ent:GetClass(),1,14) == "zgo2_watertank" then return true end
	return false
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

function zgo2.Pump.IsOutput(Pump,ent)
	if not IsValid(ent) then return false end
	if ent:GetClass() == "zgo2_pot" and zgo2.Pot.HasHoseConnection(ent) then return true end
	return false
end
