
; leaf
; expects 1 argument
; returns 2 values
;
; arguments:
;	> ax: the index of the float
;
; return values:
;	> di: the memory address of the float
;	> es: always 0
;
; returns the actual address of a float by its index
flt_index_to_address:
	mul ax, 4 ; 4 bytes per float
	add ax, flt0 ; depends on a symbol in raytracer/raytracer.asm, look there for explanation
	mov di, ax
	xor ax, ax
	mov es, ax
	
	ret

; nonleaf
; expects 2 arguments
; returns nothing
;
; arguments:
;	> ax: the index of the destination float
;	> bx: the index of the source float
;
; copies a float from the source to the destination
flt_copy:
	push di
	push es

	; swaps ax and bx
	push ax
	mov ax, bx
	pop bx

	call flt_index_to_address ; get address of source float
	; load source float to to cx and dx
	mov cx, word [es:di]
	add di, 2
	mov dx, word [es:di]
	
	mov ax, bx
	call flt_index_to_address ; get address of destination float
	; load source float to destination float
	mov word [es:di], cx
	add di, 2
	mov word [es:di], dx

	pop es
	pop di
	ret	
