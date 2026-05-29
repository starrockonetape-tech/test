--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/zpiz/sign/cl_sign.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:43: in function 'LoadFiles'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:75: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

if SERVER then return end
zpiz = zpiz or {}
zpiz.Sign = zpiz.Sign or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d25e0434a10b5ca6887a8f3f59a0f63953462d8811725a8559c921caeec236a5

function zpiz.Sign.Draw(Sign)
	if zclib.util.InDistance(LocalPlayer():GetPos(), Sign:GetPos(), 500) then
		zpiz.Sign.DrawMainInfo(Sign)
	end
end

function zpiz.Sign.DrawMainInfo(Sign)
	local status
	local sState = Sign:GetSignState()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372

	if (sState) then
		status = zpiz.language.OpenSign_open
	else
		status = zpiz.language.OpenSign_closed
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	cam.Start3D2D(Sign:GetPos(), zclib.HUD.GetLookAngles(), 0.1)
		surface.SetDrawColor(0, 0, 0, 100)
		surface.SetMaterial(zpiz.materials["zpiz_button"])
		surface.DrawTexturedRect(-250, -360, 500, 80)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d25e0434a10b5ca6887a8f3f59a0f63953462d8811725a8559c921caeec236a5

		if (sState) then
			surface.SetDrawColor(0, 0, 0, 100)
			surface.SetMaterial(zpiz.materials["zpiz_button"])
			surface.DrawTexturedRect(-150, -280, 300, 80)
			draw.DrawText(zpiz.language.OpenSign_Revenue .. zclib.Money.Display(Sign:GetSessionEarnings()), zclib.GetFont("zpiz_vgui_font03"), 0, -250, color_white, TEXT_ALIGN_CENTER)
		end

		draw.DrawText(status, zclib.GetFont("zpiz_plate_font02"), 0, -350, color_white, TEXT_ALIGN_CENTER)
	cam.End3D2D()
end
