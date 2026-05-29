--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/itemstore/lua/itemstore/skins/classic.lua
	trace: addons/itemstore/lua/itemstore/cl_gui.lua:1: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/itemstore/cl_init.lua:3: in main chunk
	[C]: in function 'include'
	addons/itemstore/lua/autorun/itemstore.lua:7: in function 'v'
	lua/includes/modules/hook.lua:102: in function <lua/includes/modules/hook.lua:85>
]]

local SKIN = {}

SKIN.GradientUp = Material( "gui/gradient_up" )
SKIN.GradientDown = Material( "gui/gradient_down" )
SKIN.Blur = Material( "pp/blurscreen" )

function SKIN:PaintFrame( panel, w, h )
	self.Blur:SetFloat( "$blur", 2 )
	self.Blur:Recompute()
	render.UpdateScreenEffectTexture()

	local x, y = panel:LocalToScreen( 0, 0 )

	surface.SetDrawColor( 255, 255, 255 )
	surface.SetMaterial( self.Blur )
	surface.DrawTexturedRect( x * -1, y * -1, ScrW(), ScrH() )


	draw.RoundedBox(6, 0, 0, w, h, Color(34,34,34,156))
	draw.DrawText("Inventaire", LYGUI.getFont(7), 10, 5, color_white)

end

function SKIN:PaintButton( panel, w, h )
	surface.SetDrawColor( Color( 200, 200, 200 ) )
	surface.DrawRect( 0, 0, w, h )

	if not panel.Disabled then
		surface.SetMaterial( panel.Depressed and self.GradientUp or self.GradientDown )
		surface.SetDrawColor( panel.Hovered and Color( 240, 240, 240 ) or Color( 230, 230, 230 ) )
		surface.DrawTexturedRect( 0, 0, w, h )
	end

	surface.SetDrawColor( Color( 0, 0, 0, 150 ) )
	surface.DrawOutlinedRect( 0, 0, w, h )
end


function SKIN:PaintTab(panel, w, h)
    local margin = 2

    if panel:IsActive() then
        draw.RoundedBoxEx(6, margin, margin, w - 2 * margin, h - 8 - margin, Color(236, 137, 6, 255), true, true, false, false)

        draw.RoundedBoxEx(6, margin, h - 8 - margin, w - 2 * margin, 3, Color(0, 0, 0, 50), false, false, true, true)
    else
        draw.RoundedBoxEx(6, margin, margin, w - 2 * margin, h - margin, Color(58, 58, 58, 178), true, true, false, false)

    end

	panel:SetTextColor(Color(5,5,5,0))
    if panel:GetText() and panel:GetText() ~= "" then
        surface.SetFont(LYGUI.getFont(5))

        local textColor = panel:IsActive() and Color(255, 255, 255) or Color(200, 200, 200)
        surface.SetTextColor(textColor)
        local textWidth, textHeight = surface.GetTextSize(panel:GetText())
        local textX = (w - textWidth) / 2
        local textY = (h - textHeight) / 2
        surface.SetTextPos(textX, textY)
        surface.DrawText(panel:GetText())
    end
end





function SKIN:PaintPropertySheet( panel, w, h )
	draw.RoundedBox(6, 0, 20, w, h - 20, Color(31,31,31,156))
end

derma.DefineSkin( "itemstore", "Skin for ItemStore", SKIN )
