--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/zpiz/util/sh_effects.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:30: in function 'LoadFiles'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:67: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d7b037e8bb1c6f49b5758d514d958b70d6633e5d0c024e1fbf174ccacf5f5e08

zclib.NetEvent.AddDefinition("zpiz_customer_sit", {
	[1] = {
		type = "entity"
	}
}, function(received)
	local ent = received[1]
	if not IsValid(ent) then return end
	zclib.Animation.Play(ent, "d1_t03_sit_bed", 1)
end, true)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe

zclib.NetEvent.AddDefinition("zpiz_customer_sit_random", {
	[1] = {
		type = "entity"
	},
	[2] = {
		type = "uiint"
	}
}, function(received)
	local ent = received[1]
	local customerDataID = received[2]
	if customerDataID == nil then return end
	if not IsValid(ent) then return end
	local customerData = zpiz.config.Customers[customerDataID]
	local sitAnim = customerData.SitAnim[math.random(#customerData.SitAnim)]
	zclib.Animation.Play(ent, sitAnim, 1)
end, true)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372

zclib.NetEvent.AddDefinition("zpiz_customer_serv_random", {
	[1] = {
		type = "entity"
	},
	[2] = {
		type = "uiint"
	}
}, function(received)
	local ent = received[1]
	local customerDataID = received[2]
	if customerDataID == nil then return end
	if not IsValid(ent) then return end
	local customerData = zpiz.config.Customers[customerDataID]
	local ServAnim = customerData.ServAnim[math.random(#customerData.ServAnim)]
	zclib.Animation.Play(ent, ServAnim, 1)
end, true)

zclib.NetEvent.AddDefinition("zpiz_oven_open", {
	[1] = {
		type = "entity"
	}
}, function(received)
	local ent = received[1]
	if not IsValid(ent) then return end
	zclib.Animation.Play(ent, "open", 1)
end, true)

zclib.NetEvent.AddDefinition("zpiz_oven_close", {
	[1] = {
		type = "entity"
	}
}, function(received)
	local ent = received[1]
	if not IsValid(ent) then return end
	zclib.Animation.Play(ent, "close", 1)
end, true)

zclib.NetEvent.AddDefinition("zpiz_pizza_bake", {
	[1] = {
		type = "entity"
	}
}, function(received)
	local ent = received[1]
	if not IsValid(ent) then return end
	zclib.Effect.ParticleEffect("zpizmak_oven_main", ent:GetPos(), ent:GetAngles(), ent)
end, true)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d7b037e8bb1c6f49b5758d514d958b70d6633e5d0c024e1fbf174ccacf5f5e08
