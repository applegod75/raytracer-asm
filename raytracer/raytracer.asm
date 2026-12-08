org 0x8000

; for all of this file (and its includes), es and di are callee saved.
; All other registers are volatile.
; note: all floats and vectors are non-volatile, apart from flt_rtn
; The general calling convention follows:
; Arguments in ax, bx, stk. Return in ax
; you push to the stack in order of arguments. Say you need to call
; a function like: foo(..., 1, 2, 3), where 1, 2, and 3 all need to
; be pushed to the stack, you would do that in order of:
; push 1; push 2; push 3;
;
; Every function must be documented by the following template:
;
; ==========================================================================
; leaf|nonleaf (if the function calls any other function, write nonleaf)
;
; expects n arguments
; returns 1 value|returns nothing
;
; arguments: (if the function takes any arguments)
;	> ax: [the type of value that should be in ax]
;	> bx: [the type of value that should be in bx]
;	> 00: [the first stack argument]
;	> 01: [the second stack argument]
;	... (and so on)
;
; returns [the type of value the function will return]
;
; note:
; 	(any possible note you might need to leave about some weird behaviour of your function)
;
; [description] (a short description of what the function actually does, generally one line)
; ==========================================================================
;
; Every label that should not be jumped to or called (unless there is a clear explanarion, like the _entry and _start labels)
; must be prefixed with an underscore. This includes labels that are used as loops.
; Any label used only within a function itself should also be prefixed with the function name.
; Thus, if you have a function `foo` and need to write a loop in it, you would name its label: _foo_loop

_entry:
	jmp long _start


%include "vec3.asm"
%include "float.asm"


; because I'm in 16b rm, I have to use some preallocated memory to store all my floats in
vec0_x: dd 0.0
vec0_y: dd 0.0
vec0_z: dd 0.0

vec1_x: dd 0.0
vec1_y: dd 0.0
vec1_z: dd 0.0

vec2_x: dd 0.0
vec2_y: dd 0.0
vec2_z: dd 0.0

vec3_x: dd 0.0
vec3_y: dd 0.0
vec3_z: dd 0.0

vec4_x: dd 0.0
vec4_y: dd 0.0
vec4_z: dd 0.0

flt0: dd 0.0
flt1: dd 0.0
flt2: dd 0.0
flt3: dd 0.0
flt4: dd 0.0
flt_rtn: dd 0.0


_start:
	finit ; initialize the FPU (the cpu segment that will be doing all floating point mathematics)


times 4096 - $ + _start db 0
