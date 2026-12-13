;; extends
; @best_themes.* captures have no meaning outside this colorscheme, so other themes are unaffected.

; Members of Enum classes
((class_definition
  superclasses: (argument_list (identifier) @_base)
  body: (block (expression_statement (assignment left: (identifier) @best_themes.enumMember))))
  (#any-of? @_base "Enum" "IntEnum" "StrEnum" "Flag" "IntFlag")
  (#set! priority 101))

((function_definition name: (identifier) @best_themes.function)
  (#any-of? @best_themes.function "__init__" "__new__")
  (#set! priority 101))

(format_specifier) @best_themes.formatSpecifier
