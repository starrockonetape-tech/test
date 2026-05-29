--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/zfruitslicer/fruitbox/cl_fruitbox.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:47: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:83: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

if (not CLIENT) then return end
zfs = zfs or {}
zfs.Fruitbox = zfs.Fruitbox or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

function zfs.Fruitbox.Draw(Fruitbox)
	if zclib.util.InDistance(LocalPlayer():GetPos(), Fruitbox:GetPos(), zfs.dist_interaction) then
		cam.Start3D2D(Fruitbox:LocalToWorld(Vector(0, 0, 17)), Fruitbox:LocalToWorldAngles(Angle(0, 0, 0)), 0.2)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

			surface.SetDrawColor(color_white)
			surface.SetMaterial(zfs.Fruit.GetIcon(Fruitbox:GetFruitID()))
			surface.DrawTexturedRect(-50, -50, 100, 100)

			draw.SimpleText(zfs.config.FruitBox.Amount, zclib.GetFont("zclib_world_font_big"), 0, 0, color_white, TEXT_ALIGN_CENTER,TEXT_ALIGN_CENTER)
		cam.End3D2D()
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- c89ebb78249de80922d0ecc3e41472634ca86aaeabd4778d0b4090ac042410a7
