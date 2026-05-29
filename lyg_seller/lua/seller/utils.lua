--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/seller/utils.lua
	trace: addons/lyg_seller/lua/autorun/seller_loader.lua:33: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:49: in main chunk
]]

function SL:RX(x) return ScrW() / (1920/x) end 
function SL:RY(y) return ScrH() / (1080/y) end 

function SL:WriteData(tbl)

    if not istable(tbl) then return end 

    local data = util.Compress(util.TableToJSON(tbl))
    local bytes = #data 

    net.WriteUInt(bytes, 16)
    net.WriteData(data, bytes)

end

function SL:ReadData()

    local bytes = net.ReadUInt(16)
    local data = net.ReadData(bytes)
 
    return util.JSONToTable(util.Decompress(data))

end 