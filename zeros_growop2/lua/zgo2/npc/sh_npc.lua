--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/npc/sh_npc.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:115: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.NPC = zgo2.NPC or {}
zgo2.NPC.List = zgo2.NPC.List or {}

/*
	Check if the player is allowed to buy this bong
*/
function zgo2.NPC.CanBuyBong(ply,id)
	local BongData = zgo2.Bong.GetData(id)
	if not BongData then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	local CanBuy = true

	// Does the player have the correct job to buy this item?
	if BongData.jobs and table.Count(BongData.jobs) > 0 and not BongData.jobs[zclib.Player.GetJob(ply)] then
		CanBuy = false
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

	// Does the player have the correct rank to buy this item?
	if BongData.ranks and table.Count(BongData.ranks) > 0 and not zclib.Player.RankCheck(ply, BongData.ranks) then
		CanBuy = false
	end

	return CanBuy
end

/*
	Checks if the players is customer
*/
function zgo2.NPC.IsCustomer(ply)
	local job = zclib.Player.GetJob(ply)
	local CorrectJob = true
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	if zgo2.config.NPC.jobs and table.Count(zgo2.config.NPC.jobs) > 0 and zgo2.config.NPC.jobs[ job ] ~= true then
		CorrectJob = false
	end

	return CorrectJob
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
