--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/zmlab2/mixer/cl_mixer_vgui.lua
	trace: addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:47: in function 'LoadFiles'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:98: in function 'Initialize'
	addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:162: in function <addons/zeros_methlab2/lua/autorun/zmlab2_load.lua:131>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

if not CLIENT then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

net.Receive("zmlab2_Mixer_OpenInterface", function(len)
    zclib.Debug_Net("zmlab2_Mixer_OpenInterface", len)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

    LocalPlayer().zmlab2_Mixer = net.ReadEntity()

    zmlab2.Interface.Create(600,365,zmlab2.language["SelectMethType"],function(pnl)

        zmlab2.Interface.AddModelList(pnl,zmlab2.config.MethTypes,function(id)
            // IsLocked
            return zmlab2.Mixer.MethTypeCheck(LocalPlayer(),id) == false
        end,
        function(id)
            // IsSelected
            return IsValid(LocalPlayer().zmlab2_Mixer) and LocalPlayer().zmlab2_Mixer:GetMethType() == id
        end,
        function(id)
            // OnClick
            net.Start("zmlab2_Mixer_SetMethType")
            net.WriteEntity(LocalPlayer().zmlab2_Mixer)
            net.WriteUInt(id, 16)
            net.SendToServer()
        end,
        function(raw_data)
            return {model = raw_data.crystal_mdl,render = {FOV = 35},color = raw_data.color} , raw_data.name , zclib.Money.Display(raw_data.price * ( zmlab2.config.NPC.SellRanks[zclib.Player.GetRank(LocalPlayer())] or zmlab2.config.NPC.SellRanks["default"]))
        end)
    end)
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- de36fe693d6bc1cf2a6247f3b2c2da54a609f38a9d0a323873e3358c371907ee
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 66bb3c50f04e66f4742d40f853d8c1a1ea6d03f6af1097f48fd69172f40c300e
