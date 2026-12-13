# Canonical Themes Layer

This directory serves as the conceptual source of truth for all themes in **Best Themes**.

---

## 📁 Organization

- `upstream/` — Community themes preserved in their authentic, unmodified form with full upstream licensing and attribution.
- `modified/` — Community themes adapted with intentional modifications or normalized for cross-editor visual parity.
- `custom/` — Original custom themes built from scratch using our canonical semantic token design system.

---

## 🎯 Roles

`roles.json` holds the syntax colours. Each role (function, variable, parameter, type, ...) has one colour per theme, used for every language. The reference is Rust in VS Code with the language server running.

The files in `mappings/` say what belongs to each role:

- `semantic.json` — language server tokens, shared by all editors
- `vscode.json` — VS Code TextMate scopes
- `neovim.json` — Neovim Tree-sitter captures and interface colours
- `zed.json` — Zed syntax styles, interface colours and extra language server rules

To change a colour, edit `roles.json` and run:

```sh
node scripts/build-themes.mjs
```

This updates the themes of all three editors. In `neovim/` and `zed/` the generated files are written completely. In `vscode/themes/`, don't edit the `semanticTokenColors` or the rules named `Role: ...` by hand, because the next build replaces them. Add `--check` to only test whether the theme files are up to date.
