--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/cl_notification.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:23: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

surface.CreateFont( "lyg_notif", {
	font = "Gotham Bold",
	size = 20,
} )

local ScreenPos = ScrH() - 200

local ForegroundColor = Color( 230, 230, 230 )
local BackgroundColor = Color( 29, 29, 29, 113)

local Colors = {}
Colors[ NOTIFY_GENERIC ] = Color( 74, 124, 174)
Colors[ NOTIFY_ERROR ] = Color( 229, 79, 62)
Colors[ NOTIFY_UNDO ] = Color( 86, 164, 216)
Colors[ NOTIFY_HINT ] = Color( 58, 212, 122)
Colors[ NOTIFY_CLEANUP ] = Color( 240, 176, 74)

local LoadingColor = Color( 22, 160, 133 )

local Icons = {}
Icons[ NOTIFY_GENERIC ] = Material( "notifications_lyg/generic.png" )
Icons[ NOTIFY_ERROR ] = Material( "notifications_lyg/error.png" )
Icons[ NOTIFY_UNDO ] = Material( "notifications_lyg/undo.png" )
Icons[ NOTIFY_HINT ] = Material( "notifications_lyg/hint.png" )
Icons[ NOTIFY_CLEANUP ] = Material( "notifications_lyg/cleanup.png" )

local LoadingIcon = Material( "notifications_lyg/loading.png" )

local Notifications = {}

local function DrawNotification( x, y, w, h, text, icon, col, progress )
	draw.RoundedBoxEx( 4, x, y, w, h, BackgroundColor, false, true, false, true )

	if progress then
		draw.RoundedBoxEx( 4, x - 1, y, h + ( w - h ) * progress, h, col, true, false, true, false )
	else
		draw.RoundedBoxEx( 4, x - 1, y, h, h, col, true, false, true, false )
	end

	draw.SimpleText( text, "lyg_notif", x + 32 + 10, y + h / 2, ForegroundColor,
		TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER )

	surface.SetDrawColor( ForegroundColor )
	surface.SetMaterial( icon )

	if progress then
		surface.DrawTexturedRectRotated( x + 16, y + h / 2, 16, 16, -CurTime() * 360 % 360 )
	else
		surface.DrawTexturedRect( x + 8, y + 8, 16, 16 )
	end
end

function notification.AddLegacy( text, type, time )
	surface.SetFont( "lyg_notif" )

	local w = surface.GetTextSize( text ) + 20 + 32
	local h = 32
	local x = ScrW()
	local y = ScreenPos

	table.insert( Notifications, 1, {
		x = x,
		y = y,
		w = w,
		h = h,

		text = text,
		col = Colors[ type ],
		icon = Icons[ type ],
		time = CurTime() + time,

		progress = nil,
	} )
end

function notification.AddProgress( id, text, frac )
	for k, v in ipairs( Notifications ) do
		if v.id == id then
			v.text = text
			v.progress = frac
			
			return
		end
	end

	surface.SetFont( "lyg_notif" )

	local w = surface.GetTextSize( text ) + 20 + 32
	local h = 32
	local x = ScrW()
	local y = ScreenPos

	table.insert( Notifications, 1, {
		x = x,
		y = y,
		w = w,
		h = h,

		id = id,
		text = text,
		col = LoadingColor,
		icon = LoadingIcon,
		time = math.huge,

		progress = math.Clamp( frac or 0, 0, 1 ),
	} )	
end

function notification.Kill( id )
	for k, v in ipairs( Notifications ) do
		if v.id == id then v.time = 0 end
	end
end

hook.Add( "HUDPaint", "DrawNotifications", function()
	for k, v in ipairs( Notifications ) do
		DrawNotification( math.floor( v.x ), math.floor( v.y ), v.w, v.h, v.text, v.icon, v.col, v.progress )

		v.x = Lerp( FrameTime() * 10, v.x, v.time > CurTime() and ScrW() - v.w - 10 or ScrW() + 1 )
		v.y = Lerp( FrameTime() * 10, v.y, ScreenPos - ( k - 1 ) * ( v.h + 5 ) )
	end

	for k, v in ipairs( Notifications ) do
		if v.x >= ScrW() and v.time < CurTime() then
			table.remove( Notifications, k )
		end
	end
end )
