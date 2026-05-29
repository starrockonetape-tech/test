--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/gprotect/lua/g_protect/sh_gprotect_config.lua
	trace: lua/slib/sh_util.lua:30: in function 'loadFile'
	lua/slib/sh_util.lua:50: in function 'loadFolder'
	addons/gprotect/lua/autorun/gprotect_loader.lua:2: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	lua/slib/sh_util.lua:706: in main chunk
	[C]: in function 'include'
	lua/autorun/slib_loader.lua:9: in function 'slibInit'
	lua/autorun/slib_loader.lua:17: in main chunk
]]

gProtect = gProtect or {}
gProtect.config = gProtect.config or {}

gProtect.config.Prefix = "[LYG PROTECT] "

gProtect.config.FrameSize = {x = 720, y = 530}

gProtect.config.SelectedLanguage = "en"

gProtect.config.StorageType = "mysql" -- (sql_local, mysql)

gProtect.config.EnableOwnershipHUD = true

gProtect.config.IgnoreEntitiesHUD = { -- Entities in this list will be ignored by the ray used for the ownership HUD.
	["mg_viewmodel"] = true,
    ["viewmodel"] = true
}

gProtect.config.DisableOwnershipRayDetection = false -- Enable this if you dont have fading doors and such to slightly improve performance.

gProtect.config.DisableBuddySystem = false

gProtect.config.HideToolsInSpawnMenu = true -- Enable this to hide tools and categories if you dont have permission to use them

gProtect.config.Permissions = {
	["gProtect_Settings"] = { -- This is for modifying the values in gProtect
		["owner"] = true,
		["superadmin"] = true
	},
	["gProtect_StaffNotifications"] = { -- These groups will receive notifications from detections
		["owner"] = true,
		["superadmin"] = true
	},
	["gProtect_DashboardAccess"] = { -- These groups will be able to open the gProtect menu
		["owner"] = true,
		["superadmin"] = true
	}
}