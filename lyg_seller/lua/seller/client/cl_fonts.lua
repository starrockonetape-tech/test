--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_seller/lua/seller/client/cl_fonts.lua
	trace: addons/lyg_seller/lua/autorun/seller_loader.lua:33: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:43: in function 'recursiveLoad'
	addons/lyg_seller/lua/autorun/seller_loader.lua:49: in main chunk
]]

local function createFonts()

    for i=1, 24 do
    
        surface.CreateFont("SL:Roboto"..i, {
            font="Roboto",
            size=ScreenScale(i),
            weight=500,
        })

        surface.CreateFont("SL:Arial"..i, {
            font="Arial",
            size=ScreenScale(i),
            weight=500,
        })

        surface.CreateFont("SL:GothamBold"..i, {
            font="Gotham Bold",
            size=ScreenScale(i),
            weight=500,
        })

    end

end 

createFonts()
hook.Add("OnScreenSizeChanged", "SL:OnScreenSizeChanged", createFonts)