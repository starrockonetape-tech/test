--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/plant/sh_plant_activity.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:88: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Plant = zgo2.Plant or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

/*

	Updates the players about activity change
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

*/
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

if SERVER then
	util.AddNetworkString("zgo2.Plant.UpdateActivity")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

	function zgo2.Plant.SendActivityList(ply)
		net.Start("zgo2.Plant.UpdateActivity")
		net.WriteUInt(table.Count(zgo2.config.Plants), 32)

		for k, v in pairs(zgo2.config.Plants) do
			net.WriteUInt(k, 10)
			net.WriteUInt(v.Activity or 0, 32)
		end

		net.Send(ply)
	end

	net.Receive("zgo2.Plant.UpdateActivity", function(len,ply)
		zclib.Debug_Net("zgo2.Plant.UpdateActivity", len)
	    if zclib.Player.Timeout(nil,ply) == true then return end
		if not zclib.Player.IsAdmin(ply) then return end
		zgo2.Plant.SendActivityList(ply)
	end)
else
	function zgo2.Plant.RequestActivityList()
		net.Start("zgo2.Plant.UpdateActivity")
		net.SendToServer()
	end

	net.Receive("zgo2.Plant.UpdateActivity", function(len, ply)
		zclib.Debug_Net("zgo2.Plant.UpdateActivity", len)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

		for i = 1, net.ReadUInt(32) do
			zgo2.config.Plants[ net.ReadUInt(10) ].Activity = net.ReadUInt(32) or 0
		end
	end)
end
