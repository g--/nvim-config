-- Lualine theme matching the CLRS colorscheme.
-- Drop-in replacement for the built-in `solarized_light` theme.

local p = {
  fg          = "#262626",
  bg          = "#ffffff",
  soft_bg     = "#f5f5f5",
  light_grey  = "#b3b3b3",
  blue        = "#135cd0",
  bright_blue = "#1670ff",
  green       = "#328a5d",
  yellow      = "#e3bd0e",
  orange      = "#fa701d",
  red         = "#f8282a",
  magenta     = "#9f00bd",
}

local function section(fg, bg, bold)
  return { fg = fg, bg = bg, gui = bold and "bold" or nil }
end

return {
  normal = {
    a = section(p.bg, p.blue, true),
    b = section(p.fg, p.soft_bg),
    c = section(p.fg, p.bg),
  },
  insert = {
    a = section(p.bg, p.green, true),
    b = section(p.fg, p.soft_bg),
    c = section(p.fg, p.bg),
  },
  visual = {
    a = section(p.bg, p.magenta, true),
    b = section(p.fg, p.soft_bg),
    c = section(p.fg, p.bg),
  },
  replace = {
    a = section(p.bg, p.red, true),
    b = section(p.fg, p.soft_bg),
    c = section(p.fg, p.bg),
  },
  command = {
    a = section(p.bg, p.orange, true),
    b = section(p.fg, p.soft_bg),
    c = section(p.fg, p.bg),
  },
  inactive = {
    a = section(p.light_grey, p.soft_bg),
    b = section(p.light_grey, p.soft_bg),
    c = section(p.light_grey, p.soft_bg),
  },
}
