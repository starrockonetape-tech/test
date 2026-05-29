--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/sniffer/sh_sniffer.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:134: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Sniffer = zgo2.Sniffer or {}
zgo2.Sniffer.Items = zgo2.Sniffer.Items or {}

local function AddItem(class,data) zgo2.Sniffer.Items[class] = data end

/*

	Zeros GrowOP - 2

*/
AddItem("zgo2_crate", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent.WeedBranches and table.Count(ent.WeedBranches) > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zgo2_doobytable", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetWeedAmount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zgo2_dryline", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent.WeedBranches and table.Count(ent.WeedBranches) > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zgo2_jar", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetWeedAmount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zgo2_baggy", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetWeedAmount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zgo2_joint_ent", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})
AddItem("zgo2_packer", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetWeedAmount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zgo2_plant", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if zgo2.Plant.HarvestReady(ent) then
			return true
		else
			return false
		end
	end
})
AddItem("zgo2_weedblock", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})
AddItem("zgo2_weedbranch", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})

/*
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

	Zeros GrowOP - 1

*/
AddItem("zwf_pot", {
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetSeed() ~= 1 and ent:GetHarvestReady() then
			return true
		else
			return false
		end
	end
})
AddItem("zwf_jar",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetPlantID() ~= 1 then
			return true
		else
			return false
		end
	end
})
AddItem("zwf_pot_hydro",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetSeed() ~= 1 and ent:GetHarvestReady() then
			return true
		else
			return false
		end
	end
})
AddItem("zwf_joint_ent",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})
AddItem("zwf_palette",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetBlockCount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zwf_weedblock",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})
AddItem("zwf_weedstick",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})

/*

	Zeros Methlab - 1

*/
AddItem("zmlab_collectcrate",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetMethAmount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zmlab_meth",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetMethAmount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zmlab_meth_baggy",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetMethAmount() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zmlab_palette",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetMethAmount() > 0 then
			return true
		else
			return false
		end
	end
})

/*

	Zeros Crackermaker

*/
AddItem("zcm_firecracker",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})
AddItem("zcm_box",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetFireworkCount() > 0 then
			return true
		else
			return false
		end
	end
})

/*
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

	Zeros Yeastbeast
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

*/
AddItem("zyb_jar",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetMoonShine() > 0 then
			return true
		else
			return false
		end
	end
})
AddItem("zyb_jarcrate",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		if ent:GetJarCount() > 0 then
			return true
		else
			return false
		end
	end
})


/*

	Zeros Methlab 2

*/
AddItem("zmlab2_item_meth",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf

AddItem("zmlab2_item_crate",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return ent:GetMethAmount() > 0
	end
})

AddItem("zmlab2_item_palette",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})

AddItem("zmlab2_item_methylamine",{
	icon = zclib.Materials.Get("zgo2_icon_illegal"),
	color = Color(233, 48, 48),
	check = function(ent)
		return true
	end
})
