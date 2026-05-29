--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/voidcases/lua/voidcases/sh_config_currencies.lua
	trace: addons/voidcases/lua/autorun/voidcases_init.lua:62: in function 'Load'
	addons/voidcases/lua/autorun/voidcases_init.lua:125: in function 'LoadAll'
	addons/voidcases/lua/autorun/voidcases_init.lua:137: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	lua/autorun/voidlib_init.lua:82: in main chunk
]]

VoidCases.Config = VoidCases.Config or {}
VoidCases.Currencies = VoidCases.Currencies or {}

function VoidCases.AddCurrency(name, getFunc, addFunc)
    VoidCases.Currencies[name] = {
        getFunc = getFunc,
        addFunc = addFunc,
    }
end

hook.Add("InitPostEntity", "VoidCases.Currencies.LoadAllCurrencies", function ()
    VoidCases.Load(VoidCases.Dir .. "/custom_currencies", true)
end)