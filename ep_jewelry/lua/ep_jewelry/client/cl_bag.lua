--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/ep_jewelry/client/cl_bag.lua
	trace: addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:8: in function 'ClientFile'
	addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:37: in main chunk
]]



hook.Add("PostPlayerDraw", "EPRB:BagsDraw", function(ply)
    local bagCount = ply:GetEPLibNWVar("bags", 0)
    if not bagCount or bagCount == 0 then 
        if IsValid(ply.eprb_bag) then
            ply.eprb_bag:Remove() 
            ply.eprb_bag = nil
        end
        return
    end

    if ply == LocalPlayer() and not ply:ShouldDrawLocalPlayer() then
        if IsValid(ply.eprb_bag) then
            ply.eprb_bag:Remove() 
            ply.eprb_bag = nil
        end
        return
    end

    if LocalPlayer():GetPos():DistToSqr(ply:GetPos()) > 750^2 then 
        if IsValid(ply.eprb_bag) then
            ply.eprb_bag:Remove() 
            ply.eprb_bag = nil
        end
        return
    end

    if not IsValid(ply.eprb_bag) then
        ply.eprb_bag = ClientsideModel("models/jimmytxi/lyg/jewelry_robbery/bag.mdl")
        ply.eprb_bag:SetNoDraw(true)
    end
    
    local boneIndex = ply:LookupBone("ValveBiped.Bip01_Spine2")
    
    if boneIndex then
        local bonePos, boneAng = ply:GetBonePosition(boneIndex)
        
        if bonePos and boneAng then
            local offset = Vector(0, 0, 0)
            local angOffset = Angle(-90, 90, -5)
            
            local pos, ang = LocalToWorld(offset, angOffset, bonePos, boneAng)
            
            ply.eprb_bag:SetPos(pos)
            ply.eprb_bag:SetAngles(ang)
            ply.eprb_bag:SetupBones()
            ply.eprb_bag:DrawModel()
        end
    else
        local pos = ply:GetPos() + ply:GetForward() * -6 + ply:GetUp() * 45
        local ang = ply:GetAngles()
        ang:RotateAroundAxis(ang:Right(), -90)
        
        ply.eprb_bag:SetPos(pos)
        ply.eprb_bag:SetAngles(ang)
        ply.eprb_bag:SetupBones()
        ply.eprb_bag:DrawModel()
    end
end)


local color_hud_bg = Color(39, 39, 39, 200)
local color_hud_header = Color(140, 0, 255)
local color_hud_text = Color(255, 255, 255)
local color_hud_hint = Color(255, 255, 255, 156)

hook.Add("PostDrawHUD", "EPRB:BagHud", function()
	local bagCount = LocalPlayer():GetEPLibNWVar("bags", 0)
	if not bagCount or bagCount <= 0 then return end

	local x = ScrW() / 4
	local y = ScrH() - EPJewelry.ss(70)

	draw.RoundedBox(6, x - EPJewelry.ss(110), y - EPJewelry.ss(5), EPJewelry.ss(220), EPJewelry.ss(55), color_hud_bg)
	draw.RoundedBoxEx(6, x - EPJewelry.ss(110), y - EPJewelry.ss(5), EPJewelry.ss(220), EPJewelry.ss(8), color_hud_header, true, true, false, false)
	draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.bag_carry"):format(bagCount), EPLIB.Fonts.Get(5.5, "Gotham Bold", true), x, y + EPJewelry.ss(18), color_hud_text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	draw.SimpleText(EPLIB.Lang.Get("EPJewelry.ui.bag_drop"), EPLIB.Fonts.Get(6, "Gotham Bold", true), x, y + EPJewelry.ss(36), color_hud_hint, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end)

hook.Add("EntityRemoved", "EPRB:BagCleanup", function(ent)
	if not ent:IsPlayer() then return end
	if IsValid(ent.eprb_bag) then
		ent.eprb_bag:Remove()
		ent.eprb_bag = nil
	end
end)