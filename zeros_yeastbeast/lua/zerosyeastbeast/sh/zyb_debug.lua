--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/zerosyeastbeast/sh/zyb_debug.lua
	trace: addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:34: in function 'LoadFile'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:43: in function 'LoadAllFiles'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:61: in function 'Initialize'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:82: in function <addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:81>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

zyb = zyb or {}
zyb.f = zyb.f or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

// Used for Debug
function zyb.f.Debug(mgs)
	if (zyb.config.Debug) then
		print("[    DEBUG    ] " .. mgs)
	end
	// 222987847
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

if SERVER then
	concommand.Add("zyb_debug_GetSoldMoonshineJars", function(ply, cmd, args)
		if zyb.f.IsAdmin(ply) then
			PrintTable(aply:zyb_GetMetalBarsSold())
		end
	end)

	concommand.Add("zyb_debug_MashFillEffect", function(ply, cmd, args)
		if zyb.f.IsAdmin(ply) then
			local tr = ply:GetEyeTrace()

			if tr and tr.Hit and IsValid(tr.Entity) and tr.Entity:GetClass() == "zyb_distillery" then
				zyb.f.CreateNetEffect("add_mash", tr.Entity)
			end
		end
	end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b

	concommand.Add("zyb_npc_save", function(ply, cmd, args)
		if zyb.f.IsAdmin(ply) then
			zyb.f.Save_BuyerNPC(ply)
		end
	end)

	concommand.Add("zyb_npc_remove", function(ply, cmd, args)
		if zyb.f.IsAdmin(ply) then
			zyb.f.Remove_BuyerNPC(ply)
		end
	end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b


	concommand.Add("zyb_debug_spawn_jarcrate", function(ply, cmd, args)
		if zyb.f.IsAdmin(ply) then
			local tr = ply:GetEyeTrace()

			if tr and tr.Hit and tr.HitPos then
				local ent = ents.Create("zyb_jarcrate")
				ent:SetAngles(Angle(0, 0, 0))
				ent:SetPos(tr.HitPos + Vector(0, 0, 25))
				ent:Spawn()
				ent:Activate()
				ent:SetJarCount(6)
				//ent:SetJarCount(math.random(1,6))
			end
		end
	end)

	concommand.Add("zyb_debug_spawn_jar", function(ply, cmd, args)
		if zyb.f.IsAdmin(ply) then
			local tr = ply:GetEyeTrace()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c8e057e01593f9363520e635781489050fdd7a0c40f298e1fd04f46a701b6e2

			if tr and tr.Hit and tr.HitPos then
				local ent = ents.Create("zyb_jar")
				ent:SetAngles(Angle(0, 0, 0))
				ent:SetPos(tr.HitPos + Vector(0, 0, 25))
				ent:Spawn()
				ent:Activate()
				ent:SetMoonShine(zyb.config.Jar.MoonshineAmount)
				//ent:SetMoonShine(math.random(1,zyb.config.Jar.MoonshineAmount))
				ent:UpdateVisuals()
			end
		end
	end)
end
