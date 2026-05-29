--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_fonts.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:88: in main chunk
]]

mLogs.targetFont = mLogs.targetFont or mLogs.config.regularFont or "Roboto Medium"
mLogs.targetFontClear = mLogs.targetFontClear or mLogs.config.clearFont or "Roboto Regular"
mLogs.logFont = "mLogs_logFont"
mLogs.logFontName = mLogs.targetFont
mLogs.logFontSize = 8
mLogs.logFontExtra = mLogs.logFontExtra or {}
mLogs.fonts = {}

function mLogs.createFont(name, data)
	surface.CreateFont(name, data)
	mLogs.fonts[name] = data
end

function mLogs.fontExists(name)
	return mLogs.fonts[name] ~= nil
end

local function mergeFontWithExtras(tab)
	return table.Merge(tab, mLogs.logFontExtra)
end

function mLogs.reloadFonts()
	mLogs.createFont("mLogs_Logo", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(18)
	}))

	mLogs.createFont("mLogs_default", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(12)
	}))

	mLogs.createFont("mLogs_category", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = 24
	}))

	mLogs.createFont("mLogs_hook", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = 18
	}))

	mLogs.createFont("mLogs_logHeader", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = 16
	}))

	mLogs.createFont("mLogs_logButtons", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(10)
	}))

	mLogs.createFont("mLogs_fullLog", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = 16
	}))

	mLogs.createFont("mLogs_cardText", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = 14
	}))

	mLogs.createFont("mLogs_settingTitle", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = 24
	}))

	mLogs.createFont("mLogs_settingDesc", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = 14
	}))

	mLogs.createFont("mLogs_logFont", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(8)
	}))

	mLogs.createFont("mLogs_modal", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = 14
	}))

	mLogs.createFont("mLogs_tiny", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = 13
	}))

	mLogs.createFont("mLogs_smaller", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(8)
	}))

	mLogs.createFont("mLogs_small", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(10)
	}))

	mLogs.createFont("mLogs_large", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(12)
	}))

	mLogs.createFont("mLogs_large_bold", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = ScreenScale(18),
		weight = 600
	}))

	mLogs.createFont("mLogs_clearText", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = ScreenScale(9)
	}))

	mLogs.createFont("mLogs_3d_normal", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = 800
	}))

	mLogs.createFont("mLogs_help", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = ScreenScale(10)
	}))

	mLogs.createFont("mLogs_clearText", mergeFontWithExtras({
		font = mLogs.targetFontClear,
		size = ScreenScale(9)
	}))

	mLogs.createFont("mLogs_positionView", mergeFontWithExtras({
		font = mLogs.targetFont,
		size = 200
	}))
end

function mLogs.setFonts(regular, clear)
	mLogs.targetFont = regular or "Roboto Medium"
	mLogs.targetFontClear = clear or "Roboto Regular"
	mLogs.reloadFonts()
end

function mLogs.setLogFont(font, size)
	font = font or mLogs.logFontName
	size = size or mLogs.logFontSize
	local fontName = "mLogs_" .. font .. "_" .. size

	if (not mLogs.fontExists(fontName)) then
		mLogs.createFont(fontName, mergeFontWithExtras({
			font = font,
			size = ScreenScale(size)
		}))
	end

	mLogs.logFont = fontName
	mLogs.logFontName = font
	mLogs.logFontSize = size
end

function mLogs.getLogFont()
	return mLogs.logFont
end

function mLogs.getLogFontName()
	return mLogs.logFontName
end

function mLogs.getLogFontSize()
	return mLogs.logFontSize
end

hook.Add("mLogs_ConfigLoaded", "mLogs_AddCommands", mLogs.reloadFonts)
hook.Add("mLib_loaded", "mLogs_AddCommands_lib", mLogs.reloadFonts)
mLogs.reloadFonts()