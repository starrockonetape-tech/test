--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/glorifiedbanking/lua/glorifiedbanking/modules/core/cl_glorifiedbanking_carddesigner.lua
	trace: addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:62: in function 'IncludeFile'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:75: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:81: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:95: in function 'gbIncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:106: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]


GlorifiedBanking.CardDesign = {
    imgur = "Filf1VB",
    namePos = { .042, .73 },
    nameAlign = TEXT_ALIGN_LEFT,
    idPos = { .042, .85 },
    idAlign = TEXT_ALIGN_LEFT
}

net.Receive("GlorifiedBanking.CardDesigner.SendDesignInfo", function()
    GlorifiedBanking.CardDesign = {
        imgur = net.ReadString(),
        idPos = {net.ReadFloat(), net.ReadFloat()},
        idAlign = net.ReadUInt( 2 ),
        namePos = {net.ReadFloat(), net.ReadFloat()},
        nameAlign = net.ReadUInt( 2 )
    }

    GlorifiedBanking.UI.GetImgur(GlorifiedBanking.CardDesign.imgur, function(mat)
        GlorifiedBanking.CardMaterial = mat
    end)
end)

GlorifiedBanking.UI.GetImgur(GlorifiedBanking.CardDesign.imgur, function(mat)
    GlorifiedBanking.CardMaterial = mat
end)
