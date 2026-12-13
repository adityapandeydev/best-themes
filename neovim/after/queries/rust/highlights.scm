;; extends
; @best_themes.* captures have no meaning outside this colorscheme, so other themes are unaffected.

; Attributes: #[derive(Debug)], #![allow(dead_code)]
(attribute_item "#" @best_themes.attribute (#set! priority 101))
(inner_attribute_item ["#" "!"] @best_themes.attribute (#set! priority 101))
(attribute (identifier) @best_themes.attribute (#set! priority 101))
(attribute (scoped_identifier name: (identifier) @best_themes.attribute) (#set! priority 101))
(attribute arguments: (token_tree [(identifier) (primitive_type)] @best_themes.attribute) (#set! priority 101))

; Enum variants: where they are declared, and Type::Variant where they are used
(enum_variant name: (identifier) @best_themes.enumMember (#set! priority 101))
((scoped_identifier
  path: [(identifier) @_type (scoped_identifier name: (identifier) @_type)]
  name: (identifier) @best_themes.enumMember)
  (#lua-match? @_type "^%u")
  (#lua-match? @best_themes.enumMember "^%u.*%l")
  (#set! priority 101))
((identifier) @best_themes.enumMember
  (#any-of? @best_themes.enumMember "Some" "None" "Ok" "Err")
  (#set! priority 101))

(lifetime "'" @best_themes.lifetime (#set! priority 101))
(lifetime (identifier) @best_themes.lifetime (#set! priority 101))

; VS Code treats these as operators, not punctuation
(["." ":" "::" "->" "=>"] @best_themes.operator (#set! priority 101))
(closure_parameters "|" @best_themes.operator (#set! priority 101))
