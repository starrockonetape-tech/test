--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_img/lua/entities/lyg_img/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Draw()
    -- self:DrawModel()
    local maxDist = 1000
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    if ply:GetPos():DistToSqr(self:GetPos()) > (maxDist * maxDist) then return end

    local img = self:GetEPLibNWVar("ImageName", nil)
    local w = self:GetEPLibNWVar("Width", 256)
    local h = self:GetEPLibNWVar("Height", 256)

    local colStr = self:GetEPLibNWVar("Color", nil)
    local col = {r=255,g=255,b=255,a=255}
    if colStr then
        local parsed = util.JSONToTable(colStr)
        if parsed then col = parsed end
    end


    local ang = self:GetAngles()
    local pos = self:GetPos() + self:GetUp() * 5
    ang:RotateAroundAxis(self:GetRight(), 0)
    ang:RotateAroundAxis(self:GetUp(), 90)

    cam.Start3D2D(pos, ang, 0.2)
        surface.SetDrawColor(col.r, col.g, col.b, col.a)
        LYGLIB.DrawMaterial(img, -w/2, -h/2, w, h)
    cam.End3D2D()
end
