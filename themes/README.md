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

`mappings/vscode.json` says which VS Code scopes and semantic tokens belong to each role.

To change a colour, edit `roles.json` and run:

```sh
node scripts/build-themes.mjs
```

This updates the files in `vscode/themes/`. Don't edit their `semanticTokenColors` or the rules named `Role: ...` by hand, because the next build replaces them. Add `--check` to only test whether the theme files are up to date.
