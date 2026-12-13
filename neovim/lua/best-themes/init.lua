local M = {}

local highlights = require("best-themes.highlights")
local semantic = require("best-themes.semantic")
local syntax_support = require("best-themes.syntax_support")

-- Colorscheme name -> palette. The short and "enhanced" names are older aliases.
local themes = {
  ["tokyo-night-tailored"] = "tokyo-night-tailored",
  ["best-tokyo-night-tailored"] = "tokyo-night-tailored",
  ["tokyo-night-enhanced"] = "tokyo-night-tailored",
  ["best-tokyo-night-enhanced"] = "tokyo-night-tailored",
  ["catppuccin-mocha-tailored"] = "catppuccin-mocha-tailored",
  ["best-catppuccin-mocha-tailored"] = "catppuccin-mocha-tailored",
  ["catppuccin-mocha"] = "catppuccin-mocha-tailored",
  ["best-catppuccin-mocha"] = "catppuccin-mocha-tailored",
}

local function ensure_after_in_rtp()
  local info = debug.getinfo(1, "S")
  if info and info.source and info.source:sub(1, 1) == "@" then
    local path = info.source:sub(2)
    local plugin_root = vim.fs.normalize(vim.fn.fnamemodify(path, ":p:h:h:h"))
    local after_dir = plugin_root .. "/after"
    if vim.fn.isdirectory(after_dir) == 1 then
      local rtp = vim.o.rtp
      if not rtp:find(after_dir, 1, true) then
        vim.opt.rtp:append(after_dir)
      end
    end
  end
end

function M.load(theme_name)
  local palette_name = themes[theme_name]
  if not palette_name then
    vim.notify("Best Themes: Unknown theme '" .. tostring(theme_name) .. "'", vim.log.levels.ERROR)
    return
  end

  ensure_after_in_rtp()
  highlights.apply(require("best-themes.palettes." .. palette_name))
  semantic.setup(theme_name)
  syntax_support.setup()
end

function M.setup(opts)
  -- Placeholder for user configuration options if needed in future
end

return M
