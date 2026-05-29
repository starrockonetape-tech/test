--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_market/lua/entities/market_register/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
	self:DrawModel()
end

local robbingEnt
local lootTime = CurTime()

local maxDist = 110 * 110
local useKey = (input.LookupBinding("+use") or "E"):upper()

surface.CreateFont("Infra30", {
	font = "Nunito",
	size = 30,
	weight = 500,
	antialias = true,
})

local white = Color(255, 255, 255, 225)
local border = Color(227, 230, 240, 225)

local blue = Color(78, 115, 223, 225)
local red = Color(231, 74, 59, 225)

local gray100 = Color(248, 249, 252, 225)

local black = Color(0, 0, 0, 225)

hook.Add("HUDPaint", "market_hud", function()
	local ply = LocalPlayer()
	if ply:isCP() then return end

	local sW, sH = ScrW(), ScrH()

	local ent = ply:GetEyeTraceNoCursor().Entity
	if not IsValid(ent) or ent:GetClass() ~= "market_register" or ply:GetPos():DistToSqr(ent:GetPos()) > maxDist then return end

	local lyg_gray = Color(34, 40, 49)
	local lyg_dark = Color(24, 28, 34)
	local lyg_orange = Color(67, 255, 123)
	local lyg_light = Color(238, 238, 238)
	local lyg_border = Color(44, 52, 62)

	local frameHeight = sH / 5
	local w, h = sW / 4, frameHeight
	local headerHeight = math.floor(frameHeight * .2 - 1)

	surface.SetFont("Infra30")
	local _, headerTextHeight = surface.GetTextSize("")
	local headerTextMargin = (headerHeight - headerTextHeight) / 2

	local x, y = sW / 2 - w / 2, sH / 2 + h / 4

	draw.RoundedBox(6, x, y+4, w, h-4, EPLIB.Colors.Get("orange"))
	draw.RoundedBox(0, x+4, y+4, w-8, h-4, lyg_gray)
	EPLIB.UI.drawRoundedMaterial(x+4, y+4, w-8, h-4, 6, EPLIB.Materials.Get("line_big_patern"), Color(71,71,71), w, w)

	draw.SimpleText("Braquage de supérette", EPLIB.Fonts.Get(10), x + w / 2, y + 1 * headerTextMargin + 1 * headerTextHeight, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
	draw.SimpleText(("[%s] pour braquer"):format(useKey), EPLIB.Fonts.Get(7), x + w / 2, y + 5 * headerTextMargin + 2 * headerTextHeight, lyg_light, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
	draw.SimpleText("Statut", EPLIB.Fonts.Get(8), x + w / 2, y + 5 * headerTextMargin + 3 * headerTextHeight, Color(255,255,255,140), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

	local percent = robbingEnt and math.Clamp((CurTime() - lootTime) / 25, 0, 1) or 0

	local barW, barH = sW / 8, 18
	local barX, barY = x + barW / 2, y + 5 * headerTextMargin + 4 * headerTextHeight

	draw.RoundedBox(4, barX, barY, barW, barH, lyg_dark)
	draw.RoundedBox(4, barX, barY, barW * percent, barH, lyg_orange)
end)

net.Receive("market", function()
	local ent = net.ReadEntity()
	if not IsValid(ent) then
		robbingEnt = nil
		return
	end

	lootTime = CurTime()
	robbingEnt = ent
end)
