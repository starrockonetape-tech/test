--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/sh_mat_blacklist.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:15: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

local blacklist = {
	["models/wireframe"] = 18,
	["models/shadertest/shader4"] = 18,
	["models/shadertest/shader3"] = 18,
	["models/screenspace"] = 18,
	["models/rendertarget"] = 18,
	["models/props_lab/Tank_Glass001"] = 18,
	["models/props_combine/tprings_globe"] = 18,
	["models/props_combine/stasisshield_sheet"] = 18,
	["models/props_combine/portalball001_sheet"] = 18,
	["models/props_combine/com_shield001a"] = 18,
	["Models/effects/vol_light001"] = 18,
	["Models/effects/splodearc_sheet"] = 18,
	["Models/effects/comball_tape"] = 18,
	["Models/effects/comball_sphere"] = 18,
	["phoenix_storms/wire/pcb_red"] = 18,
	["phoenix_storms/wire/pcb_green"] = 18,
	["phoenix_storms/wire/pcb_blue"] = 18,
	["models/flesh"] = 18,
	["debug/env_cubemap_model"] = 18,
	["models/shadertest/shader5"] = 18,
	["models/shiny"] = 18,
	["models/debug/debugwhite"] = 18,
	["models/props_c17/paper01"] = 18,
	["models/props_pipes/Pipesystem01a_skin3"] = 18,
	["models/XQM/LightLinesRed_tool"] = 18,
	["hunter/myplastic"] = 18,
	["models/props_c17/frostedglass_01a"] = 18,
}

local bitServer = bit.lshift(1, LYGInfra.server)

hook.Add("InitPostEntity", "BlackListMaterialsTool", function()
	local materialOverride = list.GetForEdit("OverrideMaterials")

	for i = #materialOverride, 1, -1 do
		if blacklist[materialOverride[i]] and bit.band(blacklist[materialOverride[i]], bitServer) ~= 0 then
			table.remove(materialOverride, i)
		end
	end
end)
