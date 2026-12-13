# Best Themes — Zed Extension

This directory contains the Zed theme extension for **Best Themes**. It includes:

- **Best Theme - Tokyo Night Tailored**
- **Best Theme - Catppuccin Mocha Tailored**

Both follow the same roles as the VS Code themes: a function, parameter or type has the same colour in every language.

---

## 🧠 Recommended settings

A Zed theme cannot change settings, and Zed leaves language server colours off by default. Without them, parameters and enum members, for example, often look like plain variables. To turn them on, once:

1. Open your `settings.json` (command palette: `zed: open settings file`).
2. Copy the settings below into it, inside the outer `{ }`. If you already have a `global_lsp_settings` entry, add `semantic_token_rules` to that one.

| Setting | What it does |
|---|---|
| `semantic_tokens` | Uses the language server's colours on top of Zed's own highlighting |
| `colorize_brackets` | Colours brackets by nesting depth, as in VS Code |
| `semantic_token_rules` | Says which colour each kind of token gets. These rules only take effect while one of these themes is active |

<details>
<summary><strong>Show the settings to copy</strong></summary>

<!-- settings:start -->
```json
{
  "semantic_tokens": "combined",
  "colorize_brackets": true,
  "global_lsp_settings": {
    "semantic_token_rules": [
      {"token_type":"property","token_modifiers":["readonly","static","classMember"],"style":["best_themes.constant"]},
      {"token_type":"variable","token_modifiers":["readonly","defaultLibrary","number"],"style":["best_themes.literal"]},
      {"token_type":"variable","token_modifiers":["readonly","functionScope"],"style":["best_themes.variable"]},
      {"token_type":"property","token_modifiers":["static","classMember"],"style":["best_themes.variable"]},
      {"token_type":"variable","token_modifiers":["readonly","globalScope"],"style":["best_themes.constant"]},
      {"token_type":"variable","token_modifiers":["readonly","fileScope"],"style":["best_themes.constant"]},
      {"token_type":"property","token_modifiers":["readonly","classMember"],"style":["best_themes.constant"]},
      {"token_type":"variable","token_modifiers":["readonly","defaultLibrary"],"style":["best_themes.literal"]},
      {"token_type":"type","token_modifiers":["defaultLibrary","number"],"style":["best_themes.builtinType"]},
      {"token_type":"type","token_modifiers":["defaultLibrary","string"],"style":["best_themes.builtinType"]},
      {"token_type":"type","token_modifiers":["defaultLibrary","bool"],"style":["best_themes.builtinType"]},
      {"token_type":"type","token_modifiers":["defaultLibrary","interface"],"style":["best_themes.builtinType"]},
      {"token_type":"type","token_modifiers":["defaultLibrary","globalScope"],"style":["best_themes.builtinType"]},
      {"token_type":"type","token_modifiers":["defaultLibrary","fileScope"],"style":["best_themes.builtinType"]},
      {"token_type":"class","token_modifiers":["builtin","decorator"],"style":["best_themes.attribute"]},
      {"token_type":"variable","token_modifiers":["defaultLibrary"],"style":["best_themes.variable"]},
      {"token_type":"macro","token_modifiers":["globalScope"],"style":["best_themes.constant"]},
      {"token_type":"macro","token_modifiers":["fileScope"],"style":["best_themes.constant"]},
      {"token_type":"class","token_modifiers":["builtin"],"style":["best_themes.builtinType"]},
      {"token_modifiers":["constructor"],"style":["best_themes.function"]},
      {"token_modifiers":["constructorOrDestructor"],"style":["best_themes.function"]},
      {"token_type":"function","token_modifiers":["decorator"],"style":["best_themes.attribute"]},
      {"token_type":"class","token_modifiers":["decorator"],"style":["best_themes.attribute"]},
      {"token_type":"variable","token_modifiers":["static"],"style":["best_themes.constant"]},
      {"token_type":"variable","token_modifiers":["constant"],"style":["best_themes.constant"]},
      {"token_type":"property","token_modifiers":["static"],"style":["best_themes.constant"]},
      {"token_type":"property","token_modifiers":["constant"],"style":["best_themes.constant"]},
      {"token_type":"string","token_modifiers":["escapeCharacter"],"style":["best_themes.escape"]},
      {"token_type":"string","token_modifiers":["format"],"style":["best_themes.formatSpecifier"]},
      {"token_type":"namespace","token_modifiers":["attribute"],"style":["best_themes.attribute"]},
      {"token_type":"errorTag","style":["best_themes.variable"]},
      {"token_type":"builtin","style":["best_themes.zigBuiltin"]},
      {"token_type":"property","style":["best_themes.variable"]},
      {"token_type":"annotationMember","style":["best_themes.variable"]},
      {"token_type":"constant","style":["best_themes.constant"]},
      {"token_type":"const","style":["best_themes.constant"]},
      {"token_type":"static","style":["best_themes.constant"]},
      {"token_type":"constParameter","style":["best_themes.constant"]},
      {"token_type":"boolean","style":["best_themes.literal"]},
      {"token_type":"builtinConstant","style":["best_themes.literal"]},
      {"token_type":"parameter","style":["best_themes.parameter"]},
      {"token_type":"selfKeyword","style":["best_themes.self"]},
      {"token_type":"selfParameter","style":["best_themes.self"]},
      {"token_type":"clsParameter","style":["best_themes.self"]},
      {"token_type":"type","style":["best_themes.type"]},
      {"token_type":"class","style":["best_themes.type"]},
      {"token_type":"struct","style":["best_themes.type"]},
      {"token_type":"enum","style":["best_themes.type"]},
      {"token_type":"interface","style":["best_themes.type"]},
      {"token_type":"typeParameter","style":["best_themes.type"]},
      {"token_type":"typeAlias","style":["best_themes.type"]},
      {"token_type":"union","style":["best_themes.type"]},
      {"token_type":"delegate","style":["best_themes.type"]},
      {"token_type":"selfTypeKeyword","style":["best_themes.type"]},
      {"token_type":"builtinType","style":["best_themes.builtinType"]},
      {"token_type":"namespace","style":["best_themes.namespace"]},
      {"token_type":"enumMember","style":["best_themes.enumMember"]},
      {"token_type":"function","style":["best_themes.function"]},
      {"token_type":"method","style":["best_themes.function"]},
      {"token_type":"macro","style":["best_themes.macro"]},
      {"token_type":"macroBang","style":["best_themes.macro"]},
      {"token_type":"keyword","style":["best_themes.keyword"]},
      {"token_type":"modifier","style":["best_themes.keyword"]},
      {"token_type":"number","style":["best_themes.number"]},
      {"token_type":"string","style":["best_themes.string"]},
      {"token_type":"escapeSequence","style":["best_themes.escape"]},
      {"token_type":"stringEscapeCharacter","style":["best_themes.escape"]},
      {"token_type":"formatSpecifier","style":["best_themes.formatSpecifier"]},
      {"token_type":"lifetime","style":["best_themes.lifetime"]},
      {"token_type":"decorator","style":["best_themes.attribute"]},
      {"token_type":"annotation","style":["best_themes.attribute"]},
      {"token_type":"attribute","style":["best_themes.attribute"]},
      {"token_type":"attributeBracket","style":["best_themes.attribute"]},
      {"token_type":"builtinAttribute","style":["best_themes.attribute"]},
      {"token_type":"toolAttribute","style":["best_themes.attribute"]},
      {"token_type":"derive","style":["best_themes.attribute"]},
      {"token_type":"deriveHelper","style":["best_themes.attribute"]},
      {"token_type":"generic","style":["best_themes.attribute"]},
      {"token_type":"comment","style":["best_themes.comment"]},
      {"token_type":"record","style":["best_themes.type"]},
      {"token_type":"concept","style":["best_themes.type"]},
      {"token_type":"recordComponent","style":["best_themes.parameter"]},
      {"token_type":"module","style":["best_themes.namespace"]},
      {"token_type":"field","style":["best_themes.variable"]},
      {"token_type":"magicFunction","style":["best_themes.function"]},
      {"token_type":"extensionMethod","style":["best_themes.function"]},
      {"token_type":"procMacro","style":["best_themes.macro"]},
      {"token_type":"character","style":["best_themes.string"]},
      {"token_type":"stringVerbatim","style":["best_themes.string"]},
      {"token_type":"controlKeyword","style":["best_themes.keyword"]}
    ]
  }
}
```
<!-- settings:end -->

</details>

The same settings are in [`settings-snippet.jsonc`](settings-snippet.jsonc).

### Known differences from VS Code

Zed's Tree-sitter highlighting cannot tell some things apart, so a few differences from VS Code remain even with these settings:

- Java and C primitive types (`int`, `double`) have the type colour, and Java's `this` has the variable colour.
- The `@` of Java and TypeScript annotations has the operator colour.
- Format specifiers in C strings (`%d`) have the string colour.
- In Catppuccin, the `.` and `:` between names have the punctuation colour.

---

## 📁 Directory Structure

```text
zed/
├── extension.toml           # Zed extension manifest
├── settings-snippet.jsonc   # Generated: settings to copy
├── themes/
│   └── best-themes.json     # Generated: both themes
├── LICENSE
└── README.md
```

To change a colour, edit `themes/roles.json` in the repository root and run `node scripts/build-themes.mjs`. `themes/mappings/zed.json` says which Zed styles belong to each role.

---

## 🛠️ Local Development & Testing

1. Open the command palette in Zed (`Ctrl+Shift+P` / `Cmd+Shift+P`) and run `zed: extensions`.
2. Click **Install Dev Extension** and select the `zed/` folder of this repository.
3. Pick a theme with `theme selector: toggle` (`Ctrl+K Ctrl+T` / `Cmd+K Cmd+T`).

After rebuilding the themes, click **Rebuild** next to the extension on the same page.
