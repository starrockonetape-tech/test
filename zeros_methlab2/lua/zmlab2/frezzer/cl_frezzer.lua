--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/frezzer/cl_frezzer.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:47: in function 'LoadFiles'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:101: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

if not CLIENT then return end
zmlab2 = zmlab2 or {}
zmlab2.Frezzer = zmlab2.Frezzer or {}


function zmlab2.Frezzer.Initialize(Frezzer)
    Frezzer.Initialize = true
    timer.Simple(1,function()
        if IsValid(Frezzer) then Frezzer.Initialize = false end
    end)
    Frezzer.NextFrezzeSound = 0
    Frezzer.NextFrezzeEffect = 0
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zmlab2.Frezzer.Think(Frezzer)
    if Frezzer.Initialize == true then return end
    if zclib.util.InDistance(LocalPlayer():GetPos(),Frezzer:GetPos(), 1000) then
        local _state = Frezzer:GetProcessState()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e

        if _state == 2 and CurTime() >= Frezzer.NextFrezzeSound then
            zclib.Sound.EmitFromEntity("frezzing_crack", Frezzer)
            Frezzer.NextFrezzeSound = CurTime() + math.random(1,3)
        end

        /*
        if _state == 2 and CurTime() >= Frezzer.NextFrezzeEffect then
            Frezzer.NextFrezzeEffect = CurTime() + 1
            zclib.Effect.ParticleEffect("zmlab2_frozen_gas", Frezzer:LocalToWorld(Vector(17,0,41.5)), Frezzer:GetAngles(), Frezzer)
        end
        */

        if _state ~= Frezzer.LastState then

            if Frezzer.LastState ~= 0 then
                if _state >= 2 then
                    zclib.Animation.Play(Frezzer, "close", 1)
                else
                    zclib.Animation.Play(Frezzer, "open", 1)
                end
            end

            Frezzer.LastState = _state
        end
    else
        Frezzer.LastState = nil
    end
end

function zmlab2.Frezzer.OnRemove(Frezzer)
    Frezzer:StopSound("zmlab2_machine_compressing")
end

function zmlab2.Frezzer.DrawLight(Frezzer)
    if zclib.Convar.Get("zmlab2_cl_vfx_dynamiclight") == 0 then return end
    local dlight = DynamicLight(Frezzer:EntIndex())
    if (dlight) then
        dlight.pos = Frezzer:LocalToWorld(Vector(17,-5,35))
        dlight.r = 126
        dlight.g = 181
        dlight.b = 239
        dlight.brightness = 1
        dlight.style = 0
        dlight.Decay = 1000
        dlight.Size = 128
        dlight.DieTime = CurTime() + 1
    end
end

local ScreenData = {
    pos = Vector(12.3, 10.66, 52.5),
    ang = Angle(0, 180, 90),
    x = 0,
    y = 0,
    w = 160,
    h = 140,
    pages = {
        [0] = function(Frezzer)
            zmlab2.Interface.DrawIngredient(0, 0, 160, 140, zclib.Materials.Get("icon_lox"),1,zclib.GetFont("zmlab2_font02"))
        end,
        [1] = function(Frezzer)
            zmlab2.Interface.DrawButton(0, -35, 150, 60, zmlab2.language["Start"], Frezzer:OnStart(LocalPlayer()))
            zmlab2.Interface.DrawButton(0, 35, 150, 60, zmlab2.language["Drop"], Frezzer:OnDropTray(LocalPlayer()))
        end,
        [2] = function(Frezzer)
            zmlab2.Interface.DrawProgress(zmlab2.config.Frezzer.Time,CurTime() - Frezzer:GetFrezzeStart())
        end
    }
}

function zmlab2.Frezzer.Draw(Frezzer)
    if Frezzer.Initialize == true then return end
    zclib.util.LoopedSound(Frezzer, "zmlab2_machine_compressing", Frezzer:GetProcessState() == 2)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e

    if zclib.util.InDistance(LocalPlayer():GetPos(),Frezzer:GetPos(), 1000) and zclib.Convar.Get("zmlab2_cl_drawui") == 1 then

        zmlab2.Interface.Draw(Frezzer,ScreenData)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- cefe21caade65f1c45fc908ed5197b9ddd05639f38d53489f61b7da0be6c911a

        if Frezzer:GetProcessState() == 2 then
            zmlab2.Frezzer.DrawLight(Frezzer)
        end
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 66bb3c50f04e66f4742d40f853d8c1a1ea6d03f6af1097f48fd69172f40c300e

    // Update the material once it gets drawn
    if Frezzer.LastDraw and CurTime() > (Frezzer.LastDraw + 0.1) then
        if Frezzer:GetProcessState() ~= 2 and Frezzer:GetSequence() ~= Frezzer:LookupSequence("open") then
            Frezzer.LastState = nil
        end
    end

    Frezzer.LastDraw = CurTime()
end
