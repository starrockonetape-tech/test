--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_ship_robbery/lua/entities/lyg_cargo/cl_init.lua
	trace: [C]
]]

include("shared.lua")

surface.CreateFont("SoinsPackage", {
    font = "Gotham Bold",
    size = 20
})

local progressBar = nil
local startTime = 0

net.Receive("UpdateHitCount", function()
    local ent = net.ReadEntity()
    if IsValid(ent) then
        ent.hitCount = net.ReadInt(32)
    end
end)


function ENT:Draw()
    self:DrawModel()

    if self:GetPos():Distance(LocalPlayer():GetPos()) > 200 then
        return
    end

    local pos = self:GetPos() + self:GetUp() * 80
    local ang = LocalPlayer():GetAngles()

    ang:RotateAroundAxis(ang:Forward(), 90)
    ang:RotateAroundAxis(ang:Right(), 90)

    local nick = "Cargaison [Coups : " .. (self.hitCount or 0) .. "/100]"
    local font = "SoinsPackage"

    surface.SetFont(font)
    local _, textHeight = surface.GetTextSize("A")
    local textWidth = surface.GetTextSize(nick)

    local boxWidth = textWidth * 1.2
    local boxHeight = textHeight 

    cam.Start3D2D(pos, ang, 0.2)
        draw.RoundedBoxEx(4, -boxWidth / 2, -15, boxWidth, 30, Color(64, 64, 64, 113), true, true, false, false)
        draw.RoundedBoxEx(8, -boxWidth / 2, 15, boxWidth, 5, Color(255, 140, 8), false, false, true, true)
        draw.SimpleText(nick, font, 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    cam.End3D2D()
end
