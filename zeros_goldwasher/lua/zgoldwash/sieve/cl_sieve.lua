--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/sieve/cl_sieve.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:48: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:76: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

if SERVER then return end
zgw = zgw or {}
zgw.Sieve = zgw.Sieve or {}

function zgw.Sieve.Initialize(swep)
    swep:SetHoldType(swep.HoldType)
    swep.Wait = 1
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

    swep.LastUse = 1
end

function zgw.Sieve.Secondary(swep)
    swep:StopSound("zgw_sieve_looped")
end

function zgw.Sieve.Deploy(swep)
    swep:StopSound("zgw_sieve_looped")
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function zgw.Sieve.Holster(swep)
    swep:StopSound("zgw_sieve_looped")
end

function zgw.Sieve.DrawBar(pos_x, pos_y, w, h, max, cur, color)

    local x, y = pos_x, pos_y
    local bar_width = (w / max) * cur
    draw.RoundedBox(0, x, y, math.Clamp(bar_width, 0, w), h, color)
    draw.SimpleText(cur .. zgw.config.UoM, zclib.GetFont("zclib_font_medium"), x + w / 2, y + h / 2, zgw.default_colors["black03"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

function zgw.Sieve.DrawHUD(swep)
    //draw.SimpleText(swep:GetGoldRatio() .. "%", zclib.GetFont("zclib_font_big"), ScrW()/2,ScrH() * 0.9, zgw.default_colors["white01"], TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    /*
    local pos_x = 960
    local pos_y = 1020
    local width,height = 240,80

    pos_x = pos_x - (width / 2)
    pos_y = pos_y - (height / 2)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

    draw.RoundedBox(0, pos_x * zclib.wM, pos_y * zclib.hM, width * zclib.wM, height * zclib.hM, zgw.default_colors["grey01"])

    zgw.Sieve.DrawBar(pos_x * zclib.wM, pos_y * zclib.hM, width * zclib.wM, height / 2 * zclib.hM, zgw.config.Sieve.MaxDirt, swep:GetDirt(), zgw.default_colors["dirt"])
    zgw.Sieve.DrawBar(pos_x * zclib.wM, (pos_y + height / 2) * zclib.hM, width * zclib.wM, height / 2 * zclib.hM, zgw.config.Sieve.MaxDirt, swep:GetGold(), zgw.default_colors["gold"])

    zclib.util.DrawOutlinedBox(pos_x * zclib.wM, pos_y * zclib.hM, width * zclib.wM, height * zclib.hM, 5, zgw.default_colors["grey01"])
    zclib.util.DrawOutlinedBox(pos_x * zclib.wM, pos_y * zclib.hM, width * zclib.wM, height * zclib.hM, 5, zgw.default_colors["black03"])
    */
end

function zgw.Sieve.Think(swep)
    local vm = swep:GetOwner():GetViewModel()
    if IsValid(vm) then
        local scale = math.Clamp((1.1 / zgw.config.Sieve.MaxDirt) * swep:GetDirt(),0,1.1)
        vm:ManipulateBoneScale( vm:LookupBone( "dirt_scale" ) or 0, Vector(scale,scale,scale) )
    end

    zclib.util.LoopedSound(swep, "zgw_sieve_looped", swep:GetDirt() > 0 and ((swep.Wait + 0.2) > CurTime()) and zgw.Sieve.HasWater(swep))
end

function zgw.Sieve.Reload(swep)
end

function zgw.Sieve.Primary(swep)
    if not IsValid(swep) then return end
    if swep:GetNextPrimaryFire() > CurTime() then return end
    if not IsFirstTimePredicted() then return end

    if CurTime() < (swep.Wait or 1) then
        return
    end
    swep.Wait = CurTime() + 0.9
    swep.LastUse = CurTime()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

    local HasDirt = swep:GetDirt() > 0
    local HasWater = zgw.Sieve.HasWater(swep)

    if HasDirt and HasWater then

        swep:EmitSound("zgw_water_splash")

        if swep.effect and IsValid(swep.effect) then
            swep.effect:StopEmissionAndDestroyImmediately()
            swep.effect = nil
        end

        local vm = swep:GetOwner():GetViewModel()
        local attach = vm:GetAttachment(1)
        if not attach then return end

        local emitter = CreateParticleSystem(vm, "zgw_water_wash", PATTACH_POINT_FOLLOW, 1, Vector(0,0,0))
        if emitter and IsValid(emitter) then
            emitter:StartEmission(true)
            emitter:SetShouldDraw(false)
            swep.effect = emitter
        end

        //zgw.Shovel.CreateStones(attach.Pos + attach.Ang:Up() * 5 + attach.Ang:Right() * 15)
    end

    if IsValid(swep:GetOwner()) then
        swep:GetOwner():SetAnimation(PLAYER_ATTACK1)
    end
end

function zgw.Sieve.PostDrawViewModel(vm,swep,ply)
    if not IsValid(swep) then return end

    if swep.effect && IsValid(swep.effect) then
        swep.effect:Render()
    end
end
