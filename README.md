# Best Themes

Two dark themes with the same syntax colors in **VS Code**, **Zed**, and **Neovim**:

- **Best Theme - Tokyo Night Tailored**
- **Best Theme - Catppuccin Mocha Tailored**

## Why Best Themes

The same theme often looks different from one editor to the next, and even from one language to the next within a single editor. Best Themes gives each kind of token, such as a function, parameter, type, or constant, one color per theme. That color is then used in every supported language and editor.

The colors are tuned and tested for Rust, Go, TypeScript, JavaScript, JSX/TSX, Python, Java, C, C++, C#, Zig, and Gleam. Small differences remain where an editor's highlighting cannot tell two kinds of token apart.

## Installation

### VS Code

Install **Best Themes** from the [Visual Studio Marketplace](https://marketplace.visualstudio.com/items?itemName=adityapandey.best-themes-tailored) or [Open VSX](https://open-vsx.org/extension/adityapandey/best-themes-tailored), then choose a theme with `Preferences: Color Theme`.

For full highlighting in Go, add this to your `settings.json`:

```json
"gopls": { "ui.semanticTokens": true }
```

### Zed

Follow the [Zed instructions](zed/README.md). Zed turns language server colors off by default, so the themes need a few settings to look as intended.

### Neovim

Follow the [Neovim instructions](neovim/README.md), which include a `lazy.nvim` configuration.

## How It Works

`themes/roles.json` defines one color per role and theme. The files in `themes/mappings/` describe which tokens belong to each role in each editor, and a build script generates the themes from them:

```sh
node scripts/build-themes.mjs
```

See [themes/README.md](themes/README.md) for details.

## Repository Structure

```text
best-themes/
├── themes/      Color roles and editor mappings (source of truth)
├── scripts/     Build script
├── vscode/      VS Code extension
├── zed/         Zed extension
├── neovim/      Neovim plugin
├── tests/       Code samples for comparing editors
└── licenses/    Third-party notices
```

## Credits

Both themes are modified versions of existing work, used under the MIT License:

- **Tokyo Night Tailored** is based on [Tokyo Night Dark Enhanced](https://github.com/Venage5603/Tokyo-Night-Dark-Enhanced) by Venage5603, which builds on [Tokyo Night](https://github.com/enkia/tokyo-night-vscode-theme) by Enkia.
- **Catppuccin Mocha Tailored** is based on [Catppuccin for VS Code](https://github.com/catppuccin/vscode) by the [Catppuccin](https://github.com/catppuccin/catppuccin) team.

## License

Released under the [MIT License](LICENSE). Upstream copyright notices are listed in [THIRD-PARTY-NOTICES.md](licenses/THIRD-PARTY-NOTICES.md).
