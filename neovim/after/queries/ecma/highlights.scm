;; extends
; @best_themes.* captures have no meaning outside this colorscheme, so other themes are unaffected.

; Only this and super are "self". Globals are plain variables.
((identifier) @best_themes.variable
  (#any-of? @best_themes.variable "arguments" "module" "console" "window" "document")
  (#set! priority 101))

((method_definition name: (property_identifier) @best_themes.keyword)
  (#eq? @best_themes.keyword "constructor")
  (#set! priority 101))

; Library classes are types, not primitives
((identifier) @best_themes.type
  (#any-of? @best_themes.type
    "Object" "Function" "Array" "Promise" "Date" "Map" "Set" "WeakMap" "WeakSet" "RegExp" "Error" "Symbol" "Proxy")
  (#set! priority 101))

; VS Code treats these as operators, not punctuation
(["." ":"] @best_themes.operator (#set! priority 101))
