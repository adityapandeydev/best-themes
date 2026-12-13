;; extends
; @best_themes.* captures have no meaning outside this colorscheme, so other themes are unaffected.

(enum_declaration (container_field name: (identifier) @best_themes.enumMember) (#set! priority 101))
(error_set_declaration (identifier) @best_themes.variable (#set! priority 101))
; Enum literals: .idle
(field_expression . "." . member: (identifier) @best_themes.enumMember (#set! priority 101))
; ...but .id in .{ .id = id } is a field
(initializer_list
  (assignment_expression
    left: (field_expression . "." . member: (identifier) @best_themes.variable))
  (#set! priority 102))

; VS Code treats these as operators, not punctuation
(["." ":"] @best_themes.operator (#set! priority 101))
