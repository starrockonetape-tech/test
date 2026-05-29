--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/client/cl_notification.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:8: in function 'ClientFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:40: in main chunk
]]

local notifications = {}
local notification_duration = 4
local fade_speed = 600
local notification_margin = 10
local font = EPLIB.Fonts.Get(8)

local line_length = 5
local line_margin = 3

-----------------------------------
-- Desc : Function to show a notifiaction 
-- Arg : 
--       text : Type (String)
-----------------------------------

function EPMining.Notification(text)
    surface.SetFont(font)
    local text_width, text_height = surface.GetTextSize(text)
    
    local box_width = text_width + 20
    local box_height = text_height + 20

    local y_position = ScrH() - (#notifications * (box_height + notification_margin)) - 100
    
    table.insert(notifications, {
        text = text,
        start_time = CurTime(),
        x = EPMining.W - box_width - 10, 
        y = y_position,
        width = box_width,
        height = box_height,
        alpha = 255 
    })
end


local function AdjustNotificationPositions()
    for i, notification in ipairs(notifications) do
        notification.y = ScrH() - (i * (notification.height + notification_margin)) - 100
    end
end

-----------------------------------
-- Desc : Hook to draw notifications
-----------------------------------
hook.Add("HUDPaint", "EPMining:DrawNotifications", function()
    for i = #notifications, 1, -1 do
        local notification = notifications[i]
        local elapsed = CurTime() - notification.start_time

        if elapsed > notification_duration then
            notification.alpha = notification.alpha - FrameTime() * fade_speed
        end

        if notification.alpha <= 0 then
            table.remove(notifications, i)
            AdjustNotificationPositions()
        else
            draw.RoundedBox(3, notification.x, notification.y, notification.width, notification.height, Color(0, 0, 0, 129, notification.alpha))
            draw.SimpleText(notification.text, font, notification.x + 10, notification.y + 10, Color(255, 255, 255, notification.alpha), 0, 0)

            surface.SetDrawColor(255, 136, 0, notification.alpha)

            surface.DrawLine(notification.x + line_margin, notification.y + line_margin, notification.x + line_margin + line_length, notification.y + line_margin)
            surface.DrawLine(notification.x + line_margin, notification.y + line_margin, notification.x + line_margin, notification.y + line_margin + line_length)

            surface.DrawLine(notification.x + notification.width - line_margin - line_length, notification.y + line_margin, notification.x + notification.width - line_margin, notification.y + line_margin)
            surface.DrawLine(notification.x + notification.width - line_margin, notification.y + line_margin, notification.x + notification.width - line_margin, notification.y + line_margin + line_length)

            surface.DrawLine(notification.x + line_margin, notification.y + notification.height - line_margin, notification.x + line_margin + line_length, notification.y + notification.height - line_margin)
            surface.DrawLine(notification.x + line_margin, notification.y + notification.height - line_margin, notification.x + line_margin, notification.y + notification.height - line_margin - line_length)

            surface.DrawLine(notification.x + notification.width - line_margin - line_length, notification.y + notification.height - line_margin, notification.x + notification.width - line_margin, notification.y + notification.height - line_margin)
            surface.DrawLine(notification.x + notification.width - line_margin, notification.y + notification.height - line_margin, notification.x + notification.width - line_margin, notification.y + notification.height - line_margin - line_length)


        end
    end
end)
