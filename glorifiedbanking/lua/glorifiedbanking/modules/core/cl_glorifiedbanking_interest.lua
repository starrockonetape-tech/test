--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/glorifiedbanking/lua/glorifiedbanking/modules/core/cl_glorifiedbanking_interest.lua
	trace: addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:62: in function 'IncludeFile'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:75: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:81: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:95: in function 'gbIncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:106: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]


if not GlorifiedBanking.Config.INTEREST_ENABLED then return end

-- This function is noted properly in sv_glorifiedbanking_interest.lua
function GlorifiedBanking.GetPlayerInterestAmount()
    local customFunc = GlorifiedBanking.Config.INTEREST_AMOUNT_CUSTOMFUNC
    local percentage = GlorifiedBanking.Config.DEFAULT_INTEREST_PERCENTAGE
    if customFunc then
        local customFuncReturn = customFunc( LocalPlayer() )
        if customFuncReturn and customFuncReturn != nil and customFuncReturn != 0 then
            percentage = customFuncReturn
        end
    end
    return math.Round( ( GlorifiedBanking.GetPlayerBalance() / 100 ) * percentage )
end