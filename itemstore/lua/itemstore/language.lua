--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/language.lua
	trace: addons/itemstore/lua/itemstore/shared.lua:124: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/itemstore/cl_init.lua:1: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/autorun/itemstore.lua:7: in function 'v'
	lua/includes/modules/hook.lua:102: in function <lua/includes/modules/hook.lua:85>
]]

itemstore.Language = {}

LANGUAGE = {}
include( "languages/" .. itemstore.config.Language .. ".lua" )
if SERVER then AddCSLuaFile( "languages/" .. itemstore.config.Language .. ".lua" ) end
itemstore.Language = LANGUAGE
LANGUAGE = nil

assert( itemstore.Language, "[ItemStore] Language not found" )

function itemstore.Translate( trans, ... )
	return string.format( itemstore.Language[ trans ] or trans, ... )
end