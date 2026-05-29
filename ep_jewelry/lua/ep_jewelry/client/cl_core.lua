--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/ep_jewelry/client/cl_core.lua
	trace: addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:8: in function 'ClientFile'
	addons/ep_jewelry/lua/autorun/load_ep_jewelry.lua:35: in main chunk
]]

-----------------------------------
-- Desc : Scale size based on screen resolution (1080p base)
-- Arg : 
--      size : Type (number)
-----------------------------------
function EPJewelry.ss(size)
	return size * (ScrH() / 1080)
end



hook.Add("PreDrawTranslucentRenderables", "EPJewelry:shopStencils", function(depth, skybox)
    if skybox or depth then return end
    if not EPJewelry or not EPJewelry.Stencil or not EPJewelry.Stencil.Model then return end

    for _, entity in pairs(EPJewelry.Stencil.Model) do
        if not IsValid(entity) then continue end
        local distance = LocalPlayer():GetPos():DistToSqr(entity:GetPos())
        if distance > 9000000 then continue end 
 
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
            draw.RoundedBox(0, -60, -30, 120, 55, color_white)
            -- draw.RoundedBox(0, -230, -300, 500, 500, color_white)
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
        
        if entity.jewelryProps then
            for _, prop in pairs(entity.jewelryProps) do
                if IsValid(prop) then
                    render.SuppressEngineLighting(true)
                    prop:DrawModel()
                    render.SuppressEngineLighting(false)
                end
            end
        end
        
        entity:Draw()

        render.SetStencilEnable(false)
        render.DepthRange(0, 1)
        render.ClearStencil()
    end
end)

