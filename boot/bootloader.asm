org 0x7c00

start:
	jmp short main
	times 33 db 0

main:
	mov ax, 0
	mov ds, ax
	mov ah, 42h
	mov si, DAP

	int 13h ; read from disk
	
	jmp short setup_graphics

DAP:
	db 0x10 	; size of DAP (should be 0x10)
	db 0x00		; should always be 0
	dw 0x02		; amount of sectors to read
	dw 0x0800	; memory to write to
	dw 0x0000	; memory to write to
	dq 0x0001	; sector to start reading


setup_graphics:
	mov ah, 0
	mov al, 12h
	
	int 10h ; set the video mode to VGA 680 * 480, 16 color.

	mov ax, 0xA000
	mov es, ax
	xor ax, ax
	mov short [es:0x0000], 0xFF

hang:
	jmp short hang


times 510 - $ + start db 0
dw 0xaa55
