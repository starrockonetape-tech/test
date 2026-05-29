--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/glorifiedbanking/lua/glorifiedbanking/modules/core/cl_glorifiedbanking_playermeta.lua
	trace: addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:62: in function 'IncludeFile'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:75: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:81: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:95: in function 'gbIncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:106: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]


function GlorifiedBanking.GetPlayerBalance()
    return tonumber( LocalPlayer():GetNW2String( "GlorifiedBanking.Balance" ) ) or 0
end

function GlorifiedBanking.CanPlayerAfford( affordAmount )
    local numberedAffordAmount = tonumber( affordAmount )
    if numberedAffordAmount != nil then
        return GlorifiedBanking.GetPlayerBalance( ply ) >= numberedAffordAmount
    end
end

local plyMeta = FindMetaTable( "Player" )
function plyMeta:GetBankBalance()
    return GlorifiedBanking.GetPlayerBalance()
end

function plyMeta:CanAffordBank( affordAmount )
    return GlorifiedBanking.CanPlayerAfford( affordAmount )
end
