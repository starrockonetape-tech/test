--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/glorifiedbanking/lua/glorifiedbanking/libraries/sh_glorifiedbanking_largernetstrings.lua
	trace: addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:51: in function 'IncludeFile'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:75: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:95: in function 'gbIncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:101: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]


if not net.WriteLargeString then
    function net.WriteLargeString( largeString )
        local compressedString = util.Compress( largeString )
        local byteCount = string.len( compressedString )
        net.WriteUInt( byteCount, 16 )
        net.WriteData( compressedString, byteCount )
    end
end

if not net.WriteTableAsString then
    function net.WriteTableAsString( tbl )
        net.WriteLargeString( util.TableToJSON( tbl or {} ) )
    end
end

if not net.ReadLargeString then
    function net.ReadLargeString()
        local byteCount = net.ReadUInt( 16 )
        return util.Decompress( net.ReadData( byteCount ) )
    end
end

if not net.ReadTableAsString then
    function net.ReadTableAsString()
        return util.JSONToTable( net.ReadLargeString() )
    end
end