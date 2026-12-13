# Best Themes for Neovim

Two dark colorschemes that use the same syntax colors in every language:

| Theme | Command |
|---|---|
| Tokyo Night Tailored | `:colorscheme best-tokyo-night-tailored` |
| Catppuccin Mocha Tailored | `:colorscheme best-catppuccin-mocha-tailored` |

Each kind of token, such as a function, parameter, type, or constant, has one color per theme. The colors match the VS Code and Zed versions.

## Installation

The plugin is in the `neovim/` subdirectory of the repository, so it has to be added to the runtime path. With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "adityapandeydev/best-themes",
  name = "best-themes",
  lazy = false,
  priority = 1000,
  init = function(plugin)
    vim.opt.rtp:prepend(plugin.dir .. "/neovim")
  end,
  config = function()
    vim.cmd.colorscheme("best-tokyo-night-tailored")
  end,
}
```

To use a local clone instead:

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

## Language Servers

The colors are most accurate with Tree-sitter and a language server that provides semantic tokens. Two common servers need attention:

- **Go:** `gopls` does not send semantic tokens by default. Enable them in its settings:
  ```lua
  gopls = { settings = { gopls = { semanticTokens = true } } }
  ```
- **Python:** `pyright` does not support semantic tokens. Use `basedpyright` instead.

## Development

```text
neovim/
├── colors/                   Colorscheme entry points
├── after/
│   ├── queries/              Additional Tree-sitter captures
│   └── syntax/               Regex fallback for buffers without a parser
└── lua/best-themes/
    ├── init.lua              Loads a colorscheme
    ├── highlights.lua        Defines the highlight groups
    ├── semantic.lua          Colors language server tokens
    ├── syntax_support.lua    Regex fallback for buffers without a parser
    ├── rules.lua             Generated
    └── palettes/             Generated
```

To change a color, edit `themes/roles.json` in the repository root and run `node scripts/build-themes.mjs`.

## Credits

Both themes are modified versions of existing work, used under the MIT License:

- **Tokyo Night Tailored** is based on [Tokyo Night Dark Enhanced](https://github.com/Venage5603/Tokyo-Night-Dark-Enhanced) by Venage5603, which builds on [Tokyo Night](https://github.com/enkia/tokyo-night-vscode-theme) by Enkia.
- **Catppuccin Mocha Tailored** is based on [Catppuccin for VS Code](https://github.com/catppuccin/vscode) by the [Catppuccin](https://github.com/catppuccin/catppuccin) team.

## License

Released under the [MIT License](LICENSE). Upstream copyright notices are listed in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
