--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_quest/cl_init.lua
	trace: [C]
]]

include("shared.lua")
LYGComplexe.Players = LYGComplexe.Players or {}
LYGComplexe.Players.receivedMissions = LYGComplexe.Players.receivedMissions or {}
LYGComplexe.Players.missionProgress = LYGComplexe.Players.missionProgress or {}
ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

function ENT:Draw()
    if self:GetPos():DistToSqr(LocalPlayer():GetPos()) > 600 * 600 then return end
    self:DrawModel()

    local ENTPos = self:GetPos() + self:GetUp() * 118 + self:GetForward() * 2 + self:GetRight() * 107
    local ENTAng = self:GetAngles()
    ENTAng:RotateAroundAxis(ENTAng:Up(), 90)
    ENTAng:RotateAroundAxis(ENTAng:Right(), 0)
    ENTAng:RotateAroundAxis(ENTAng:Forward(), 90)
    cam.Start3D2D(ENTPos, ENTAng, 0.1)
        draw.RoundedBox(6, 0, 0, 2140, 1180, Color(255, 123, 0))
        draw.RoundedBox(6, 0, 10, 2140, 1155, Color(48, 48, 48))
        EPLIB.UI.drawRoundedMaterial(35, 40, 150, 150, 6, EPLIB.Materials.Get("line_patern"), EPLIB.Colors.Get("orange"), 150, 150)
        surface.SetMaterial(EPLIB.Materials.Get("peoples"))
        surface.SetDrawColor(color_white)
        surface.DrawTexturedRect(40, 45, 140, 140)
        draw.SimpleText("Vos quêtes", EPLIB.Fonts.Get(23), 220, 60, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Liste des quêtes à réaliser", EPLIB.Fonts.Get(15), 220, 120, Color(255,255,255,162), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        local boxX, boxY = 50, 250
        local boxW, boxH = 2000, 155
        local innerOffsetX = 50
        local innerOffsetY = 80
        local innerW, innerH = 1900, 50
        local gap = 20

        for i, id in ipairs(LYGComplexe.Players.receivedMissions) do
            local mission = LYGComplexe.Config.Missions[id]
            local yTop = boxY + (i - 1) * (boxH + gap)

            draw.RoundedBox(6, boxX, yTop, boxW, boxH, Color(63, 62, 62))
            draw.RoundedBox(6, boxX + innerOffsetX, yTop + innerOffsetY, innerW, innerH, Color(36, 36, 36))

            local progressData = LYGComplexe.Players.missionProgress and LYGComplexe.Players.missionProgress[id]
            local progress = 0
            local completed = false
            local max = 1

            if mission then
            if mission.amount then
                max = mission.amount
            elseif mission.duration then
                max = mission.duration
            else
                max = 1
            end
            end

            if progressData then
            progress = progressData.progress or 0
            completed = progressData.completed or false
            end

            local barW = innerW - 20
            local barH = 30
            local barX = boxX + innerOffsetX + 10
            local barY = yTop + innerOffsetY + innerH - barH - 10
            local percent = completed and 1 or math.Clamp(progress / max, 0, 1)

            draw.RoundedBox(6, barX, barY, barW, barH, Color(80, 80, 80, 200))
            draw.RoundedBox(6, barX, barY, barW * percent, barH, completed and EPLIB.Colors.Get("green") or EPLIB.Colors.Get("orange"))
            if completed then
                draw.SimpleText(string.format("%d / %d", max, max), EPLIB.Fonts.Get(10), barX + barW / 2, barY + barH / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            else
                draw.SimpleText(string.format("%d / %d", progress, max), EPLIB.Fonts.Get(10), barX + barW / 2, barY + barH / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            end
            if mission then
                draw.SimpleText(mission.name, EPLIB.Fonts.Get(14), boxX + innerOffsetX, yTop + 30, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                draw.SimpleText("+"..mission.reward.rs .. " Ressources", EPLIB.Fonts.Get(10), 1950, yTop + 30, EPLIB.Colors.Get("green"), TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
            else
                draw.SimpleText("Quête inconnue", EPLIB.Fonts.Get(14), boxX + innerOffsetX, yTop + 20, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            end
        end

    cam.End3D2D()
end
