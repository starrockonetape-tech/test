--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/aphone/lua/aphone/_libs/_utilities/cl_loadconfigapps.lua
	trace: addons/aphone/lua/autorun/aphone_loader.lua:27: in function 'include_dir'
	addons/aphone/lua/autorun/aphone_loader.lua:36: in function 'include_dir'
	addons/aphone/lua/autorun/aphone_loader.lua:62: in main chunk
]]

hook.Add("aphone_PostLoad", "APhone_LoadConfigLinks", function()
    for k, v in pairs(aphone.Links) do
        local APP = v
        APP.Complete_Detour = true

        function APP:Open()
            gui.OpenURL(self.link)
        end

        aphone.RegisterApp(APP)
    end
end)