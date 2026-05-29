--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/npc/cl_npc.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:47: in function 'LoadFiles'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:110: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

if not CLIENT then return end
zmlab2 = zmlab2 or {}
zmlab2.NPC = zmlab2.NPC or {}

function zmlab2.NPC.Initialize(NPC)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

end

function zmlab2.NPC.Draw(NPC)
    NPC:DrawModel()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- ba7e3f5f309a94d6b94dbb069546a997f29393d5f6efcfc1acd3010dbcb7008b
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

    if zmlab2 and zclib and zclib.util and zclib.util.InDistance(NPC:GetPos(), LocalPlayer():GetPos(), 500) and zclib.Convar.Get("zmlab2_cl_drawui") == 1 then
        cam.Start3D2D(NPC:LocalToWorld(Vector(0, 0, 80)), Angle(0, LocalPlayer():EyeAngles().y - 90, 90), 0.1)
            draw.RoundedBox(0, -150, -30, 300, 60, zclib.colors["black_a100"])
            draw.SimpleText(zmlab2.config.NPC.Name, zclib.GetFont("zmlab2_font02"), 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            zclib.util.DrawOutlinedBox(-150, -30, 300, 60, 4, color_white)
        cam.End3D2D()
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- ba7e3f5f309a94d6b94dbb069546a997f29393d5f6efcfc1acd3010dbcb7008b
