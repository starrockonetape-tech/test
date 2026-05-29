--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/client/cl_hook.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:8: in function 'ClientFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:37: in main chunk
]]

EPMining.H = ScrH()
EPMining.W = ScrW()
-----------------------------------
-- Desc : hook to make shop in the world
-- Net : 
--       depth : Type (table)
--       skybox : Type (table)
-----------------------------------
hook.Add("PreDrawTranslucentRenderables", "EPMining.shopStencils", function(depth, skybox)
    if skybox or depth then return end
    if not EPMining or not EPMining.Players or not EPMining.Players.Model then return end
    for _, entity in pairs(EPMining.Players.Model) do
        
        if not IsValid(entity) then continue end
        local distance = LocalPlayer():GetPos():DistToSqr(entity:GetPos())
        if distance > 800000 then continue end

        render.ClearStencil()
        render.SetStencilEnable(true)
        render.SetStencilReferenceValue(1)
        render.SetStencilWriteMask(255)
        render.SetStencilTestMask(255)
        render.SetStencilCompareFunction(STENCILCOMPARISONFUNCTION_ALWAYS)
        render.SetStencilPassOperation(STENCILOPERATION_REPLACE)
        render.SuppressEngineLighting(true)

        local angle = entity:GetAngles()
        angle:RotateAroundAxis(angle:Right(), -90)

        cam.Start3D2D(entity:GetPos() - (entity:GetForward() * -0.1), angle, 0.5)
            draw.RoundedBox(0, -220, -120, 205, 250, color_white)
        cam.End3D2D()

        render.OverrideDepthEnable(false, false)
        render.SetStencilCompareFunction(STENCILCOMPARISONFUNCTION_EQUAL)
        render.DepthRange(0, 0.8)

        if IsValid(entity.inside) then
            entity.inside:DrawModel()
        else
            if entity.Initialize then
                entity:Initialize()
            end
        end

        entity:Draw()

        for _, propData in ipairs(EPMining.Config.insideProps) do
            local propPos = entity:GetPos()
                + entity:GetForward() * propData.offset.x
                + entity:GetRight()   * propData.offset.y
                + entity:GetUp()      * propData.offset.z
        
            local propAng = entity:GetAngles()
            propAng:RotateAroundAxis(propAng:Up(), propData.angleOffset.y)
            propAng:RotateAroundAxis(propAng:Right(), propData.angleOffset.r)
            propAng:RotateAroundAxis(propAng:Forward(), propData.angleOffset.p)
        
            local clientProp = ClientsideModel(propData.model, RENDERGROUP_TRANSLUCENT)
            if IsValid(clientProp) then
                clientProp:SetPos(propPos)
                clientProp:SetAngles(propAng)
                clientProp:SetupBones()
        
                if propData.color then
                    render.SetColorModulation(propData.color.r / 255, propData.color.g / 255, propData.color.b / 255)
                else
                    render.SetColorModulation(1, 1, 1)
                end
        
                clientProp:DrawModel()
        
                render.SetColorModulation(1, 1, 1)
        
                clientProp:Remove()
            end
        end
        

        render.SetStencilEnable(false)
        render.DepthRange(0, 1)
        render.ClearStencil()
    end
end)

-----------------------------------
-- Desc : hook to show hud
-----------------------------------
local screenW, screenH = EPMining.W, EPMining.H
local boxWidth, boxHeight = 360, 43
local boxX = screenW - boxWidth - 5
local boxY = screenH - boxHeight - 5
local backgroundColor = Color(39, 39, 39, 238)
local borderColor = Color(255, 255, 255, 200)
local textColor = Color(255, 255, 255, 255)
local orangeColor = Color(255,130,13)
local key = input.GetKeyName(EPMining.Config.OpenInventoryKey)
local stringformat = string.format

hook.Add("HUDPaint", "EPMining:InvHUD", function()
    if team.GetName(LocalPlayer():Team()) ~= EPMining.Config.Job then return end
    draw.RoundedBox(6, boxX, boxY, boxWidth, boxHeight, backgroundColor)
    draw.RoundedBoxEx(6, boxX, boxY, 6, boxHeight, orangeColor, true,false,true,false)
    draw.SimpleText(stringformat(EPLIB.Lang.Get("EPmining.Hud.text"), key), EPLIB.Fonts.Get(8), boxX + boxWidth / 2, boxY + boxHeight / 2, textColor, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end)


hook.Add("OnScreenSizeChanged", "EPMining:SizeChange", function(oldWidth, oldHeight, newWidth, newHeight)
    EPMining.S, EPMining.W = newWidth, newHeight
end)
