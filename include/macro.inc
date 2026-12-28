# Macros used by the generated core sources (asm/core).
.set fp=64

.macro glabel name
    .global \name
    .type \name, @function
    \name:
.endm
.macro endlabel name
    .size \name, . - \name
.endm
# extra entry point inside a function
.macro alabel name
    .global \name
    \name:
.endm
# jump table target
.macro jlabel name
    .global \name
    \name:
.endm
.macro dlabel name
    .global \name
    .type \name, @object
    \name:
.endm
.macro enddlabel name
    .size \name, . - \name
.endm
