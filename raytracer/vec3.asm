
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
	add ax, vec0_x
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
;	> bx: the operand vector
;
; multiplies two vectors by eachother
vec3_mul:
	push di
	push es
	push ax
	mov ax, bx
	pop bx
	
	call vec3_index_to_address
	fld dword [es:di]
	add di, 4
	fld dword [es:di]
	add di, 4
	fld dword [es:di]

	mov ax, bx
	call vec3_index_to_address
	add di, 8

	fmul dword [es:di]
	fstp dword [es:di]
	
	sub di, 4
	fmul dword [es:di]
	fstp dword [es:di]
	
	sub di, 4
	fmul dword [es:di]
	fstp dword [es:di]

	pop es
	pop di
	ret


