# Best Themes

A curated, cross-editor theme collection and semantic consistency system for **VS Code**, **Zed**, and **Neovim**.

---

## 🌟 The Vision

Software engineers frequently move between multiple editors—VS Code for rich extension ecosystems and full-stack development, Zed for high-performance editing, and Neovim for modal terminal workflows. However, maintaining visual and cognitive consistency across these environments is challenging:

1. **Ecosystem Fragmentation:** Developers are forced to locate, configure, and maintain separate theme packages across different package registries.
2. **Syntax Inconsistencies:** The "same" theme (such as Tokyo Night or Catppuccin) renders inconsistently across editors because underlying syntax engines, grammar parsers, and token scopes diverge significantly.
3. **Arbitrary Color Assignment:** In many community themes, identical semantic concepts (such as access modifiers, type declarations, or constants) receive inconsistent colors depending on the language.

**Best Themes** addresses these issues through:
1. **A Unified Multi-Theme Collection:** A single installation per editor providing access to a curated set of enhanced themes.
2. **A Semantic Design Token Architecture:** A disciplined syntax mapping standard that ensures programming constructs receive deliberate, coherent styling across supported languages.

---

## 🎨 Included Themes

### 1. Best Theme - Tokyo Night Tailored
This theme is based on **Tokyo Night Dark Enhanced**, tailored with personal adjustments to syntax highlighting, modifiers, and tokens that feel the best to me.
* **Credit / Upstream**: Based on [Tokyo Night](https://github.com/enkia/tokyo-night-vscode-theme) / Tokyo Night Dark Enhanced by [enkia](https://github.com/enkia).

### 2. Best Theme - Catppuccin Mocha Tailored
This theme is based on **Catppuccin Mocha**, tailored with personal adjustments to syntax highlighting, modifiers, and tokens that feel the best to me.
* **Credit / Upstream**: Based on the original [Catppuccin](https://github.com/catppuccin/catppuccin) and [catppuccin/vscode](https://github.com/catppuccin/vscode) by the Catppuccin team.

---

## 🏗️ Repository Architecture

The repository separates canonical theme definitions from editor-specific distribution packages:

```text
best-themes/
├── scripts/
│   └── build-themes.mjs        # Generates the themes of all three editors
│
├── themes/                     # Canonical theme source of truth
│   ├── roles.json              # One colour per role and theme
│   ├── mappings/               # What belongs to each role, per editor
│   ├── upstream/               # Preserved reference themes
│   ├── modified/               # Modified & enhanced theme definitions
│   └── custom/                 # Original bespoke theme designs
│
├── vscode/                     # VS Code theme extension package
│   ├── themes/                 # Packaged theme JSON files
│   ├── package.json            # Extension manifest (contributes.themes)
│   ├── LICENSE
│   └── README.md
│
├── zed/                        # Zed theme extension package
│   ├── themes/
│   │   └── best-themes.json    # Multi-theme JSON definition
│   ├── settings-snippet.jsonc  # Recommended Zed settings
│   ├── extension.toml          # Zed extension manifest
│   ├── LICENSE
│   └── README.md
│
├── neovim/                     # Neovim colorscheme plugin
│   ├── colors/                 # Colorscheme entry points
│   ├── lua/best-themes/        # Core Lua highlight modules and palettes
│   ├── LICENSE
│   └── README.md
│
├── tests/
│   └── syntax-samples/         # Cross-language visual audit test files
│
├── licenses/
│   └── THIRD-PARTY-NOTICES.md  # Upstream license notices and attribution
│
├── LICENSE
└── README.md
```

---

## 🔬 Cross-Editor Parity & Engine Reality

Achieving visual parity requires understanding how each editor processes syntax:

All three editors get their colours from `themes/roles.json`, where each role (function, variable, parameter, type, ...) has one colour per theme. The reference is Rust in VS Code with the language server running.

### 1. VS Code
- **Engine:** TextMate grammars, refined by semantic tokens from the language server.
- **Setup:** None for most languages. For Go, add `"gopls": { "ui.semanticTokens": true }` to your settings, because the Go extension may have it off.

### 2. Zed
- **Engine:** Tree-sitter captures, refined by semantic tokens from the language server.
- **Setup:** Zed keeps language server colours off by default and a theme cannot turn them on. Add these to your `settings.json`:
  ```json
  "semantic_tokens": "combined",
  "colorize_brackets": true
  ```
  For the closest match, also copy the colour rules from the [Zed README](zed/README.md#-recommended-settings). It lists the few differences that remain as well.

### 3. Neovim
- **Engine:** Tree-sitter captures, refined by semantic tokens from the language server.
- **Setup:** Go and Python need a small language server change, described in the [Neovim README](neovim/README.md#-language-servers).

---

## 🧪 Visual Audit Suite

The `tests/syntax-samples/` directory provides standardized multi-language test files across Rust, Java, C, C++, Go, Python, and JSON:
- `rust.rs` — Control flow, struct definitions, impl blocks, lifetimes, macros, and traits.
- `java.java` — Class structure, access modifiers, static final constants, enums, records, and loops.
- `c.c` — Preprocessor macros, typedef enums, structs, pointers, and conditionals.
- `cpp.cpp` — Namespaces, constexpr values, modern loops, references, and enum classes.
- `python.py` — Type hints, decorators, dataclasses, control flow, and constant bindings.
- `go.go` — Package declarations, interfaces, structs, goroutines, and error handling.
- `json.json` — Keys, values, arrays, numbers, and boolean literals.

---

## 📄 License & Attribution

- The orchestration codebase, tooling, and custom palettes are licensed under the [MIT License](file:///e:/Aditya/Projects/best-themes/LICENSE).
- Upstream community themes and derivative adaptations retain their respective licenses and copyrights. Detailed attribution is maintained in [THIRD-PARTY-NOTICES.md](file:///e:/Aditya/Projects/best-themes/licenses/THIRD-PARTY-NOTICES.md).
