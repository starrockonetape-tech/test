--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/weedblock/cl_weedblock.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:44: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:106: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Weedblock = zgo2.Weedblock or {}
zgo2.Weedblock.List = zgo2.Weedblock.List or {}

/*

	Weedblocks can hold more weed then jars
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

*/

function zgo2.Weedblock.Initialize(Weedblock)
	Weedblock:DestroyShadow()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

	timer.Simple(0.5, function()
		if IsValid(Weedblock) then
			Weedblock.m_Initialized = true
		end
	end)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zgo2.Weedblock.Think(Weedblock)
	if zgo2.Plant.UpdateMaterials[ Weedblock ] == nil then
		zgo2.Plant.UpdateMaterials[ Weedblock ] = true
	end
end

function zgo2.Weedblock.Draw(Weedblock)
	if not LocalPlayer().zgo2_Initialized then return end
	if not zclib.Convar.GetBool("zclib_cl_drawui") then return end
	if zclib.util.InDistance(Weedblock:GetPos(), LocalPlayer():GetPos(), zgo2.util.RenderDistance_UI) == false then return end

	if zclib.Entity.GetLookTarget() ~= Weedblock then return end

	local id = Weedblock:GetWeedID()
	if id and id > 0 then
		zgo2.HUD.Draw(Weedblock,function()
			local name = zgo2.Plant.GetName(id)
			local boxSize = zclib.util.GetTextSize(name, zclib.GetFont("zclib_world_font_medium")) * 1.2
			draw.RoundedBox(20, -boxSize/2,-190, boxSize, 130, zclib.colors["black_a200"])
			draw.SimpleText(name, zclib.GetFont("zclib_world_font_medium"), 0, -150, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			draw.SimpleText(zgo2.config.Packer.Capacity .. zgo2.config.UoM, zclib.GetFont("zclib_world_font_medium"), 0, -100, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

			draw.SimpleText("▼", zclib.GetFont("zclib_world_font_large"), 0, -20, zclib.colors["black_a200"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end,0.08)
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

	if Weedblock:GetProgress() <= 0 then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

	if Weedblock.NextSound == nil or CurTime() > Weedblock.NextSound then
		zclib.Sound.EmitFromEntity("zgo2_plant_cut", Weedblock)
		Weedblock.NextSound = CurTime() + math.Rand(0.5,0.7)
	end

	cam.Start2D()
		local pos = Weedblock:GetPos():ToScreen()
		zgo2.util.DrawBar(300, 40, zclib.Materials.Get("zgo2_icon_scissor"), zclib.colors[ "green01" ], pos.x, pos.y, math.Clamp((1 / 100) * Weedblock:GetProgress(), 0, 1))
	cam.End2D()
end
