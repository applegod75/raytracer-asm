
; leaf
; expects 1 argument
; returns 2 values
;
; arguments:
; 	> ax: the index of the vector
;
; return values:
;	> di: the memory address of the vector
;	> es: always 0
;
; returns the actual address of a vector by its index
vec3_index_to_address:
	mul ax, 4 * 3 ; 4 bytes per float, 3 floats per vector.
	add ax, vec0_x ; depends on a symbol in raytracer/raytracer.asm, look there for explanation
	mov di, ax
	xor ax, ax
	mov es, ax

	ret

; nonleaf
; expects 1 argument
; returns nothing
;
; arguments:
;	> ax: the vector to zero out
;
; zeros out whichever vec3 you specify
vec3_zero:
	push di
	push es

	call vec3_index_to_address

	mov word [es:di], 0
	add di, 2
	mov word [es:di], 0
	add di, 2
	mov word [es:di], 0
	add di, 2
	mov word [es:di], 0
	add di, 2
	mov word [es:di], 0
	add di, 2
	mov word [es:di], 0
	
	pop es
	pop di	
	ret

; nonleaf
; expects 2 arguments
; returns nothing
;
; arguments:
;	> ax: The first operand, and destination
;	> bx: The second operand
;
; adds two vectors together
vec3_add:
	push di
	push es	
	push ax
	mov ax, bx
	pop bx

	call vec3_index_to_address

	; load the operand vector into the FPU
	fld dword [es:di]
	add di, 4
	fld dword [es:di]
	add di, 4
	fld dword [es:di]

	mov ax, bx ; get vec1's index
	call vec3_index_to_address
	add di, 8 ; start on vec1.z because vec2.z is on top of the fpu stack
	
	fadd dword [es:di]
	fstp dword [es:di]

	sub di, 4
	fadd dword [es:di]
	fstp dword [es:di]

	sub di, 4
	fadd dword [es:di]
	fstp dword [es:di]

	pop es
	pop di
	ret

; nonleaf
; expects 2 arguments
; returns nothing
;
; arguments:
; 	> ax: the destination vector
;	> bx: the operand float
;
; multiplies a vector and a float with eachother
vec3_mul:
	push di
	push es

	; move ax to bx and bx to ax
	push ax
	mov ax, bx
	pop bx

	; load operand to fpu
	; I do this three times to allow me to reuse the same float value every time.
	; Otherwise the result of the fmul operation would be persistent
	call flt_index_to_address
	fld dword [es:di]
	fld dword [es:di]
	fld dword [es:di]
	
	; multiply every part of the vector with the float and write the result back to the vector
	mov ax, bx
	call vec3_index_to_address

	; pop the result value to not multiply following values with a stale operand
	fmul dword [es:di]
	fstp dword [es:di]
	
	add di, 4
	fmul dword [es:di]
	fstp dword [es:di]
	
	add di, 4
	fmul dword [es:di]
	fstp dword [es:di]

	pop es
	pop di
	ret

integer_one: dd 1

; nonleaf
; expects 2 arguments
; returns nothing
;
; arguments:
;	> ax: the vector
;	> bx: the float to divide the vector by
;
; divides a vector by a float
vec3_div:
	push di
	push es
	
	push ax
	mov ax, bx
	pop bx
	
	; this sets the float that was passed in to 1 divided by the operand float
	; I do this so I can now just multiply the vector by  this value and
	; get the same result as if I used division
	call flt_index_to_address

	; registers:
	; ax = clobbered (0), bx = vec3*, top of stack = float index
	fild dword [integer_one]
	fdiv dword [es:di]
	fstp dword [flt_rtn]

	mov ax, bx
	mov bx, 5

	; registers:
	; ax = vec3 index, bx = float index, top of stack = empty (technically es because of conventions)
	call vec3_mul
	
	pop es
	pop di
	ret
	

; nonleaf
; expects 1 argument
; returns nothing
;
; arguments:
;	> ax: the index of the vector to calculate the length squared of
;
; this sets flt_rtn (index 5) to whatever the length squared of the given vec3 is
vec3_length_squared:
	push di
	push es

	call vec3_index_to_address
	
	fld dword [es:di]
	fmul ST0
	add di, 4
	
	fld dword [es:di]
	fmul ST0
	add di, 4
	
	fld dword [es:di]
	fmul ST0

	faddp ST1, ST0
	faddp ST1, ST0
	

	mov ax, 5
	call flt_index_to_address
	fstp dword [es:di]

	pop es
	pop di
	ret

; nonleaf
; expects 1 argument
; returns nothing
;
; arguments:
; 	> ax: the index of the vector to calculate the length of
;
; this sets flt_rtn (index 5) to whatever the length of the given vec3 is
vec3_length:
	push di
	push es

	; move the length^2 into flt_rtn (index 5)
	call vec3_length_squared
	
	mov ax, 5
	call flt_index_to_address
	
	fld dword [es:di]
	fsqrt
	fstp dword [es:di]

	pop es
	pop di
	ret

; nonleaf
; expects 2 arguments
; returns nothing
;
; arguments:
; 	> ax: vector 1
;	> bx: vector 2
;
; sets flt_rtn to the dot product of the two vectors
vec3_dot:
	push di
	push es

	call vec3_index_to_address
	fld dword [es:di]
	add di, 4
	fld dword [es:di]
	add di, 4
	fld dword [es:di]

	mov ax, bx
	call vec3_index_to_address

	fmul ST2, dword [es:di]
	add di, 4
	
	fmul ST1, dword [es:di]
	add di, 4

	fmul ST0, dword [es:di]

	faddp ST1, ST0
	faddp ST1, ST0
	
	mov ax, 5
	call flt_index_to_address

	fstp dword [es:di]

	pop es
	pop di
	ret
