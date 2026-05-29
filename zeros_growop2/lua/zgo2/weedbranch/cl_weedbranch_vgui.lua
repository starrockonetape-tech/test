--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/weedbranch/cl_weedbranch_vgui.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:44: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:99: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Weedbranch = zgo2.Weedbranch or {}

net.Receive("zgo2.Weedbranch.OpenClipper", function(len,ply)
    zclib.Debug_Net("zgo2.Weedbranch.OpenClipper", len)

    local Weedbranch = net.ReadEntity()
	zgo2.Weedbranch.Clip(Weedbranch)
end)

function zgo2.Weedbranch.Clip(Weedbranch)

	local GameProgess = 0

	local BGPanel = vgui.Create("DButton")
	BGPanel:Dock(FILL)
	BGPanel:MakePopup()
	BGPanel:SetText("")
	BGPanel.Paint = function(s, w, h)
		zclib.util.DrawBlur(s, 5, 3)
		draw.RoundedBox(5, 0, 0, w, h, zclib.colors["black_a100"])
		if input.IsKeyDown(KEY_ESCAPE) then
			s:Remove()
		end
	end
	BGPanel.DoClick = function(s)
		zclib.vgui.PlaySound("UI/buttonclick.wav")
		s:Remove()
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	local mdl = vgui.Create( "DModelPanel" ,BGPanel)
	mdl:SetModel( "models/zerochain/props_growop2/zgo2_weedstick.mdl" )
	mdl:Dock(FILL)
	function mdl:LayoutEntity( Entity ) return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc

	local sideLight = Color(200,200,200)
	mdl:SetDirectionalLight(BOX_TOP, color_white)
	mdl:SetDirectionalLight(BOX_FRONT, sideLight)
	mdl:SetDirectionalLight(BOX_BACK, sideLight)
	mdl:SetDirectionalLight(BOX_LEFT, sideLight)
	mdl:SetDirectionalLight(BOX_RIGHT, sideLight)

	// Disable normal leafs
	mdl.Entity:SetBodygroup(4,1)

	// Enable shrunk leafs
	mdl.Entity:SetBodygroup(6,1)
	mdl.Entity:SetBodygroup(7,1)
	mdl.Entity:SetBodygroup(8,1)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	// Disable hair
	mdl.Entity:SetBodygroup(3,1)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

	local bgSet = {
		[1] = 6,
		[2] = 7,
		[3] = 8,

		[4] = 0,
		[5] = 1,
		[6] = 2,
	}

	local MouseLeft = false
	function mdl:PerformLayout(w, h)
		mdl:SetWide(h)
		mdl:Center()

		local curMouse = input.IsMouseDown(MOUSE_LEFT)

		if MouseLeft ~= curMouse and vgui.GetHoveredPanel() == self then
			MouseLeft = curMouse

			if MouseLeft then
				zclib.Sound.EmitFromPosition(EyePos(), "zgo2_plant_cut")
				GameProgess = GameProgess + 1
				mdl.Entity:SetBodygroup(bgSet[ GameProgess ], GameProgess > 3 and 1 or 0)

				if GameProgess >= 6 then
					BGPanel:Remove()
					net.Start("zgo2.Weedbranch.FinishClip")
					net.WriteEntity(Weedbranch)
					net.SendToServer()
				end
			end
		end
	end

	local PlantData = zgo2.Plant.GetData(Weedbranch:GetPlantID())
	zgo2.Plant.UpdateMaterial(mdl.Entity,PlantData,nil,true)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	mdl:SetCamPos(Vector(30,0,0))
	mdl.Entity:SetPos(vector_origin)
	mdl:SetLookAt(vector_origin)
end
