--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/entities/gen_armory/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
	self:DrawModel()
end 

local robbingEnt
local lootTime = CurTime()

local maxDist = 120 * 120
local useKey = (input.LookupBinding("+use") or "E"):upper()
local color_white = color_white

hook.Add("HUDPaint", "LYGGMEP::armory", function()
	if not robbingEnt then return end
	local ply = LocalPlayer()
	if ply:isCP() then return end
	local ent = ply:GetEyeTraceNoCursor().Entity
	if not IsValid(ent) or ent:GetClass() ~= "gen_armory" or ply:GetPos():DistToSqr(ent:GetPos()) > maxDist then return end

	local sW, sH = ScrW(), ScrH()
	local x, y = sW * .3, sH * .55
	local w, h = sW * 0.4, sH * 0.02
	local bgX, bgY = x - 10, y - 10
	local bgW, bgH = w + 20, h + 40
	local barX, barY = bgX - 9, bgY
	local barW, barH = 9, bgH

	local percent = math.Clamp((CurTime() - lootTime) / 15, 0, 1)

	draw.RoundedBox(6, bgX, bgY, bgW, bgH, Color(50, 50, 50, 200))
	draw.RoundedBoxEx(6, barX+7, barY, barW-2, barH, LYGUI.Color(orange), true, false, true, false)
	draw.RoundedBox(6, x, y, w, h, Color(255, 255, 255, 50))

	draw.RoundedBox(6, x, y, w * percent, h, LYGUI.Color(orange))

	draw.SimpleText(("Maintenez [%s] pour braquer"):format(useKey), LYGUI.getFont(8), sW / 2, sH * .573, color_white, TEXT_ALIGN_CENTER)
end)


net.Receive("gen_armory", function()
	local ent = net.ReadEntity()
	if not IsValid(ent) then
		robbingEnt = nil
		return
	end

	lootTime = CurTime()
	robbingEnt = ent
end)