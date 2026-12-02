org 0x8000

_entry:
	jmp long _start

%include "vec3.asm"

_start:
	finit ; initialize the FPU (the cpu segment that will be doing all floating point mathematics)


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



times 1024 - $ + _start db 0
