;; extends

;; built-in procedures
((identifier) @keyword
  (#any-of? @keyword
    "context"
    "size_of"
    "type_of"
    "type_info"
    "is_constant"
    "initializer_of"))

;; Type instead of Keyword
(["struct" "union" "enum" "enum_flags"] @type
  (#set! priority 110)) ;; > @keyword 100

;; Invalid random inputs
((declaration
  name: (identifier) @jai.plain
  .
  (ERROR))
  (#set! priority 120))

((note) @jai.note
  (#set! priority 130))

; ((identifier) @type
;   (#match? @type "^[A-Z][A-Za-z0-9_]*$")
;   (#set! priority 110))


; e.g. (table *Data, key: table.Key_Type, value: table.Value_Type)
((member_type
   . (identifier) @variable)
 (#set! priority 110))
