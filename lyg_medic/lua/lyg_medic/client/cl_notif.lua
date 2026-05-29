--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_medic/lua/lyg_medic/client/cl_notif.lua
	trace: addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:8: in function 'ClientFile'
	addons/lyg_medic/lua/autorun/loader_ep_lyg_medic.lua:39: in main chunk
]]

local duration = 60
local positions = {}
local interventions = {}

surface.CreateFont("GothamBold_SAMU", {
	font = "Gotham Bold",
	size = 16,
	weight = 700,
})

local function DrawInterventionsList()
	local x = 10
	local y = (ScrH() / 2) - 200
	local borderRadius = 6
	local xPadding = 10
	local yPadding = 7

	if #interventions > 0 then
		local maxWidth = 0

		for _, interventionText in ipairs(interventions) do
			local textWidth, textHeight = surface.GetTextSize("#" .. _ .. " - " .. interventionText)
			maxWidth = math.max(maxWidth, textWidth)
		end

		local width = maxWidth + 2 * xPadding
		local height = #interventions * 20 + 10

		draw.RoundedBox(borderRadius, x, y, width, height, Color(50, 50, 50, 130))
		draw.RoundedBoxEx(borderRadius, x, y, 6, height, Color(15, 187, 255), true, false, true, false)

		for i, interventionText in ipairs(interventions) do
			draw.SimpleText("#" .. i .. " - " .. interventionText, "GothamBold_SAMU", x + xPadding, y + yPadding + (i - 1) * 20, Color(255, 255, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		end
	end
end



hook.Add("HUDPaint", "HUDPaint.LYGSAMUMessage", function()
	if EP.Medic.Config.TEAMGM[team.GetName(LocalPlayer():Team())] then return end
	for i, data in ipairs(positions) do
		local pos = data.pos
		local text = data.inter
		local startTime = data.startTime
		local logo = "medic/urgence.png"

		local elapsedTime = CurTime() - startTime

		if elapsedTime <= duration then
			local dist = math.Round(pos:Distance(LocalPlayer():GetPos()) / 30)
			local tscreen = pos:ToScreen()
			local alpha = math.Clamp(1 - (15 - (dist - 5)) / 15, 0, 1)

			surface.SetDrawColor(255, 255, 255, 255 * alpha)
			surface.SetMaterial(Material(logo))
			surface.DrawTexturedRect(tscreen.x - 32 / 2, tscreen.y - 32 / 2 - 15, 32, 32)

			surface.SetFont("GothamBold_SAMU")
			local textW, textH = surface.GetTextSize(i)
			surface.SetTextColor(255, 255, 255, 182, 255 * alpha)
			surface.SetTextPos(tscreen.x - textW / 2, tscreen.y + 2 / 2)
			surface.DrawText(i)

		else
			table.remove(positions, i)
			table.remove(interventions, i)
		end
	end

	DrawInterventionsList()
end)


net.Receive("LYGSAMUMessage", function()
	if EP.Medic.Config.TEAM[team.GetName(LocalPlayer():Team())] then
		local text = net.ReadString()
		local ang = net.ReadVector()
		table.insert(positions, { pos = ang, startTime = CurTime(),inter = text})
		table.insert(interventions, text)
	end
end)
