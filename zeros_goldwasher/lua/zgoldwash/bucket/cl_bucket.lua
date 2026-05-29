--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/bucket/cl_bucket.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:48: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:78: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

if SERVER then return end
zgw = zgw or {}
zgw.Bucket = zgw.Bucket or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function zgw.Bucket.Draw(Bucket)
    if zclib.Convar.Get("zclib_cl_drawui") == 1 and zclib.util.InDistance(LocalPlayer():GetPos(), Bucket:GetPos(), 300) then
        cam.Start3D2D(Bucket:LocalToWorld(Vector(0, 0, 30)), Angle(0, LocalPlayer():EyeAngles().y - 90, 90), 0.1)
            draw.RoundedBox(10, -70, -45, 140, 90, zgw.default_colors["black03"])
            draw.SimpleText(Bucket:GetGoldRatio() .. "%", zclib.GetFont("zclib_font_big"), 0, -20, zgw.default_colors["gold"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText(Bucket:GetDirt() .. zgw.config.UoM, zclib.GetFont("zclib_font_big"), 0, 15, zgw.default_colors["dirt"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        cam.End3D2D()
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3
