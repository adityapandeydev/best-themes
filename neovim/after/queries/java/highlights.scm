;; extends
; @best_themes.* captures have no meaning outside this colorscheme, so other themes are unaffected.

(package_declaration (_) @best_themes.namespace (#set! priority 101))
(import_declaration (scoped_identifier scope: (_) @best_themes.namespace (#set! priority 101)))

(constructor_declaration name: (identifier) @best_themes.function (#set! priority 101))
(enum_constant name: (identifier) @best_themes.enumMember (#set! priority 101))

(annotation_type_declaration "@interface" @best_themes.keyword (#set! priority 101))
(annotation_type_declaration name: (identifier) @best_themes.attribute (#set! priority 101))
