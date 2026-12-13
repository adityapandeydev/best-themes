# Best Themes for VS Code

Two dark themes that use the same syntax colors in every language:

- **Best Theme - Tokyo Night Tailored**
- **Best Theme - Catppuccin Mocha Tailored**

Each kind of token, such as a function, parameter, type, or constant, has one color per theme. The colors are tuned and tested for Rust, Go, TypeScript, JavaScript, JSX/TSX, Python, Java, C, C++, C#, Zig, and Gleam.

## Usage

1. Install **Best Themes** from the Extensions view.
2. Open the Command Palette (`Ctrl+Shift+P` / `Cmd+Shift+P`).
3. Run `Preferences: Color Theme` and select one of the themes.

## Go

The Go extension may have semantic highlighting turned off. To enable it, add this to your `settings.json`:

```json
"gopls": { "ui.semanticTokens": true }
```

## Other Editors

Matching versions for Zed and Neovim are available in the [Best Themes repository](https://github.com/adityapandeydev/best-themes).

## Credits

Both themes are modified versions of existing work, used under the MIT License:

- **Tokyo Night Tailored** is based on [Tokyo Night Dark Enhanced](https://github.com/Venage5603/Tokyo-Night-Dark-Enhanced) by Venage5603, which builds on [Tokyo Night](https://github.com/enkia/tokyo-night-vscode-theme) by Enkia.
- **Catppuccin Mocha Tailored** is based on [Catppuccin for VS Code](https://github.com/catppuccin/vscode) by the [Catppuccin](https://github.com/catppuccin/catppuccin) team.

## License

Released under the [MIT License](https://github.com/adityapandeydev/best-themes/blob/main/vscode/LICENSE). Upstream copyright notices are listed in [THIRD-PARTY-NOTICES.md](https://github.com/adityapandeydev/best-themes/blob/main/vscode/THIRD-PARTY-NOTICES.md).
