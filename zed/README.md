# Best Themes for Zed

Two dark themes that use the same syntax colors in every language:

- **Best Theme - Tokyo Night Tailored**
- **Best Theme - Catppuccin Mocha Tailored**

Each kind of token, such as a function, parameter, type, or constant, has one color per theme. The colors match the VS Code and Neovim versions as closely as Zed allows.

## Recommended Settings

Zed turns language server colors off by default, and a theme cannot change settings. Without them, parameters and enum members, for example, often look like ordinary variables. To enable them:

1. Open your settings file with `zed: open settings file` from the command palette.
2. Copy the settings below into it, inside the outer `{ }`. If you already have a `global_lsp_settings` entry, add `semantic_token_rules` to it.

| Setting | Purpose |
|---|---|
| `semantic_tokens` | Applies language server colors on top of Zed's own highlighting |
| `colorize_brackets` | Colors brackets by nesting depth, as in VS Code |
| `semantic_token_rules` | Assigns a color to each kind of token. Only takes effect while one of these themes is active |

<details>
<summary>Show settings</summary>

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

The same settings are available in [settings-snippet.jsonc](settings-snippet.jsonc).

## Known Differences from VS Code

Zed's highlighting does not distinguish some tokens, so a few differences remain even with these settings:

- Java and C primitive types, such as `int` and `double`, use the type color.
- `this` in Java uses the variable color.
- The `@` in Java and TypeScript annotations uses the operator color.
- Format specifiers in C strings, such as `%d`, use the string color.
- In Catppuccin Mocha Tailored, the `.` and `:` between names use the punctuation color.

## Development

`themes/best-themes.json`, `settings-snippet.jsonc`, and the settings in this README are generated. To change a color, edit `themes/roles.json` in the repository root and run:

```sh
node scripts/build-themes.mjs
```

To test a local copy:

1. Run `zed: extensions` from the command palette.
2. Select **Install Dev Extension** and choose the `zed/` directory of this repository.
3. Run `theme selector: toggle` and select a theme.

After a rebuild, select **Rebuild** next to the extension on the same page.

## Credits

Both themes are modified versions of existing work, used under the MIT License:

- **Tokyo Night Tailored** is based on [Tokyo Night Dark Enhanced](https://github.com/Venage5603/Tokyo-Night-Dark-Enhanced) by Venage5603, which builds on [Tokyo Night](https://github.com/enkia/tokyo-night-vscode-theme) by Enkia.
- **Catppuccin Mocha Tailored** is based on [Catppuccin for VS Code](https://github.com/catppuccin/vscode) by the [Catppuccin](https://github.com/catppuccin/catppuccin) team.

## License

Released under the [MIT License](LICENSE). Upstream copyright notices are listed in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
