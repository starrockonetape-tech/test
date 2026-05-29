--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/util/sh_effects.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:34: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:70: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

zclib.NetEvent.AddDefinition("zgw_Goldwasher_dirt", {
	[1] = {
		type = "entity"
	}
}, function(received)
	local ent = received[1]
	if not IsValid(ent) then return end
	zclib.Effect.ParticleEffectAttach("zgw_dirt_rush", PATTACH_POINT_FOLLOW, ent, 2)
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

zclib.NetEvent.AddDefinition("zgw_Bucket_fill", {
	[1] = {
		type = "entity"
	}
}, function(received)
	local ent = received[1]
	if not IsValid(ent) then return end
	zclib.Effect.ParticleEffectAttach("zgw_dirt_fill", PATTACH_POINT_FOLLOW, ent, 0)
end)

zclib.NetEvent.AddDefinition("zgw_Goldwasher_fill", {
	[1] = {
		type = "entity"
	}
}, function(received)
	local ent = received[1]
	if not IsValid(ent) then return end
	zclib.Effect.ParticleEffect("zgw_dirt_fill", ent:LocalToWorld(Vector(0, 0, 50)), Angle(0, 0, 0), ent)
	ent:EmitSound("zgw_dirt_loosen")
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

zclib.NetEvent.AddDefinition("zgw_shovel_dirt", {
	[1] = {
		type = "vector"
	}
}, function(received)
	local pos = received[1]
	if pos == nil then return end
	zclib.Effect.ParticleEffect("zgw_dirt_explo", pos, Angle(0, 0, 0), Entity(1))
	zgw.Shovel.CreateStones(pos + Vector(0, 0, 10))
end)
