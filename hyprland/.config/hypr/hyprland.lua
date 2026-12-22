local terminal = "foot"
local terminal_flag = " -a "
local file_manager = terminal .. terminal_flag .. "'yazi' ~/.local/share/scripts/yazi-last.sh"
local system_monitor = terminal .. terminal_flag .. "'btop' btop"
local calc = terminal .. terminal_flag .. "'calc' -f 'monospace:size=20' ~/.local/share/scripts/python-sandbox.sh"
local repl = terminal .. terminal_flag .. "'repl' -f 'monospace:size=20' ~/.local/share/scripts/python-sandbox.sh -i"
local fetch = terminal .. terminal_flag .. "'fetch' bash -c 'sleep 0.2 && fastfetch && read'"
local notes = terminal .. " ~/.local/share/scripts/yazi-last.sh yazi-last-note ~/Data/Notes"
local quicknote = terminal .. terminal_flag .. "'quicknote' ~/.local/share/scripts/nvim-quicknote.sh"
local stt = "handy --toggle-transcription"
local theme_picker = "~/.local/bin/tinted-gallery"
local menu = "noctalia msg panel-toggle launcher"
local volumeUp = "noctalia msg volume-up"
local volumeDown = "noctalia msg volume-down"
local volumeMute = "noctalia msg volume-mute"
local brightnessUp = "noctalia msg brightness-up"
local brightnessDown = "noctalia msg brightness-down"
-- local screenshooter = 'grim -g "$(slurp)" - |  flatpak run be.alexandervanhee.gradia'
local screenshooter = "noctalia msg screenshot-region"
local screenshooter_full = "noctalia msg screenshot-fullscreen pick"
local screenlocker = "noctalia msg session lock"
local toggle_vpn = "minohomo --window"
local animationSpeed = 12
local mainMod = "SUPER"

-- Load Tinty colors, with Base16 defaults for missing palette entries.
local function get_colors()
	local palette = {
		background = "0xff181818",
		primary = "0xffdc9656",
		secondary = "0xffab4642",
	}
	local path = package.searchpath("colors", package.path)
	if path then
		for name, value in pairs(dofile(path)) do
			palette[name] = value
		end
	end
	return palette
end
local colors = get_colors()

-- Autostart
hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	hl.exec_cmd("fcitx5 -D")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

-- Env

hl.env("EDITOR", "nvim")
hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
hl.env("GLFW_IM_MODULE", "fcitx")
hl.env("INPUT_METHOD", "fcitx")
hl.env("IMSETTINGS_MODULE", "fcitx")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
--hl.env("GDK_SCALE", "2")
--hl.env("QT_SCALE_FACTOR", "2")
--hl.env("QT_QPA_PLATFORM", "wayland")
--hl.env("QT_FONT_DPI", "192")
--hl.env("XCURSOR_SIZE", "24")
--hl.env("HYPRCURSOR_SIZE", "24")
-- hl.env("https_proxy", "http://127.0.0.1:7897")
-- hl.env("http_proxy", "http://127.0.0.1:7897")
-- hl.env("all_proxy", "socks5://127.0.0.1:7897")
hl.env("XDG_DATA_DIRS", "/var/lib/flatpak/exports/share:/usr/local/share/:/usr/share/:/home/alex/.local/share/icons:/home/alex/.local/share/flatpak/exports/share:/home/alex/.local/share/icons")

-- Look and feel
hl.config({
	general = {
		gaps_in = 7,
		gaps_out = 15,
		border_size = 3,
		col = {
			active_border = { colors = { colors.primary, colors.secondary }, angle = 45 },
			inactive_border = colors.background,
		},
		resize_on_border = false,
		allow_tearing = false,
		layout = "scrolling",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = {
			enabled = false,
			range = 6,
			render_power = 3,
			color = colors.background,
		},

		blur = {
			enabled = false,
			size = 10,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
})

-- Animations
hl.animation({ leaf = "windows", enabled = true, speed = animationSpeed, spring = "default" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = animationSpeed, spring = "default", style = "popin 80%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = animationSpeed, spring = "default", style = "slidevert" })
hl.animation({ leaf = "fade", enabled = false })

-- Layout
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
		focus_fit_method = 1,
		follow_focus = true,
		follow_min_visible = 1.0,
		wrap_focus = false,
		wrap_swapcol = false,
		explicit_column_widths = "0.333, 0.5, 0.667, 1.0",
	},
})

-- Misc
hl.config({
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = false,
	},
})

-- Input
hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = false,
		},
	},
})

-- Xwayland
hl.config({
	xwayland = {
		enabled = true,
		use_nearest_neighbor = false,
		--force_zero_scaling = true
	},
})

-- Monitor
-- hl.monitor({
-- 	output = "eDP-1",
-- 	mode = "2880x1800@60",
-- 	position = "0x0",
-- 	scale = 2,
-- 	bitdepth = 10,
-- 	cm = "wide",
-- })

-- https://forum.hypr.land/t/hdr-in-mpv-has-limited-dynamic-range-when-render-cm-enabled-true/2079
-- https://github.com/hyprwm/Hyprland/issues/9680
hl.config({
	render = {
		cm_enabled = false,
		new_render_scheduling = true,
	},
})

-- Keybindings

-- Programs
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(file_manager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(system_monitor))
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd(calc))
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.exec_cmd(repl))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(quicknote))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd(fetch))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(theme_picker))
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(toggle_vpn))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(screenshooter))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(screenshooter_full))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + XF86TouchpadOff", hl.dsp.exec_cmd(stt))

-- Special
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(screenlocker))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())

-- Layout
hl.bind(mainMod .. " + L", hl.dsp.layout("focus r"))
hl.bind(mainMod .. " + H", hl.dsp.layout("focus l"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + I", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + D", hl.dsp.layout("colresize -conf"))
hl.bind(mainMod .. " + M", function()
	local window = hl.get_active_window()
	local monitor = hl.get_active_monitor()
	if not window or not monitor then
		return
	end
	local column_width = (window.size.x * monitor.scale) / monitor.width
	if column_width > 0.9 then
		hl.dispatch(hl.dsp.layout("colresize 0.5"))
	else
		hl.dispatch(hl.dsp.layout("colresize 1.0"))
	end
end)
hl.bind(mainMod .. " + BracketLeft", hl.dsp.layout("consume_or_expel prev"))
hl.bind(mainMod .. " + BracketRight", hl.dsp.layout("consume_or_expel next"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
-- Toggle focus between floating and tiled windows on the current workspace.
hl.bind(mainMod .. " + Space", function()
	local active = hl.get_active_window()
	local monitor = hl.get_active_monitor()
	local workspace = monitor and (monitor.active_special_workspace or monitor.active_workspace)
	if not workspace then
		return
	end
	local focus_floating = not (active and active.floating)
	local target
	for _, window in ipairs(hl.get_windows({ workspace = workspace, floating = focus_floating, mapped = true })) do
		if window.visible and not window.hidden and window.accepts_input then
			if not target or window.focus_history_id < target.focus_history_id then
				target = window
			end
		end
	end
	if target then
		hl.dispatch(hl.dsp.focus({ window = target }))
	end
end)
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))

-- Workspaces
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end
hl.bind(mainMod .. " + Left", hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.move({ workspace = "-1", follow = false }))
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.move({ workspace = "+1", follow = false }))

-- Monitor
hl.bind(mainMod .. " + Up", hl.dsp.focus({ monitor = "+1" }))
hl.bind(mainMod .. " + Down", hl.dsp.focus({ monitor = "-1" }))
hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.move({ monitor = "+1", follow = false }))
hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.move({ monitor = "-1", follow = false }))

-- Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(volumeUp), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(volumeDown), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(volumeMute), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(brightnessUp), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(brightnessDown), { locked = true, repeating = true })

-- Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Windows

-- Keep subagent Chromium windows in the background, including activation requests.
hl.window_rule({
	name = "chromium-background",
	match = { class = "^(chromium|Chromium|chromium-browser)$" },
	workspace = "10 silent",
	no_initial_focus = true,
})

-- Ignore maximize requests from all apps
local suppressMaximizeRule = hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

-- Fix some dragging issues with XWayland
hl.window_rule({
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

-- Floating windows
local floating_size = 0.7
local floating = {
	{ class = "^chrome-127[.]0[.]0[.]1__-tinty-gallery$" },
	{ class = "be.alexandervanhee.gradia" },
	{ class = "com.gabm.satty" },
	{ class = "yazi" },
	{ class = "btop" },
	{ class = "calc" },
	{ class = "repl" },
	{ class = "quicknote" },
}
for _, match in ipairs(floating) do
	hl.window_rule({
		match = match,
		float = true,
		size = { "monitor_w*" .. floating_size, "monitor_h*" .. floating_size },
	})
	match.float = true
	-- hl.window_rule({
	-- 	match = match,
	-- 	stay_focused = true,
	-- })
end

-- Wechat
hl.window_rule({
	match = { class = "wechat" },
	border_size = 0,
})

-- (Fast)fetch
hl.window_rule({
	match = { class = "fetch" },
	float = true,
	size = { "monitor_w*" .. 0.65, "monitor_h*" .. 0.5 },
})
