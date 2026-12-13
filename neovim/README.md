# Best Themes — Neovim Plugin

This directory contains the standard Neovim colorscheme plugin for **Best Themes**.

All bundled themes are accessible via standard `:colorscheme <name>` commands from a single plugin installation.

---

## 🎨 Colorschemes

- `:colorscheme best-tokyo-night-tailored`
- `:colorscheme best-catppuccin-mocha-tailored`

Both follow the same roles as the VS Code themes: a function, parameter or type has the same colour in every language.

---

## 📁 Directory Structure

```text
neovim/
├── colors/                    # Colorscheme entry points
├── after/
│   ├── queries/               # Extra Tree-sitter captures (enum members, attributes, ...)
│   └── syntax/                # Regex fallback for buffers without a parser
└── lua/best-themes/
    ├── init.lua               # Loads a colorscheme
    ├── highlights.lua         # Defines the highlight groups
    ├── semantic.lua           # Colours LSP tokens with VS Code's rules
    ├── syntax_support.lua     # Regex fallback for buffers without a parser
    ├── rules.lua              # Generated
    └── palettes/              # Generated
```

`rules.lua` and `palettes/` are generated from `themes/`. To change a colour, edit `themes/roles.json` and run `node scripts/build-themes.mjs`.

---

## 🧠 Language servers

The colours are most accurate with Tree-sitter and a language server that sends semantic tokens. Two common servers need attention:

- **Go:** `gopls` sends none by default. Set `gopls = { settings = { gopls = { semanticTokens = true } } }`.
- **Python:** `pyright` does not support them. Use `basedpyright` instead.

---

## 📦 Installation with `lazy.nvim`

Because the Neovim plugin resides in the `neovim/` subdirectory within the `best-themes` repository, configure your `lazy.nvim` spec as follows:

### Option A: Local Development / Clone Path
```lua
{
  dir = "/path/to/best-themes/neovim",
  name = "best-themes",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("best-tokyo-night-tailored")
  end,
}
```

### Option B: Remote GitHub Repository with Subdirectory
When installing directly from GitHub, configure `lazy.nvim` using the `submodule` or packpath pattern:
```lua
{
  "adityapandeydev/best-themes",
  name = "best-themes",
  lazy = false,
  priority = 1000,
  init = function(plugin)
    -- Add the neovim subdirectory to the Neovim runtimepath
    vim.opt.rtp:prepend(plugin.dir .. "/neovim")
  end,
  config = function()
    vim.cmd.colorscheme("best-tokyo-night-tailored")
  end,
}
```
