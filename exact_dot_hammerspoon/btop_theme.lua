-- Switch the btop theme together with the macOS appearance (light/dark mode)
--
-- btop cannot detect the appearance on its own, so this rewrites the theme options in btop.conf
-- and tells running instances to reload the config (SIGUSR2).

local configPath = os.getenv("HOME") .. "/.config/btop/btop.conf"

local themes = {
	-- The builtin TTY theme draws with the terminal's own 16 colors
	dark = { color_theme = "TTY", theme_background = false },
	light = { color_theme = "whiteout.theme", theme_background = true },
}

local function applyTheme()
	local theme = hs.host.interfaceStyle() == "Dark" and themes.dark or themes.light

	local file = io.open(configPath, "r")
	if not file then
		return
	end
	local content = file:read("*a")
	file:close()

	-- Function replacements, so that "%" in a value is never treated as a capture reference
	local updated = ("\n" .. content)
		:gsub("\ncolor_theme = [^\n]*", function()
			return string.format('\ncolor_theme = "%s"', theme.color_theme)
		end)
		:gsub("\ntheme_background = [^\n]*", function()
			return "\ntheme_background = " .. tostring(theme.theme_background)
		end)
		:sub(2)

	if updated == content then
		return
	end

	file = io.open(configPath, "w")
	if not file then
		return
	end
	file:write(updated)
	file:close()

	hs.execute("/usr/bin/pkill -USR2 -x btop")
end

-- Debounce: the notification can arrive before the new interface style is readable
local pending
BtopThemeWatcher = hs.distributednotifications.new(function()
	if pending then
		pending:stop()
	end
	pending = hs.timer.doAfter(0.5, applyTheme)
end, "AppleInterfaceThemeChangedNotification")
BtopThemeWatcher:start()

-- Sync on load, in case the appearance changed while Hammerspoon was not running
applyTheme()
