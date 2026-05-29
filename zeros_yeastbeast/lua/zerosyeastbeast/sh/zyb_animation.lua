--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/zerosyeastbeast/sh/zyb_animation.lua
	trace: addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:34: in function 'LoadFile'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:43: in function 'LoadAllFiles'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:61: in function 'Initialize'
	addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:82: in function <addons/zeros_yeastbeast/lua/autorun/zyb_load.lua:81>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

zyb = zyb or {}
zyb.f = zyb.f or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

if SERVER then
    util.AddNetworkString("zyb_baseanim_AnimEvent_net")

    function zyb.f.PlayAnimation(ent, anim, speed)
        //ent:ServerAnim(anim, speed)
        local animInfo = {}
        animInfo.anim = anim
        animInfo.speed = speed
        animInfo.ent = ent
        net.Start("zyb_baseanim_AnimEvent_net")
        net.WriteTable(animInfo)
        net.Broadcast()
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

if CLIENT then
    net.Receive("zyb_baseanim_AnimEvent_net", function(len, ply)
        local animInfo = net.ReadTable()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 80c85496b94ade228d7f4fe1ff854926b332c8f91b045e7029515f4760873b04

        if animInfo and IsValid(animInfo.ent) and animInfo.anim and animInfo.speed then
            zyb.f.PlayClientAnimation(animInfo.ent,animInfo.anim, animInfo.speed)
        end
    end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    function zyb.f.PlayClientAnimation(ent,anim, speed)
    	local sequence = ent:LookupSequence(anim)
    	ent:SetCycle(0)
    	ent:ResetSequence(sequence)
    	ent:SetPlaybackRate(speed)
    	ent:SetCycle(0)
    end
end
