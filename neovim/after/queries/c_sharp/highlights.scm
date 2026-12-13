;; extends
; @best_themes.* captures have no meaning outside this colorscheme, so other themes are unaffected.

(enum_member_declaration name: (identifier) @best_themes.enumMember (#set! priority 101))

; VS Code treats these as operators, not punctuation
(["." ":"] @best_themes.operator (#set! priority 101))
