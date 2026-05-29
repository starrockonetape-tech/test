--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/npc/cl_npc.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:44: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:115: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.NPC = zgo2.NPC or {}
zgo2.NPC.List = zgo2.NPC.List or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

/*
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	Players can buy bongs and sell weed at the npc
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

*/

function zgo2.NPC.Initialize(NPC)

end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zgo2.NPC.Draw(NPC)

	local name = NPC:GetClass() == "zgo2_npc" and zgo2.language[ "Weed Dealer" ] or zgo2.language[ "Export Manager" ]

	zgo2.HUD.Draw(NPC,function()
		local boxSize = zclib.util.GetTextSize(name, zclib.GetFont("zclib_world_font_big")) * 1.2
		draw.RoundedBox(0, -boxSize / 2, -35, boxSize, 70, zclib.colors["black_a100"])
		draw.SimpleText(name, zclib.GetFont("zclib_world_font_big"), 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		zclib.util.DrawOutlinedBox(-boxSize / 2, -35, boxSize, 70, 4, color_white)
	end)
end
