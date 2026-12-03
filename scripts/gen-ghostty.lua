local palette = dofile("lua/divine-machinery/palette.lua")

local function render(p)
	local lines = {
		"background = " .. p.bg:sub(2),
		"foreground = " .. p.fg:sub(2),
		"cursor-color = " .. p.fg:sub(2),
		"cursor-text = " .. p.bg:sub(2),
		"selection-background = " .. p.selection:sub(2),
		"selection-foreground = " .. p.selection_fg:sub(2),
	}
	for i, c in ipairs(p.ansi) do
		lines[#lines + 1] = ("palette = %d=%s"):format(i - 1, c)
	end
	return table.concat(lines, "\n") .. "\n"
end

local function write(path, p)
	local f = assert(io.open(path, "w"))
	f:write(render(p))
	f:close()
end

write("ghostty/divine-machinery-light", palette.light)
write("ghostty/divine-machinery-dark", palette.dark)
write("ghostty/divine-machinery", palette.light) -- legacy name = light
