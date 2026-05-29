--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/rubbermat/cl_rubbermat.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:48: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:80: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

if SERVER then return end
zgw = zgw or {}
zgw.RubberMat = zgw.RubberMat or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

function zgw.RubberMat.Draw(RubberMat)
    if zclib.Convar.Get("zclib_cl_drawui") == 1 and zclib.util.InDistance(LocalPlayer():GetPos(), RubberMat:GetPos(), 300) then
        local gold = RubberMat:GetGold()

        if gold >= (zgw.config.RubberMat.MaxGold * 0.9) then
            local size = 0.1 + 0.1 * math.abs(math.sin(CurTime() * 2))
            cam.Start3D2D(RubberMat:LocalToWorld(Vector(0, 0, 10)), Angle(0, LocalPlayer():EyeAngles().y - 90, 90), size)
                draw.SimpleText("!", zclib.GetFont("zclib_world_font_giant"), 0, 15, zgw.default_colors["red01"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.End3D2D()
        end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

        if gold > 0 and not IsValid(RubberMat:GetParent()) then
            cam.Start3D2D(RubberMat:LocalToWorld(Vector(0, 0, 1.5)), RubberMat:LocalToWorldAngles(Angle(0, 0, 0)), 0.05)
                surface.SetDrawColor(zgw.default_colors["white03"])
                surface.SetMaterial(zgw.default_materials["circle"])
                surface.DrawTexturedRect(-100, -100, 200, 200)
            cam.End3D2D()
        end
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3
