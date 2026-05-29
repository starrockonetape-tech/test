--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/core/cl_core.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:11: in main chunk
]]

mLogs.MATS = {}
mLogs.config = mLogs.config or {}
mLogs.config.blur = mLogs.config.blur or {}

function mLogs.copy(txt)
	SetClipboardText(txt)
end

function mLogs.getPNG(pngname)
	if not mLogs.MATS[string.lower(pngname)] then
		mLogs.MATS[string.lower(pngname)] = Material(pngname)
	end

	return mLogs.MATS[string.lower(pngname)]
end

function mLogs.drawBlur(panel, w, h)
	local x, y = panel:LocalToScreen(0, 0)
	surface.SetDrawColor(255, 255, 255, 255)
	local blur = mLogs.getPNG("pp/blurscreen")
	surface.SetMaterial(blur)

	for i = 1, 5 do
		blur:SetFloat("$blur", (i / 4) * 4)
		blur:Recompute()
		render.UpdateScreenEffectTexture()
		surface.DrawTexturedRect(-x, -y, ScrW(), ScrH())
	end
end

mLogs.mainFrame = nil

function mLogs.Open()
	if not IsValid(LocalPlayer()) then return end
	if ValidPanel(mLogs.mainFrame) then return end
	local w, h = ScrW(), ScrH()
	mLogs.mainFrame = vgui.Create("mLogs_mainFrame")
	mLogs.mainFrame:SetSize(w * 0.9, h * 0.7)
	mLogs.mainFrame:Center()
	mLogs.mainFrame:MakePopup()
end

net.Receive("mLogs_Open", function()
	local categories, roots = net.ReadString(), net.ReadTable()
	if (not (categories and roots)) then return end
	categories = mLogs.decompress(categories)
	mLogs.categories = categories
	mLogs.config.root = roots
	hook.Run("mLogs_categoriesLoaded", categories)
	mLogs.Open()
end)

if (mLib) then
	mLogs.InteractInterface("def_sync", function() end)
end

mLogs.AddInterface("def_sync", function()
	local data = net.ReadString()
	if not data then return end
	data = mLogs.decompress(data)
	if not data then return end

	for _, v in pairs(data) do
		RunString(v)
	end
end)

function mLogs.easeOutSine(t, b, c, d)
	t = t / d - 1

	return -c * (math.pow(t, 8) - 1) + b
end

function mLogs.easeInOutBack(t, b, c, d, s)
	if not s then
		s = 1.70158
	end

	s = s * 1.525
	t = t / d * 2

	if t < 1 then
		return c / 2 * (t * t * ((s + 1) * t - s)) + b
	else
		t = t - 2

		return c / 2 * (t * t * ((s + 1) * t + s) + 2) + b
	end
end

function mLogs.textWrap(text, font, pxWidth)
	local total = 0
	surface.SetFont(font)
	local spaceSize = surface.GetTextSize(' ')

	text = text:gsub("(%s?[%S]+)", function(word)
		local char = string.sub(word, 1, 1)

		if char == "\n" or char == "\t" then
			total = 0
		end

		local wordlen = surface.GetTextSize(word)
		total = total + wordlen

		if wordlen >= pxWidth then
			local splitWord, splitPoint = charWrap(word, pxWidth - (total - wordlen))
			total = splitPoint

			return splitWord
		elseif total < pxWidth then
			return word
		end

		if char == ' ' then
			total = wordlen - spaceSize

			return '\n' .. string.sub(word, 2)
		end

		total = wordlen

		return '\n' .. word
	end)

	return text
end

function mLogs.FMD(maxWidth, maxHeight, width, height)
	local ratio = 0
	local newHeight, newWidth = width, height

	if width > maxWidth then
		ratio = maxWidth / width
		newWidth = maxWidth
		newHeight = height * ratio
		height = height * ratio
		width = width * ratio
	end

	if height > maxHeight then
		ratio = maxHeight / height
		newHeight = maxHeight
		newWidth = width * ratio
		width = width * ratio
		height = height * ratio
	end

	return newWidth, newHeight
end