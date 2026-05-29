--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/aphone/lua/aphone/_libs/__header/cl_loadapps.lua
	trace: addons/aphone/lua/autorun/aphone_loader.lua:27: in function 'include_dir'
	addons/aphone/lua/autorun/aphone_loader.lua:36: in function 'include_dir'
	addons/aphone/lua/autorun/aphone_loader.lua:62: in main chunk
]]

function aphone.RegisterApp(app)
    if !app or !app.name or !app.icon then
        print("[APhone] Tried to register a app with missing params")
        return
    end

    if type(app.icon) != "Material" then
        app.icon = Material(app.icon, "smooth 1")
    end

    aphone.RegisteredApps[app.name] = app
end