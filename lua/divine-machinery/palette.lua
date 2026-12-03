local M = {}

M.light = {
	bg = "#e6e5d2", -- faded paper (from palette cream D7D6B8, lightened)
	fg = "#1f1b1a", -- near-black, warm
	bg_alt = "#d7d6b8", -- palette cream: panels, cursorline, floats
	selection = "#bac2b0", -- palette sage
	selection_fg = "#000000", -- ghostty selection text

	black = "#1f1b1a",
	red = "#92372c", -- palette rust
	green = "#3f6b5e", -- dim sage-teal
	yellow = "#6f5a22", -- dusty ochre
	blue = "#3d4f7a", -- dead-channel CRT blue
	magenta = "#7a3f62",
	cyan = "#2f6b73",
	white = "#6a5a55", -- palette brown, darkened for legibility

	gray = "#827c78", -- palette gray: comments, autosuggest ghost text

	bred = "#b8321f",
	bgreen = "#2a7055",
	byellow = "#84651a",
	bblue = "#3454a8",
	bmagenta = "#94457a",
	bcyan = "#26747e",
	bwhite = "#2b2523",

	diff_add = "#cfd9bf",
	diff_delete = "#e3c6bb",
	diff_change = "#c9d1cc",
}

M.dark = {
	bg = "#1a1716", -- warm near-black
	fg = "#d7d6b8", -- palette cream, now the ink
	bg_alt = "#262120", -- panels, cursorline, floats
	selection = "#3a4538", -- palette sage, darkened
	selection_fg = "#ece9d6",

	black = "#2b2523",
	red = "#d2604d", -- rust, lifted
	green = "#7fb09c", -- sage-teal, lifted
	yellow = "#c9a64e", -- ochre, lifted
	blue = "#8196cf", -- CRT blue, lifted
	magenta = "#c27ba5",
	cyan = "#6fb3bc",
	white = "#b8a9a2", -- palette brown, lightened

	gray = "#8a837e", -- comments, autosuggest ghost text

	bred = "#ef7a67",
	bgreen = "#6fc9a0",
	byellow = "#e3be5f",
	bblue = "#9fb4f0",
	bmagenta = "#dc94c0",
	bcyan = "#85ccd6",
	bwhite = "#ece9d6",

	diff_add = "#2b3a2b",
	diff_delete = "#3f2824",
	diff_change = "#2b3236",
}

for _, p in pairs({ M.light, M.dark }) do
	p.ansi = {
		p.black,
		p.red,
		p.green,
		p.yellow,
		p.blue,
		p.magenta,
		p.cyan,
		p.white,
		p.gray,
		p.bred,
		p.bgreen,
		p.byellow,
		p.bblue,
		p.bmagenta,
		p.bcyan,
		p.bwhite,
	}
end

---@param mode? "light"|"dark"
function M.get(mode)
	return mode == "dark" and M.dark or M.light
end

return M
