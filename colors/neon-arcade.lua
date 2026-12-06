-- Neon Arcade: matches Rex's "neon-arcade" dark theme
-- (colors from /Applications/Rex.app/.../themes.json).
-- Background is left transparent so the editor uses Rex's own background.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.background = "dark"
vim.g.colors_name = "neon-arcade"

local c = {
  bg = "NONE", fg = "#d8dcf0", bright = "#f0f2ff",
  black = "#1a1a28", gray = "#5c5e78", subtle = "#b8bcd8",
  sel = "#2c2c4a", surface = "#161624",
  red = "#ff5370", green = "#3ddc97", yellow = "#ffd166", blue = "#4f9cff",
  purple = "#c774ff", cyan = "#2fd6e0", pink = "#ff4fd8",
  lblue = "#7cb6ff", lpurple = "#da9bff", lcyan = "#63e6ee",
}

-- Terminal colors for :terminal buffers
local ansi = { "#1a1a28", "#ff5370", "#3ddc97", "#ffd166", "#4f9cff", "#c774ff", "#2fd6e0", "#b8bcd8",
               "#5c5e78", "#ff7a92", "#6ceeb4", "#ffe08a", "#7cb6ff", "#da9bff", "#63e6ee", "#f0f2ff" }
for i, col in ipairs(ansi) do vim.g["terminal_color_" .. (i - 1)] = col end

local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- Editor UI
hl("Normal",       { fg = c.fg, bg = c.bg })
hl("NormalNC",     { fg = c.fg, bg = c.bg })
hl("NormalFloat",  { fg = c.fg, bg = c.surface })
hl("FloatBorder",  { fg = c.gray, bg = c.surface })
hl("FloatTitle",   { fg = c.pink, bg = c.surface, bold = true })
hl("Cursor",       { fg = "#0d0d15", bg = c.pink })
hl("CursorLine",   { bg = c.surface })
hl("CursorLineNr", { fg = c.pink, bold = true })
hl("LineNr",       { fg = c.gray })
hl("SignColumn",   { bg = c.bg })
hl("ColorColumn",  { bg = c.surface })
hl("Visual",       { fg = c.bright, bg = c.sel })
hl("Search",       { fg = "#0d0d15", bg = c.yellow })
hl("IncSearch",    { fg = "#0d0d15", bg = c.pink })
hl("CurSearch",    { link = "IncSearch" })
hl("MatchParen",   { fg = c.pink, bold = true, underline = true })
hl("StatusLine",   { fg = c.fg, bg = c.sel })
hl("StatusLineNC", { fg = c.gray, bg = c.surface })
hl("WinSeparator", { fg = c.sel })
hl("VertSplit",    { link = "WinSeparator" })
hl("TabLine",      { fg = c.gray, bg = c.surface })
hl("TabLineSel",   { fg = c.bright, bg = c.sel, bold = true })
hl("TabLineFill",  { bg = c.bg })
hl("Pmenu",        { fg = c.fg, bg = c.surface })
hl("PmenuSel",     { fg = c.bright, bg = c.sel, bold = true })
hl("PmenuSbar",    { bg = c.surface })
hl("PmenuThumb",   { bg = c.gray })
hl("NonText",      { fg = c.gray })
hl("Whitespace",   { fg = c.sel })
hl("EndOfBuffer",  { fg = c.bg })
hl("Folded",       { fg = c.subtle, bg = c.surface })
hl("Directory",    { fg = c.blue })
hl("Title",        { fg = c.pink, bold = true })
hl("ErrorMsg",     { fg = c.red, bold = true })
hl("WarningMsg",   { fg = c.yellow })
hl("MoreMsg",      { fg = c.green })
hl("Question",     { fg = c.cyan })
hl("ModeMsg",      { fg = c.subtle })
hl("WildMenu",     { link = "PmenuSel" })
hl("SpellBad",     { undercurl = true, sp = c.red })
hl("SpellCap",     { undercurl = true, sp = c.yellow })
hl("DiffAdd",      { fg = c.green, bg = "#15261f" })
hl("DiffChange",   { fg = c.yellow, bg = "#26231a" })
hl("DiffDelete",   { fg = c.red, bg = "#2a161c" })
hl("DiffText",     { fg = c.bright, bg = "#3a3320", bold = true })

-- Syntax
hl("Comment",      { fg = c.gray, italic = true })
hl("Constant",     { fg = c.yellow })
hl("String",       { fg = c.green })
hl("Character",    { fg = c.green })
hl("Number",       { fg = c.yellow })
hl("Boolean",      { fg = c.yellow })
hl("Identifier",   { fg = c.fg })
hl("Function",     { fg = c.blue })
hl("Statement",    { fg = c.purple })
hl("Keyword",      { fg = c.purple })
hl("Conditional",  { fg = c.purple })
hl("Repeat",       { fg = c.purple })
hl("Operator",     { fg = c.cyan })
hl("Exception",    { fg = c.pink })
hl("PreProc",      { fg = c.pink })
hl("Include",      { fg = c.pink })
hl("Type",         { fg = c.cyan })
hl("Special",      { fg = c.lcyan })
hl("Delimiter",    { fg = c.subtle })
hl("Tag",          { fg = c.pink })
hl("Underlined",   { fg = c.lblue, underline = true })
hl("Error",        { fg = c.red })
hl("Todo",         { fg = "#0d0d15", bg = c.pink, bold = true })

-- Treesitter tweaks (most @groups already link to the groups above)
hl("@variable",          { fg = c.fg })
hl("@variable.member",   { fg = c.lblue })
hl("@property",          { fg = c.lblue })
hl("@variable.parameter",{ fg = c.lpurple })
hl("@constructor",       { fg = c.cyan })
hl("@markup.heading",    { fg = c.pink, bold = true })
hl("@markup.link",       { fg = c.lblue, underline = true })

-- Diagnostics
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn",  { fg = c.yellow })
hl("DiagnosticInfo",  { fg = c.blue })
hl("DiagnosticHint",  { fg = c.cyan })
hl("DiagnosticOk",    { fg = c.green })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn",  { undercurl = true, sp = c.yellow })
hl("DiagnosticUnderlineInfo",  { undercurl = true, sp = c.blue })
hl("DiagnosticUnderlineHint",  { undercurl = true, sp = c.cyan })
