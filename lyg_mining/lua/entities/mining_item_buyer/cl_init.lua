--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/entities/mining_item_buyer/cl_init.lua
	trace: [C]
]]

include("shared.lua")

EPLIB.Materials.Set("Pickaxe", "materials/ep_mining/img/pickaxe.png")

local lastClickTime = 0
local clickCooldown = 1
local useKey = input.LookupBinding("+use") and input.GetKeyCode(input.LookupBinding("+use")) or nil

local colorBackground = Color(37, 37, 37)
local colorInnerBox = Color(77, 77, 77, 145)
local colorWhite = Color(255, 255, 255)
local colorGreen = EPLIB.Colors.Get("green")
local colorHighlight = Color(65, 241, 118, 136)
local colorOrange = EPLIB.Colors.Get("orange")

local pickaxeMaterial = EPLIB.Materials.Get("Pickaxe")
local titleFont = EPLIB.Fonts.Get(15)
local priceFont = EPLIB.Fonts.Get(12)
local buyText = EPLIB.Lang.Get("EPmining.Pickaxe.Buy")
local pickaxeTitle = EPLIB.Lang.Get("EPmining.Pickaxe.Title")
local pickaxePrice = DarkRP.formatMoney(EPMining.Config.PickaxePrice)

function ENT:Draw()
    self:DrawModel()
    local distance = LocalPlayer():GetPos():DistToSqr(self:GetPos())
    if distance > 800000 then return end

    local ply = LocalPlayer()
    local shootPos = ply:GetShootPos()
    local aimVector = ply:GetAimVector()

    local pos = self:GetPos() + self:GetForward() * 5 + self:GetUp() * 50 + self:GetRight() * -20
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Forward(), 90)
    ang:RotateAroundAxis(ang:Right(), -70)

    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, ang:Up())
    local isCursorActive = false

    if intersectPos then
        local localHitPos = WorldToLocal(intersectPos, angle_zero, pos, ang)
        local cursorX, cursorY = localHitPos.x / 0.05, -localHitPos.y / 0.05
        isCursorActive = (cursorX >= -58 and cursorX <= 190 and cursorY >= 1 and cursorY <= 79)
    end

    cam.Start3D2D(pos, ang, 0.05)
        draw.RoundedBox(15, -135, -310, 400, 500, colorBackground)
        draw.RoundedBox(15, -35, -220, 200, 200, colorInnerBox)

        surface.SetDrawColor(colorWhite)
        surface.SetMaterial(pickaxeMaterial)
        surface.DrawTexturedRect(-35, -220, 200, 200)

        draw.RoundedBoxEx(15, -135, -310, 400, 10, colorOrange, true, true, false, false)
        draw.RoundedBox(6, -35, 100, 200, 60, colorInnerBox)

        draw.SimpleText(pickaxeTitle, titleFont, 65, -260, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText(pickaxePrice, priceFont, 70, 130, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.RoundedBox(12, -58, 1, 248, 78, isCursorActive and colorHighlight or colorGreen)
        draw.SimpleText(buyText, priceFont, 70, 40, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    cam.End3D2D()

    if useKey and isCursorActive and input.IsKeyDown(useKey) and (CurTime() - lastClickTime) > clickCooldown then
        lastClickTime = CurTime()
        net.Start("EPMining.MainNet")
        net.WriteUInt(20, 6)
        net.SendToServer()
    end
end
