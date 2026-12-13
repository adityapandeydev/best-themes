;; extends
; @best_themes.* captures have no meaning outside this colorscheme, so other themes are unaffected.

(attribute "@" @best_themes.attribute (#set! priority 101))
(attribute name: (identifier) @best_themes.attribute (#set! priority 101))

((constructor_name) @best_themes.type
  (#any-of? @best_themes.type "Ok" "Error")
  (#set! priority 101))
