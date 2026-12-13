# Third-Party Notices & Attribution Log

This document maintains the official record of all third-party themes, color palettes, and assets incorporated, adapted, or bundled within the **Best Themes** project.

---

## Policy & Verification Checklist

Before incorporating any third-party theme into `themes/upstream/` or creating a derived variant in `themes/modified/`:

1. **Verify Redistribution Rights:** Ensure the upstream license (e.g., MIT, Apache 2.0, BSD) explicitly permits redistribution and derivative works.
2. **Preserve Notices:** Retain all original copyright notices, contributor credits, and licensing terms.
3. **Transparent Branding:** Never misrepresent third-party work as an original creation. Derived works must clearly note modifications and credit upstream authors.
4. **Log Entry:** Every external theme must have a corresponding entry in this log and in the `THIRD-PARTY-NOTICES.md` of each editor package.

---

## Log Entries

## Best Theme - Tokyo Night Tailored

- **Project:** Tokyo Night Dark Enhanced, itself based on Tokyo Night
- **Variant / Flavor:** Dark
- **Upstream Repository:** <https://github.com/Venage5603/Tokyo-Night-Dark-Enhanced>, <https://github.com/enkia/tokyo-night-vscode-theme>
- **Original Author(s):** Enkia; Andrew X. Shah / Venage5603
- **License:** MIT License
- **Category:** Modified / Normalized
- **Modifications:**
  - Syntax colours reassigned by role, so a function, parameter or type looks the same in every language (`themes/roles.json`).
  - Ported to Zed and Neovim with the same colours.
- **License Text:**
  ```text
  MIT License

  Copyright (c) 2018-present Enkia
  Copyright (c) 2022 Andrew X. Shah
  Copyright (c) 2025 Venage5603

  Permission is hereby granted, free of charge, to any person obtaining a copy
  of this software and associated documentation files (the "Software"), to deal
  in the Software without restriction, including without limitation the rights
  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
  copies of the Software, and to permit persons to whom the Software is
  furnished to do so, subject to the following conditions:

  The above copyright notice and this permission notice shall be included in all
  copies or substantial portions of the Software.

  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
  SOFTWARE.
  ```

---

## Best Theme - Catppuccin Mocha Tailored

- **Project:** Catppuccin for VS Code
- **Variant / Flavor:** Mocha
- **Upstream Repository:** <https://github.com/catppuccin/vscode>, <https://github.com/catppuccin/catppuccin>
- **Original Author(s):** Catppuccin
- **License:** MIT License
- **Category:** Modified / Normalized
- **Modifications:**
  - Syntax colours reassigned by role, so a function, parameter or type looks the same in every language (`themes/roles.json`).
  - Ported to Zed and Neovim with the same colours.
- **License Text:**
  ```text
  MIT License

  Copyright (c) 2021 Catppuccin

  Permission is hereby granted, free of charge, to any person obtaining a copy
  of this software and associated documentation files (the "Software"), to deal
  in the Software without restriction, including without limitation the rights
  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
  copies of the Software, and to permit persons to whom the Software is
  furnished to do so, subject to the following conditions:

  The above copyright notice and this permission notice shall be included in all
  copies or substantial portions of the Software.

  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
  SOFTWARE.
  ```

---

### Template for New Entries

```markdown
## [Theme Name]

- **Project:** <Upstream Project Name>
- **Variant / Flavor:** <e.g., Mocha / Dark>
- **Upstream Repository:** <https://github.com/org/repo>
- **Original Author(s):** <Author Name / Organization>
- **License:** <e.g., MIT License>
- **Category:** <Upstream (Unmodified) | Modified>
- **Modifications:**
  - [None (if Upstream)]
  - [List specific changes if Modified, e.g., semantic token harmonization, background lightness adjustment, etc.]
- **License Text:**
  ```text
  [Paste original copyright notice and license text here]
  ```
```
