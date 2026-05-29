--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_fpsboost/lua/autorun/client/cl_fpsboost.lua
	trace: [C]
]]

local concommands = {
	["gmod_mcore_test"] = 1,
	["mat_queue_mode"] = -1,
	["cl_threaded_bone_setup"] = 1,
	["cl_threaded_client_leaf_system"] = 1,
	["r_queued_ropes"] = 1,
	["r_threaded_renderables"] = 1,
	["r_threaded_particles"] = 1,
	["r_threaded_client_shadow_manager"] = 1,
	["studio_queue_mode"] = 1,
	["r_fastzreject"] = 1,
	["mat_shadowstate"] = 0,
	["r_shadowmaxrendered"] = 0,
	["r_shadowrendertotexture"] = 0,
	["r_shadows"] = 0,
	["nb_shadow_dist"] = 0,
	-- ["cl_playerspraydisable"] = 1,
	["r_spray_lifetime"] = 0,
	["cl_phys_props_enable"] = 0,
	["cl_phys_props_max"] = 0,
	["props_break_max_pieces"] = 0,
	["r_propsmaxdist"] = 500, 
	["violence_agibs"] = 0,
	["violence_hgibs"] = 0,
	["mat_specular"] = 0,
	["r_drawmodeldecals"] = 0,
	["mat_bumpmap"] = 1,
	["sgm_ignore_warnings"] = 1,

	["cl_cmdrate"] = 16,
	["cl_drawspawneffect"] = 0,
	["cl_drawworldtooltips"] = 0,
	["cl_interp"] = 0.1,
	["cl_interp_ratio"] = 2,
	["cl_showhints"] = 0,
	["cl_updaterate"] = 16,
	-- ["mat_fastnobump"] = 1,
	["mat_fastspecular"] = 1,
	["mat_hdr_level"] = 0,
	["pp_sunbeams"] = 0,
	["r_3dsky"] = 1,
	["r_drawdetailprops"] = 0,
	["r_WaterDrawReflection"] = 1,
	["r_WaterDrawRefraction"] = 1,
	["r_shadowfromworldlights"] = 0,
	["cl_timeout"] = 2000
}

hook.Add("InitPostEntity", "FPSboost", function()
	for k, v in pairs(concommands) do
		RunConsoleCommand(k, v)
	end

--	matproxy.Call = function() end
--	matproxy.Init = function() end
--	matproxy.ShouldOverrideProxy = function() end

	hook.Remove("RenderScene", "RenderStereoscopy")
	hook.Remove("RenderScene", "RenderSuperDoF")
	-- hook.Remove("PreRender", "PreRenderFrameBlend")
	hook.Remove("GUIMousePressed", "SuperDOFMouseDown")
	hook.Remove("GUIMouseReleased", "SuperDOFMouseUp")
	hook.Remove("PreventScreenClicks", "SuperDOFPreventClicks")
	hook.Remove("PostRender", "RenderFrameBlend")
	hook.Remove("PostDrawEffects", "RenderWidgets")
	hook.Remove("Think", "DOFThink")
	hook.Remove("NeedsDepthPass", "NeedsDepthPass_Bokeh")
	hook.Remove("RenderScreenspaceEffects", "RenderBloom")
	hook.Remove("RenderScreenspaceEffects", "RenderBokeh")
	hook.Remove("RenderScreenspaceEffects", "RenderColorModify")
	hook.Remove("RenderScreenspaceEffects", "RenderMaterialOverlay")
	hook.Remove("RenderScreenspaceEffects", "RenderMotionBlur")
	hook.Remove("RenderScreenspaceEffects", "RenderTexturize")
	hook.Remove("RenderScreenspaceEffects", "RenderToyTown")
	hook.Remove("RenderScreenspaceEffects", "RenderSharpen")
	hook.Remove("RenderScreenspaceEffects", "RenderSobel")
	hook.Remove("RenderScreenspaceEffects", "RenderSunbeams")
end)

local meta = FindMetaTable("Player")
local entity = FindMetaTable("Entity")
local getTable = entity.GetTable

function meta:__index(key)
	return meta[key] or entity[key] or getTable(self)[key]
end

local getOwner = entity.GetOwner

function entity:__index(key)
	local val = entity[key]

	if val then
		return entity[key]
	else
		local t = getTable(self)

		return t and t[key] or (key == "Owner" and getOwner(self) or nil)
	end
end

hook.Add("InitPostEntity", "weapon_base_opti", function()
	local weapon_base = weapons.GetStored("weapon_base")

	function weapon_base:TranslateActivity(act)
		return self.ActivityTranslate[act] or -1
	end
end)
