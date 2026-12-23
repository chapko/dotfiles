local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- " -- if you are not using UWSM, make this empty (e.g. "")

-- AZERTY fix: the number-row keys emit symbols (& é " ' ...) without Shift, so
-- binding to the digit characters fails. Bind by physical keycode instead.
-- Digit d -> evdev keycode: 1..9 => 10..18, 0 => 19
local function digitCode(d)
	return "code:" .. (d == 0 and 19 or (9 + d))
end

---------------------------
---- WINDOW MANAGEMENT ----
---------------------------

-- Window manipulation
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("hyprctl kill"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), {
	description = "Window: Close",
})
hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.float({ action = "toggle" }), {
	description = "Window: Toggle Floating",
})
hl.bind(mainMod .. " + D", hl.dsp.window.fullscreen({ mode = 1 }), {
	description = "Window: Toggle Full Size",
})
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(), {
	description = "Window: Toggle Fullscreen",
})
hl.bind(mainMod .. " + Grave", hl.dsp.layout("togglesplit"), {
	description = "Layout: Toggle Split",
})
hl.bind(mainMod .. " + T", hl.dsp.window.pin({ action = "toggle" }), {
	description = "Window: Toggle Pin",
})

-- Change focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind("ALT + Tab", hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd(noctCall .. "window-switcher"))

-- Move active window around workspaces & monitors
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind(mainMod .. " + CONTROL + SHIFT + L", hl.dsp.window.move({ workspace = "m+1" }))
hl.bind(mainMod .. " + CONTROL + SHIFT + H", hl.dsp.window.move({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_up", hl.dsp.window.move({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_down", hl.dsp.window.move({ workspace = "m+1" }))

for i = 1, NUM_WPM do
	local key = i % 10
	hl.bind(mainMod .. " + SHIFT + " .. digitCode(key), hl.dsp.window.move({ workspace = "m~" .. i }))
end

for i = 1, NUM_WPM do
	local key = i % 10
	hl.bind(
		mainMod .. " + SHIFT + ALT + " .. digitCode(key),
		hl.dsp.window.move({ workspace = "m~" .. i, follow = false })
	)
end

-- Move & Resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

-- Zoom
local function zoomfunction(value)
	local zoomvalue = hl.get_config("cursor:zoom_factor")
	if (zoomvalue + value) > 4.0 then
		hl.config({ cursor = { zoom_factor = 4.0 } })
	elseif (zoomvalue + value) < 1.0 then
		hl.config({ cursor = { zoom_factor = 1.0 } })
	else
		hl.config({ cursor = { zoom_factor = zoomvalue + value } })
	end
end
hl.bind(mainMod .. " + Minus", function()
	zoomfunction(-0.5)
end, { repeating = true })
hl.bind(mainMod .. " + Equal", function()
	zoomfunction(0.5)
end, { repeating = true })

--# Zoom with keypad
hl.bind(mainMod .. " + code:82", function()
	zoomfunction(-0.3)
end, { repeating = true })
hl.bind(mainMod .. " + code:86", function()
	zoomfunction(0.3)
end, { repeating = true })

-- Debug
hl.bind(mainMod .. " + Delete", function()
	local w = hl.get_active_window()
	if w == nil then
		return
	end

	hl.notification.create({
		text = require("config.utils").print_window(w),
		timeout = 5000,
	})
end)

------------------
---- LAUNCHER ----
------------------

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(launchPrefix .. "xdg-terminal-exec tmux new"), {
	description = "Launch: Terminal (Tmux)",
})
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(launchPrefix .. "xdg-terminal-exec"), {
	description = "Launch: Terminal",
})
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER), {
	description = "Launch: File Manager (" .. FILE_MANAGER .. ")",
})
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(launchPrefix .. CALCULATOR), {
	description = "Launch: Calculator (" .. CALCULATOR .. ")",
})
hl.bind("XF86Calculator", hl.dsp.exec_cmd(launchPrefix .. CALCULATOR), {
	description = "Launch: Calculator (" .. CALCULATOR .. ")",
})
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(launchPrefix .. BROWSER), {
	description = "Launch: Browser (" .. BROWSER .. ")",
})
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop"), {
	description = "Launch: Task Manager (btop)",
})
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(noctCall .. "settings-toggle"), {
	description = "Noctalia: Settings",
})
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"), {
	description = "Noctalia: Control Center",
})
hl.bind("ALT + Space", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"), {
	description = "Launcher",
})
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"), {
	description = "Emoji Picker",
})
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.exec_cmd(noctCall .. "session lock"), {
	description = "Lock Session",
})
hl.bind(mainMod .. " + ALT + C", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"), {
	description = "Toggle Session Panel",
})
hl.bind("CONTROL + SHIFT + Space", hl.dsp.exec_cmd(launchPrefix .. "1password"), {
	description = "Launch: 1Password",
})

---------------------------
---- HARDWARE CONTROLS ----
---------------------------

-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(noctCall .. "mic-mute"), { locked = true })

-- Media
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(noctCall .. "media next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true })

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(noctCall .. "brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true })

-------------------
---- UTILITIES ----
-------------------

-- Screen Capture
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprpicker -a -n"), {
	description = "Color Picker",
})
hl.bind("Print", hl.dsp.exec_cmd(noctCall .. "screenshot-region"), {
	description = "Screenshot: Region",
})
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"), {
	description = "Screenshot: Fullscreen",
})

-- Theming and Wallpaper
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"), {
	description = "Wallpaper",
})

-- Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"))

-- Notifications
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"))

-------------------------------
---- WORKSPACES & MONITORS ----
-------------------------------

-- Focus on workspace number
for i = 1, NUM_WPM do
	local key = i % 10
	hl.bind(mainMod .. " + " .. digitCode(key), hl.dsp.focus({ workspace = "m~" .. i }))
end

-- Move to adjacent workspaces and next empty on a given monitor
hl.bind(mainMod .. " + CONTROL + Right", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + CONTROL + Left", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + Down", hl.dsp.focus({ workspace = "emptym" }))

-- Scroll through existing workspaces & monitors
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + CONTROL + mouse_up", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + mouse_down", hl.dsp.focus({ workspace = "m+1" }))

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special())

--------------------------
---- KEYBOARD LAYOUTS ----
--------------------------

-- 0 = en, 1 = ru, 2 = by
local function main_layout()
	for _, device in ipairs(hl.get_devices()) do
		if device.type == "keyboard" and device.main then
			return device.active_layout_index
		end
	end
end

local function set_layout(index)
	hl.dispatch(hl.dsp.exec_cmd("hyprctl switchxkblayout all " .. index))
end

-- Win+Space: en <-> ru (from by, goes to en)
hl.bind("SUPER + SPACE", function()
	set_layout(main_layout() == 0 and 1 or 0)
end)

-- Win+Shift+Space: by
hl.bind("SUPER + SHIFT + SPACE", function()
	set_layout(2)
end)
