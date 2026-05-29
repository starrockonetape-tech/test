--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/tent/cl_tent.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:44: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:96: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Tent = zgo2.Tent or {}
zgo2.Tent.List = zgo2.Tent.List or {}

/*
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	Growboxes are used for small scale grow operations

*/
function zgo2.Tent.Initialize(Tent)
	Tent:DrawShadow(false)
	Tent:DestroyShadow()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	timer.Simple(0.2, function()
		if IsValid(Tent) then
			Tent.m_Initialized = true
		end
	end)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

/*
	Draw ui and light stuff
*/
function zgo2.Tent.OnDraw(Tent)
	if not zclib.Convar.GetBool("zclib_cl_drawui") then return end
	if zclib.util.InDistance(Tent:GetPos(), LocalPlayer():GetPos(), 600) == false then return end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zgo2.Tent.OnThink(Tent)
	zgo2.Tent.List[Tent] = true
end
