# Theme Sources

This directory defines the syntax colors of Best Themes. The VS Code, Zed, and Neovim themes are generated from it.

## Roles

`roles.json` assigns one color per theme to each role, such as function, variable, parameter, or type. Every language uses the same roles. The reference is Rust in VS Code with the language server running.

## Mappings

The files in `mappings/` describe what belongs to each role:

| File | Contents |
|---|---|
| `semantic.json` | Language server tokens, shared by all editors |
| `vscode.json` | VS Code TextMate scopes |
| `neovim.json` | Neovim Tree-sitter captures and interface colors |
| `zed.json` | Zed syntax styles, interface colors, and additional language server rules |

Interface colors for Zed and Neovim are taken from the VS Code themes.

## Changing a Color

Edit `roles.json`, then run from the repository root:

```sh
node scripts/build-themes.mjs
```

Add `--check` to verify that the generated files are up to date without changing them.

Do not edit generated content by hand, because the next build replaces it:

- `zed/themes/best-themes.json`, `zed/settings-snippet.jsonc`, and the settings in `zed/README.md`
- `neovim/lua/best-themes/rules.lua` and `neovim/lua/best-themes/palettes/`
- `semanticTokenColors` and the rules named `Role: ...` in `vscode/themes/`

## Other Directories

- `upstream/`: unmodified community themes
- `modified/`: adapted community themes
- `custom/`: original themes

Their contents are not part of the repository.
