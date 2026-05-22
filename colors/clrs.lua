-- CLRS colorscheme, ported from the Ghostty CLRS theme palette so the editor
-- matches the terminal. Light background, vivid primaries, high contrast.
-- Palette source: Ghostty.app/Contents/Resources/ghostty/themes/CLRS

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.background = "light"
vim.g.colors_name = "clrs"

local p = {
  black         = "#000000",
  red           = "#f8282a",
  green         = "#328a5d",
  orange        = "#fa701d", -- ANSI "yellow" slot in CLRS is actually orange
  blue          = "#135cd0",
  magenta       = "#9f00bd",
  cyan          = "#33c3c1",
  light_grey    = "#b3b3b3",
  dark_grey     = "#555753",
  bright_red    = "#fb0416",
  bright_green  = "#2cc631",
  yellow        = "#e3bd0e", -- bright yellow — true gold
  bright_blue   = "#1670ff",
  bright_magenta= "#e900b0",
  bright_cyan   = "#3ad5ce",
  off_white     = "#eeeeec",
  fg            = "#262626",
  bg            = "#ffffff",
  cursor        = "#62c6ef",
  cursor_fg     = "#ffffff",
  sel_bg        = "#6fd3fc",
  sel_fg        = "#041730",
}

-- Soft-tinted backgrounds derived from primaries, used for line/cursor/diff
-- highlights so they're visible without overwhelming.
local soft = {
  cursorline = "#f0f5ff",
  visual     = "#cdeefd",
  search     = "#fff3b8",
  diff_add   = "#e6f6ea",
  diff_change= "#eaf0fc",
  diff_delete= "#fde2e2",
  diff_text  = "#cfe0fa",
  comment    = "#7a7a7a",
  gutter     = "#f5f5f5",
}

local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- UI
hl("Normal",         { fg = p.fg, bg = p.bg })
hl("NormalFloat",    { fg = p.fg, bg = soft.gutter })
hl("FloatBorder",    { fg = p.light_grey, bg = soft.gutter })
hl("Cursor",         { fg = p.cursor_fg, bg = p.cursor })
hl("CursorLine",     { bg = soft.cursorline })
hl("CursorColumn",   { bg = soft.cursorline })
hl("CursorLineNr",   { fg = p.fg, bold = true })
hl("LineNr",         { fg = p.light_grey })
hl("SignColumn",     { bg = p.bg })
hl("ColorColumn",    { bg = soft.gutter })
hl("VertSplit",      { fg = p.light_grey })
hl("WinSeparator",   { fg = p.light_grey })
hl("Folded",         { fg = soft.comment, bg = soft.gutter })
hl("FoldColumn",     { fg = p.light_grey })
hl("StatusLine",     { fg = p.fg, bg = soft.gutter })
hl("StatusLineNC",   { fg = p.light_grey, bg = soft.gutter })
hl("TabLine",        { fg = p.light_grey, bg = soft.gutter })
hl("TabLineSel",     { fg = p.fg, bg = p.bg, bold = true })
hl("TabLineFill",    { bg = soft.gutter })
hl("Pmenu",          { fg = p.fg, bg = soft.gutter })
hl("PmenuSel",       { fg = p.bg, bg = p.blue })
hl("PmenuSbar",      { bg = soft.gutter })
hl("PmenuThumb",     { bg = p.light_grey })
hl("Visual",         { bg = soft.visual })
hl("Search",         { bg = soft.search })
hl("IncSearch",      { fg = p.bg, bg = p.orange })
hl("CurSearch",      { fg = p.bg, bg = p.orange, bold = true })
hl("MatchParen",     { fg = p.bg, bg = p.bright_blue, bold = true })
hl("NonText",        { fg = p.light_grey })
hl("Whitespace",     { fg = p.light_grey })
hl("SpecialKey",     { fg = p.light_grey })
hl("Conceal",        { fg = p.light_grey })
hl("Title",          { fg = p.blue, bold = true })
hl("Directory",      { fg = p.blue })
hl("Question",       { fg = p.green })
hl("MoreMsg",        { fg = p.green })
hl("WarningMsg",     { fg = p.orange })
hl("ErrorMsg",       { fg = p.red, bold = true })
hl("ModeMsg",        { fg = p.fg, bold = true })
hl("WildMenu",       { fg = p.bg, bg = p.blue })

-- Syntax (legacy)
hl("Comment",        { fg = soft.comment, italic = true })
hl("Constant",       { fg = p.magenta })
hl("String",         { fg = p.yellow })
hl("Character",      { fg = p.yellow })
hl("Number",         { fg = p.magenta })
hl("Boolean",        { fg = p.magenta })
hl("Float",          { fg = p.magenta })
hl("Identifier",     { fg = p.fg })
hl("Function",       { fg = p.blue, bold = true })
hl("Statement",      { fg = p.red })
hl("Conditional",    { fg = p.red })
hl("Repeat",         { fg = p.red })
hl("Label",          { fg = p.red })
hl("Operator",       { fg = p.cyan })
hl("Keyword",        { fg = p.red })
hl("Exception",      { fg = p.red })
hl("PreProc",        { fg = p.magenta })
hl("Include",        { fg = p.magenta })
hl("Define",         { fg = p.magenta })
hl("Macro",          { fg = p.magenta })
hl("PreCondit",      { fg = p.magenta })
hl("Type",           { fg = p.bright_blue })
hl("StorageClass",   { fg = p.bright_blue })
hl("Structure",      { fg = p.bright_blue })
hl("Typedef",        { fg = p.bright_blue })
hl("Special",        { fg = p.cyan })
hl("SpecialChar",    { fg = p.cyan })
hl("Tag",            { fg = p.blue })
hl("Delimiter",      { fg = p.fg })
hl("SpecialComment", { fg = soft.comment, italic = true, bold = true })
hl("Debug",          { fg = p.orange })
hl("Underlined",     { fg = p.blue, underline = true })
hl("Todo",           { fg = p.bg, bg = p.yellow, bold = true })
hl("Error",          { fg = p.red, bold = true })

-- Diff
hl("DiffAdd",        { bg = soft.diff_add })
hl("DiffChange",     { bg = soft.diff_change })
hl("DiffDelete",     { bg = soft.diff_delete, fg = p.red })
hl("DiffText",       { bg = soft.diff_text, bold = true })

-- Spell
hl("SpellBad",       { sp = p.red, undercurl = true })
hl("SpellCap",       { sp = p.blue, undercurl = true })
hl("SpellRare",      { sp = p.magenta, undercurl = true })
hl("SpellLocal",     { sp = p.cyan, undercurl = true })

-- Diagnostics (LSP)
hl("DiagnosticError", { fg = p.red })
hl("DiagnosticWarn",  { fg = p.orange })
hl("DiagnosticInfo",  { fg = p.blue })
hl("DiagnosticHint",  { fg = p.cyan })
hl("DiagnosticOk",    { fg = p.green })
hl("DiagnosticUnderlineError", { sp = p.red, undercurl = true })
hl("DiagnosticUnderlineWarn",  { sp = p.orange, undercurl = true })
hl("DiagnosticUnderlineInfo",  { sp = p.blue, undercurl = true })
hl("DiagnosticUnderlineHint",  { sp = p.cyan, undercurl = true })

-- LSP references
hl("LspReferenceText",  { bg = soft.cursorline })
hl("LspReferenceRead",  { bg = soft.cursorline })
hl("LspReferenceWrite", { bg = soft.cursorline, bold = true })

-- Treesitter (modern @-groups)
hl("@comment",            { link = "Comment" })
hl("@string",             { link = "String" })
hl("@number",             { link = "Number" })
hl("@boolean",            { link = "Boolean" })
hl("@function",           { link = "Function" })
hl("@function.call",      { fg = p.blue })
hl("@function.builtin",   { fg = p.bright_blue, bold = true })
hl("@method",             { link = "Function" })
hl("@constructor",        { fg = p.bright_blue, bold = true })
hl("@parameter",          { fg = p.fg })
hl("@variable",           { fg = p.fg })
hl("@variable.builtin",   { fg = p.magenta })
hl("@constant",           { fg = p.magenta })
hl("@constant.builtin",   { fg = p.magenta, bold = true })
hl("@keyword",            { link = "Keyword" })
hl("@keyword.return",     { fg = p.red, bold = true })
hl("@keyword.operator",   { fg = p.red })
hl("@operator",           { link = "Operator" })
hl("@type",               { link = "Type" })
hl("@type.builtin",       { fg = p.bright_blue, bold = true })
hl("@property",           { fg = p.fg })
hl("@field",              { fg = p.fg })
hl("@punctuation.delimiter", { fg = p.fg })
hl("@punctuation.bracket",   { fg = p.fg })
hl("@tag",                { fg = p.blue })
hl("@tag.attribute",      { fg = p.cyan })
hl("@tag.delimiter",      { fg = p.light_grey })
hl("@string.escape",      { fg = p.cyan })
hl("@string.special",     { fg = p.cyan })

-- Git signs
hl("GitSignsAdd",    { fg = p.green })
hl("GitSignsChange", { fg = p.blue })
hl("GitSignsDelete", { fg = p.red })

-- Telescope
hl("TelescopeBorder",       { fg = p.light_grey })
hl("TelescopeSelection",    { bg = soft.cursorline, bold = true })
hl("TelescopeMatching",     { fg = p.orange, bold = true })
hl("TelescopePromptPrefix", { fg = p.blue })
