--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/entities/entity_drone_base/cl_hud.lua
	trace: addons/drones/lua/entities/entity_drone_base/cl_init.lua:7: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-14 03:12
-- Modified: 2020-02-17 02:31

function ENT:DrawHud()
	local offsetX = AVDrones.Config.Hud.OffsetX
	local offsetY = AVDrones.Config.Hud.OffsetY
	surface.SetFont("AVDrones.SmallSmallFont")

	local hudData = self:GetHudData()
	local boxW = AVDrones.Config.Hud.Weight

	local currentY = offsetY

	local healthPercent = self:Health() / self:GetMaxHealth()
	draw.RoundedBox(4, offsetX, currentY, boxW, 40, Color(0, 0, 0, 200))
	draw.RoundedBox(4, offsetX, currentY, boxW * healthPercent, 40, Color(255 * (1 - healthPercent), 255 * healthPercent, 0, 150))

	currentY = offsetY + 45

	if AVDrones.Config.Energy.Enabled then
		local energyPercent = self:GetEnergy() / self:GetMaxEnergy()
		draw.RoundedBox(4, offsetX, currentY, boxW, 40, Color(0, 0, 0, 200))
		draw.RoundedBox(4, offsetX, currentY, boxW * energyPercent, 40, Color(0, 200, 200))

		currentY = currentY + 45
	end

	if hudData and table.Count(hudData) > 0 then

		local _, lineHeight = surface.GetTextSize(hudData[1][1])

		local boxH = (lineHeight + 10) * table.Count(hudData) + 10
		draw.RoundedBox(4, offsetX, currentY, boxW, boxH, Color(0, 0, 0, 220))

		for k, v in pairs(hudData) do
			local varText = v[1]..": "
			local valueText = v[2]
			local varTextW, varTextH = surface.GetTextSize(varText)
			local textW, textH = surface.GetTextSize(varText..valueText)

			surface.SetTextColor(255, 255, 255)

			surface.SetTextPos(offsetX + boxW / 2 - textW / 2, currentY + 10 + (lineHeight + 10) * (k - 1))
			surface.DrawText(varText)

			if v[3] then
				surface.SetTextColor(v[3])
			end

			surface.SetTextPos(offsetX + boxW / 2 - textW / 2 + varTextW, currentY + 10 + (lineHeight + 10) * (k - 1))
			surface.DrawText(valueText)
		end
		currentY = offsetY + boxH * 2 + 60
	end

	local _, droneSignalTextH = surface.GetTextSize("Drone Signal")
	draw.RoundedBox(4, offsetX, currentY, boxW, 40, Color(0, 0, 0, 220))
	AVDrones.ShowSignal(offsetX + (boxW / 2), currentY + 40 / 2)

	currentY = currentY + 45

	draw.DrawText(AVDrones.Lang.PressHelpKey, "AVDrones.SmallSmallFont", offsetX + boxW / 2, currentY, Color(255, 255, 255), TEXT_ALIGN_CENTER)

	if LocalPlayer():KeyDown(IN_SPEED) then
		self:DrawHelp()
	end
end