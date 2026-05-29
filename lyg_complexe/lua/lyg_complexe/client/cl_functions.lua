--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/cl_functions.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:56: in main chunk
]]

function LYGComplexe:HasUpgradeCl(upgradeBit)
    if LYGComplexe.inComplexe == false then return end
    if not LYGComplexe.pData then return end
    if not istable(LYGComplexe.pData) then return end
    if not isnumber(LYGComplexe.pData.upgrade) then return end
    
    return bit.band(LYGComplexe.pData.upgrade, upgradeBit) == upgradeBit
end


function LYGComplexe:GetData(key)
    if LYGComplexe.inComplexe == false then return end
    if not LYGComplexe.pData then return end

    return LYGComplexe.pData.data[key] or 0
end

function scaleSize(size)
    return size * (ScrH() / 1080)
end
