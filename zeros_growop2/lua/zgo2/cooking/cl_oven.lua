--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/cooking/cl_oven.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:44: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:138: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Oven = zgo2.Oven or {}
/*
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

	Bakes the dough

*/

function zgo2.Oven.Initialize(Oven)
	zclib.EntityTracker.Add(Oven)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

function zgo2.Oven.Draw(Oven)
	if not LocalPlayer().zgo2_Initialized then return end
	if not zclib.Convar.GetBool("zclib_cl_drawui") then return end
	if zclib.util.InDistance(Oven:GetPos(), LocalPlayer():GetPos(), zgo2.util.RenderDistance_UI) == false then return end

	if Oven:GetIsBaking() and Oven.BakeStart then
		cam.Start3D2D(Oven:LocalToWorld(Vector(0, 9,1.3)), Oven:LocalToWorldAngles(Angle(0, 180, 90)), 0.1)
			zgo2.util.DrawBar(160, 20, zclib.Materials.Get("time"), zclib.colors[ "blue02" ], -20, -55, (1 / zgo2.Edible.GetBakeDuration(Oven:GetEdibleID())) * (CurTime() - Oven.BakeStart))
		cam.End3D2D()
	end
end

function zgo2.Oven.Think(Oven)
	zclib.util.LoopedSound(Oven, "zgo2_oven_loop", Oven:GetIsBaking())
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

	if zclib.util.InDistance(LocalPlayer():GetPos(), Oven:GetPos(), 1000) then
		if Oven:GetIsBaking() then

			if not Oven.BakeStart then Oven.BakeStart = CurTime() end

			local EdibleData = zgo2.Edible.GetData(Oven:GetEdibleID())
			if EdibleData then
				if IsValid(Oven.DummyModel) then
					Oven.DummyModel:SetPos(Oven:LocalToWorld(Vector(1.3,0,7)))
					Oven.DummyModel:SetAngles(Oven:GetAngles())
				else
					Oven.DummyModel = ClientsideModel(EdibleData.edible_model)
					if not IsValid(Oven.DummyModel) then return end
					Oven.DummyModel:Spawn()
					Oven.DummyModel:SetModelScale(0.8)
					Oven.DummyModel:SetSubMaterial(1, "zerochain/props_growop2/mixer/zgo2_dough_diff" )

					local PlantData = zgo2.Plant.GetData(Oven:GetWeedID())
					if PlantData then
						zgo2.Plant.UpdateMaterial(Oven.DummyModel,PlantData,false,true)

						Oven.DummyModel:SetBodygroup(0,1)
						Oven.DummyModel:SetColor(zgo2.Plant.GetColor(Oven:GetWeedID()))
					end
				end
			else
				zgo2.Oven.RemoveDummy(Oven)
			end
		else
			Oven.BakeStart = nil
			zgo2.Oven.RemoveDummy(Oven)
		end
	else
		zgo2.Oven.RemoveDummy(Oven)
	end

	Oven:SetNextClientThink(CurTime())
	return true
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function zgo2.Oven.RemoveDummy(Oven)
	if IsValid(Oven.DummyModel) then
		Oven.DummyModel:Remove()
		Oven.DummyModel = nil
	end
end

function zgo2.Oven.OnRemove(Oven)
	Oven:StopSound("zgo2_oven_loop")
	zgo2.Oven.RemoveDummy(Oven)
end
