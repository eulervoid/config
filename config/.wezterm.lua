local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.font = wezterm.font("JetBrainsMono Nerd Font", { weight = "Medium" })
config.font_size = 13.0
config.line_height = 0.96
config.enable_tab_bar = false

config.color_scheme = "Tokyo Night (Gogh)"
config.colors = {
	background = "#111111",
	foreground = "#dddddd",

	ansi = {
		"#32344a",
		"#f7768e",
		"#9ece6a",
		"#e0af68",
		"#7aa2f7",
		"#ad8ee6",
		"#449dab",
		"#787c99",
	},

	brights = {
		"#444b6a",
		"#ff7a93",
		"#61ffca",
		"#ff9e64",
		"#7da6ff",
		"#bb9af7",
		"#0db9d7",
		"#acb0d0",
	}
}

config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}

return config
