local rules = require("best-themes.rules")
local semantic = require("best-themes.semantic")

local M = {}

function M.apply(palette)
  local ui, roles = palette.ui, palette.roles
  local hl = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- =========================================================================
  -- Syntax: one group per role, everything else links to it
  -- =========================================================================
  for role, color in pairs(roles) do
    -- nocombine drops an italic that a lower layer (Tree-sitter) already set.
    hl(semantic.group(role), { fg = color, italic = rules.italic[role], nocombine = true })
    -- Used by the queries in after/queries.
    hl("@best_themes." .. role, { link = semantic.group(role) })
  end
  for group, role in pairs(rules.groups) do
    hl(group, { link = semantic.group(role) })
  end
  for group, style in pairs(palette.scopes) do
    hl(group, style)
  end

  hl("@punctuation.bracket", { fg = ui.bracket })
  hl("Error", { fg = ui.error })
  hl("Todo", { fg = ui.bg, bg = ui.warning, bold = true })

  -- =========================================================================
  -- Windows, panes and floats
  -- =========================================================================
  hl("Normal", { fg = ui.fg, bg = ui.bg })
  hl("NormalNC", { fg = ui.fg, bg = ui.bg_dark })
  hl("WinSeparator", { fg = ui.border, bg = ui.bg_dark })
  hl("VertSplit", { link = "WinSeparator" })

  hl("NormalFloat", { fg = ui.fg, bg = ui.bg_float })
  hl("FloatBorder", { fg = ui.fg_gutter, bg = ui.bg_float })
  hl("FloatTitle", { fg = roles.type, bg = ui.bg_float, bold = true })

  hl("Cursor", { fg = ui.bg, bg = ui.cursor })
  hl("CursorLine", { bg = ui.bg_highlight })
  hl("CursorColumn", { bg = ui.bg_highlight })
  hl("ColorColumn", { bg = ui.bg_highlight })

  hl("LineNr", { fg = ui.fg_gutter })
  hl("CursorLineNr", { fg = ui.fg_gutter_active, bold = true })
  hl("SignColumn", { fg = ui.fg_gutter, bg = ui.bg })
  hl("FoldColumn", { fg = ui.fg_gutter, bg = ui.bg })
  hl("Folded", { fg = ui.fg_dark, bg = ui.bg_dark })
  hl("NonText", { fg = ui.fg_whitespace })
  hl("Whitespace", { fg = ui.fg_whitespace })
  hl("EndOfBuffer", { fg = ui.bg })
  hl("LspInlayHint", { fg = ui.fg_gutter, italic = true })

  hl("Visual", { bg = ui.bg_visual })
  hl("VisualNOS", { bg = ui.bg_visual })
  hl("Search", { bg = ui.bg_search })
  hl("IncSearch", { fg = ui.bg, bg = ui.warning })
  hl("CurSearch", { link = "IncSearch" })
  hl("MatchParen", { fg = ui.cursor, bg = ui.fg_gutter, bold = true })

  hl("StatusLine", { fg = ui.fg_dark, bg = ui.bg_statusline })
  hl("StatusLineNC", { fg = ui.fg_gutter, bg = ui.bg_statusline })
  hl("TabLine", { fg = ui.fg_tab, bg = ui.bg_tabline })
  hl("TabLineFill", { bg = ui.bg_tabline })
  hl("TabLineSel", { fg = ui.fg_tab_active, bg = ui.bg_tab_active, bold = true })

  hl("Pmenu", { fg = ui.fg, bg = ui.bg_float })
  hl("PmenuSel", { bg = ui.bg_menu_selected, bold = true })
  hl("PmenuSbar", { bg = ui.bg_dark })
  hl("PmenuThumb", { bg = ui.fg_gutter })

  -- =========================================================================
  -- Sidebars and tool panes
  -- =========================================================================
  local sidebar = { fg = ui.fg_dark, bg = ui.bg_dark }
  for _, group in ipairs({
    "NvimTreeNormal",
    "NvimTreeNormalNC",
    "NeoTreeNormal",
    "NeoTreeNormalNC",
    "TroubleNormal",
    "TroubleNormalNC",
    "OutlineNormal",
  }) do
    hl(group, sidebar)
  end
  for _, group in ipairs({ "NvimTreeEndOfBuffer", "NeoTreeEndOfBuffer" }) do
    hl(group, { fg = ui.bg_dark, bg = ui.bg_dark })
  end
  for _, group in ipairs({ "NvimTreeWinSeparator", "NeoTreeWinSeparator" }) do
    hl(group, { link = "WinSeparator" })
  end
  hl("NvimTreeRootFolder", { fg = roles.keyword, bold = true })
  hl("NvimTreeFolderName", { fg = roles.type })
  hl("NvimTreeOpenedFolderName", { fg = roles.type, bold = true })

  hl("TelescopeNormal", { fg = ui.fg, bg = ui.bg_float })
  hl("TelescopeBorder", { fg = ui.fg_gutter, bg = ui.bg_float })
  hl("TelescopePromptNormal", { fg = ui.fg, bg = ui.bg_input })
  hl("TelescopePromptBorder", { fg = ui.fg_gutter, bg = ui.bg_input })
  hl("TelescopePromptTitle", { fg = ui.bg, bg = roles.keyword, bold = true })
  hl("TelescopeResultsTitle", { fg = ui.bg, bg = roles["function"], bold = true })
  hl("TelescopePreviewTitle", { fg = ui.bg, bg = roles.type, bold = true })

  -- =========================================================================
  -- Diagnostics, git and diff
  -- =========================================================================
  for name, color in pairs({ Error = ui.error, Warn = ui.warning, Info = ui.info, Hint = ui.hint }) do
    hl("Diagnostic" .. name, { fg = color })
    hl("DiagnosticUnderline" .. name, { undercurl = true, sp = color })
  end

  hl("GitSignsAdd", { fg = ui.git_add })
  hl("GitSignsChange", { fg = ui.git_change })
  hl("GitSignsDelete", { fg = ui.git_delete })
  hl("DiffAdd", { bg = ui.diff_add })
  hl("DiffDelete", { bg = ui.diff_delete })
  hl("DiffChange", { bg = ui.bg_highlight })
  hl("DiffText", { bg = ui.bg_visual })

  -- =========================================================================
  -- Bracket pair colours, for rainbow-delimiters.nvim
  -- =========================================================================
  for i, name in ipairs({ "Red", "Yellow", "Blue", "Orange", "Green", "Violet" }) do
    hl("RainbowDelimiter" .. name, { fg = ui["bracket_" .. i] })
  end
  hl("RainbowDelimiterCyan", { fg = ui.bracket_1 })
end

return M
