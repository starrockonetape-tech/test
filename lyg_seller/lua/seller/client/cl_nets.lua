--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/seller/client/cl_nets.lua
	trace: addons/lyg_seller/lua/autorun/seller_loader.lua:33: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:43: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:49: in main chunk
]]

net.Receive("SL:OpenSellerShop", function()

    local seller = net.ReadEntity()
    local shop = SL:ReadData()

    SL:OpenSellerShop(seller, shop)

end)

net.Receive("SL:OpenSellerConfigMenu", function()

    local seller = net.ReadEntity()
    local shop = SL:ReadData()

    SL:OpenSellerConfigMenu(seller, shop)

end)

net.Receive("SL:SendMessage", function()

    local msg = net.ReadString()
    local color = net.ReadColor()

    SL:MakeMessage(msg, color)

end)