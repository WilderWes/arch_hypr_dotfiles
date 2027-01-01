-- Hyprland config (Lua, Hyprland 0.57+)
--
-- Copy this directory to ~/.config/hypr. Hyprland reloads the file on save.
--
-- https://wiki.hypr.land/configuring/
-- https://wiki.archlinux.org/title/Hyprland

-------------------
---- VARIABLES ----
-------------------

-- Logo key. Use ALT for Alt.
local mod = "SUPER"
-- Your preferred terminal emulator
local term = "ghostty"
-- Your preferred application launcher
local rofi = "rofi -theme Arc-Dark -font 'JetBrains Mono NL 12'"
local menu = rofi .. " -modi drun,run -show drun"

------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
-- Laptop panel (2880x1800). Which outputs are enabled when docked is handled by
-- kanshi (~/.config/kanshi/config).
-- bitdepth/cm/sdr_eotf: 10 bit output, primaries read from EDID, gamma 2.2 for SDR.
hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "0x0",
	scale = "1.66667",
	bitdepth = 10,
	cm = "edid",
	sdr_eotf = "gamma22",
})

-- Any other output: native mode, unscaled
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/
-- Hyprland does not run XDG autostart .desktop files; everything is started here.
hl.on("hyprland.start", function()
	hl.exec_cmd("waybar") -- starts hidden, $mod+Tab toggles it (see ~/.config/waybar/config.jsonc)
	hl.exec_cmd("hypridle") -- lock after 5 min, suspend after 6 (see hypridle.conf)
	hl.exec_cmd("kanshi")
	hl.exec_cmd("gammastep-indicator")
	hl.exec_cmd("1password --silent")
	hl.exec_cmd("dropbox start -i")
	hl.exec_cmd("lxqt-policykit-agent")
	hl.exec_cmd("nm-applet --indicator")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 3,

		-- Border Theme (Tokyo Night)
		col = {
			active_border = "rgb(7aa2f7)",
			inactive_border = "rgb(414868)",
		},

		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 0,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = { enabled = false },
		blur = { enabled = false },
	},

	animations = {
		enabled = false,
	},

	-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/
	-- Dwindle splits by the shape of the parent:
	-- 2nd window opens right, 3rd below it.
	dwindle = {
		preserve_split = true,
		force_split = 2, -- new window always goes right/below, not where the mouse is
	},

	misc = {
		-- Solid Tokyo Night background, no wallpaper daemon needed
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		force_default_wallpaper = 0,
		background_color = "rgb(1a1b26)",
	},

	-- Hide the mouse cursor after 5 seconds
	cursor = {
		inactive_timeout = 5,
	},

	-- X11 apps are not scaled by Hyprland (no blur); each app sets its own UI scale.
	-- See https://wiki.hypr.land/configuring/extra/xwayland/
	xwayland = {
		force_zero_scaling = true,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_options = "ctrl:nocaps",

		follow_mouse = 1,
		accel_profile = "flat",

		touchpad = {
			disable_while_typing = true,
			tap_to_click = true,
			natural_scroll = true,
			middle_button_emulation = true,
		},
	},
})

-- Flat acceleration is for mice only; the touchpad keeps libinput's adaptive curve.
-- Names come from `hyprctl devices`. See https://wiki.hypr.land/configuring/core/devices/
hl.device({
	name = "elan06d4:00-04f3:32b5-touchpad",
	accel_profile = "adaptive",
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

-- See https://wiki.hypr.land/configuring/core/binds/
local function run(cmd)
	return hl.dsp.exec_cmd(cmd)
end

--
-- Basics:
--
-- Start a terminal
hl.bind(mod .. " + Return", run(term))

-- Kill focused window
hl.bind(mod .. " + Q", hl.dsp.window.close())

-- Start your launcher
hl.bind(mod .. " + slash", run(menu))

-- Drag floating windows by holding down $mod and left mouse button.
-- Resize them with right mouse button + $mod.
-- Despite the name, also works for non-floating windows.
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Reload the configuration file (Hyprland also reloads on save) and waybar
hl.bind(mod .. " + SHIFT + C", run("hyprctl reload; pkill -USR2 -x waybar"))

-- Exit Hyprland (logs you out of your Wayland session)
hl.bind(
	mod .. " + SHIFT + E",
	run(
		[[test "$(printf 'No\nYes, exit Hyprland' | ]]
			.. rofi
			.. [[ -dmenu -i -p 'Exit Hyprland?')" = 'Yes, exit Hyprland' && hyprctl dispatch 'hl.dsp.exit()']]
	)
)

-- Show/hide waybar
hl.bind(mod .. " + Tab", run("pkill -USR1 -x waybar"))

--
-- Applications:
--
hl.bind(mod .. " + Escape", run("loginctl lock-session"))
hl.bind(mod .. " + B", run("firefox"))
hl.bind(mod .. " + F", run("ghostty -e yazi"))
hl.bind(mod .. " + P", run("1password"))
hl.bind(mod .. " + D", run("vesktop"))

--
-- Moving around:
--
-- Move your focus around with $mod+[h|j|k|l] or $mod+[left|down|up|right].
-- Move the focused window with the same, but add Shift.
local directions = {
	{ keys = { "H", "Left" }, direction = "left" },
	{ keys = { "J", "Down" }, direction = "down" },
	{ keys = { "K", "Up" }, direction = "up" },
	{ keys = { "L", "Right" }, direction = "right" },
}
for _, d in ipairs(directions) do
	for _, key in ipairs(d.keys) do
		hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = d.direction }))
		hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = d.direction }))
	end
end

--
-- Workspaces:
--
-- Switch to workspace with $mod+[1-0].
-- Move focused window to workspace with $mod+Shift+[1-0], without following it.
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

--
-- Layout stuff:
--
-- Make the current focus fullscreen
hl.bind(mod .. " + M", hl.dsp.window.fullscreen())

-- Toggle the current focus between tiling and floating mode
hl.bind(mod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))

-- Swap focus between the tiling area and the floating area
-- (from https://wiki.hypr.land/configuring/code-snippets/)
hl.bind(mod .. " + space", function()
	local window = hl.get_active_window()
	if not window then
		return
	end
	hl.dispatch(hl.dsp.window.cycle_next({
		floating = not window.floating,
		tiled = window.floating,
	}))
end)

--
-- Scratchpad:
--
-- Hyprland's scratchpad is a "special workspace" that is shown on top of the current one.

-- Move the currently focused window to the scratchpad
hl.bind(mod .. " + SHIFT + minus", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }))

-- Show or hide the scratchpad
hl.bind(mod .. " + minus", hl.dsp.workspace.toggle_special("scratchpad"))

--
-- Resizing windows:
--
-- See https://wiki.hypr.land/configuring/core/binds/submaps/
hl.bind(mod .. " + R", hl.dsp.submap("resize"))

hl.define_submap("resize", function()
	local step = 10
	local function resize(keys, x, y)
		for _, key in ipairs(keys) do
			hl.bind(key, hl.dsp.window.resize({ x = x, y = y, relative = true }), { repeating = true })
		end
	end
	-- left will shrink the window's width, right will grow it
	-- up will shrink the window's height, down will grow it
	resize({ "H", "Left" }, -step, 0)
	resize({ "L", "Right" }, step, 0)
	resize({ "K", "Up" }, 0, -step)
	resize({ "J", "Down" }, 0, step)

	-- Return to default mode
	hl.bind("Return", hl.dsp.submap("reset"))
	hl.bind("Escape", hl.dsp.submap("reset"))
	hl.bind(mod .. " + R", hl.dsp.submap("reset"))
end)

--
-- Utilities:
--
local held = { locked = true, repeating = true } -- also works on the lock screen, repeats while held
local locked = { locked = true }

-- Special keys to adjust volume via PulseAudio (pipewire-pulse)
hl.bind("XF86AudioMute", run("pactl set-sink-mute @DEFAULT_SINK@ toggle"), locked)
hl.bind("XF86AudioLowerVolume", run("pactl set-sink-volume @DEFAULT_SINK@ -2.5%"), held)
hl.bind("XF86AudioRaiseVolume", run("pactl set-sink-volume @DEFAULT_SINK@ +2.5%"), held)
hl.bind("XF86AudioMicMute", run("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), locked)

-- Special keys to control media via playerctl
hl.bind("XF86AudioPlay", run("playerctl play-pause"), locked)
hl.bind("XF86AudioPause", run("playerctl play-pause"), locked)
hl.bind("XF86AudioPrev", run("playerctl previous"), locked)
hl.bind("XF86AudioNext", run("playerctl next"), locked)
hl.bind("XF86AudioStop", run("playerctl stop"), locked)

-- Special keys to adjust brightness via brightnessctl
hl.bind("XF86MonBrightnessDown", run("brightnessctl set 5%-"), held)
hl.bind("XF86MonBrightnessUp", run("brightnessctl set 5%+"), held)

-- Special key to take a screenshot of a selected area to the clipboard
hl.bind("Print", run([[grim -g "$(slurp)" - | wl-copy]]))

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

hl.window_rule({
	name = "vesktop-on-workspace-10",
	match = { class = "^vesktop$" },
	workspace = "10 silent",
})

-- Don't idle while any window is fullscreen (videos, games)
hl.window_rule({
	name = "fullscreen-inhibits-idle",
	match = { class = ".*" },
	idle_inhibit = "fullscreen",
})

-- Ignore maximize requests from all apps
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})
