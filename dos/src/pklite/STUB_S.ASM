; PKLITE v1.15 small-model "extra" (-e) decompression stub (reconstructed source).
; Assembled with Borland TASM 3.0; encrypted backwards from STUBEND by pklite115.py.
	include	PARAMS.INC
code	segment	para public 'CODE'
	assume	cs:code,ds:code
	org	100h
start:
	mov	ax, TOTALPARAS
	mov	dx, PACKEDPARAS
	db	05h, 00h, 00h		; add ax, 0 (imm16 form)
	cmp	ax, word ptr ds:[2]
	jb	short L12a
	mov	ah, 9
	mov	dx, offset msg
	int	21h
	int	20h
msg	db	'Not enough memory$'
L12a:
	sub	ax, 20h
	mov	ss, ax
	sub	ax, 1ah
	push	ax
	push	dx
	mov	cx, (offset stubend - offset decrypt_start) / 2 + 2
	mov	si, offset stubend
	mov	di, si
	std
	nop
L13e:
	dec	cx
	je	short decrypt_start
	lodsw
	xchg	dx, ax
	xor	ax, dx
	stosw
	jmp	short L13e

decrypt_start:
	pop	dx
	pop	es
	push	es
	mov	cx, (offset stubend - offset reloc) / 2 + 1
	xor	di, di
	push	di
	mov	si, offset reloc
	cld
	rep	movsw
	retf

;---- Relocated to high memory (CS:0000) ----
reloc:
	std
	mov	bx, ds
	push	bx
	db	81h, 0c3h		; add bx, 30h (imm16 form)
	dw	30h
	add	bx, dx
	mov	bp, cs
	mov	ax, dx
	and	ah, 0fh
	mov	cl, 4
	mov	si, dx
	shl	si, cl
	mov	cx, si
	shr	cx, 1
	dec	si
	dec	si
	mov	di, si
	sub	bp, ax
	sub	bx, ax
	mov	es, bp
	mov	ds, bx
	rep	movsw
	cld
	mov	ds, bp
	pop	es
	push	es
	mov	di, 100h
	xor	si, si
	lodsw
	xchg	bp, ax
	mov	dx, 10h
	mov	word ptr cs:[offset patch_loc - offset reloc], 0c28eh
	jmp	short L1c8
	nop

L19a:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L1d8
L1a0:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L1df
L1a6:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L1ea
L1ac:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L212
L1b2:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L219
L1b8:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L220
L1be:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jb	short L1cf
L1c4:
	lodsb
	xor	al, dl
	stosb
L1c8:
	shr	bp, 1
	dec	dx
	je	short L1be
	jae	short L1c4
L1cf:
	xor	cx, cx
	xor	bx, bx
	shr	bp, 1
	dec	dx
	je	short L19a
L1d8:
	rcl	bx, 1
	shr	bp, 1
	dec	dx
	je	short L1a0
L1df:
	rcl	bx, 1
	test	bx, bx
	je	short L1fc
	shr	bp, 1
	dec	dx
	je	short L1a6
L1ea:
	rcl	bx, 1
	cmp	bl, 6
	jb	short L1fc
	shr	bp, 1
	dec	dx
	jne	short L1fa
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L1fa:
	rcl	bx, 1
L1fc:
	mov	cl, byte ptr cs:[bx + offset lentab - offset reloc]
	cmp	cl, 10
	je	short L27b
L206:
	xor	bx, bx
	cmp	cx, 2
	je	short L237
	shr	bp, 1
	dec	dx
	je	short L1ac
L212:
	jb	short L237
	shr	bp, 1
	dec	dx
	je	short L1b2
L219:
	rcl	bx, 1
	shr	bp, 1
	dec	dx
	je	short L1b8
L220:
	rcl	bx, 1
	shr	bp, 1
	dec	dx
	jne	short L22b
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L22b:
	rcl	bx, 1
	cmp	bl, 2
	jae	short L248
L232:
	mov	bh, byte ptr cs:[bx + offset offtab - offset reloc]
L237:
	lodsb
	mov	bl, al
	push	si
	mov	si, di
	sub	si, bx
	push	ds
	push	es
	pop	ds
	rep	movsb
	pop	ds
	pop	si
	jmp	short L1c8

L248:
	shr	bp, 1
	dec	dx
	jne	short L251
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L251:
	rcl	bx, 1
	cmp	bl, 8
	jb	short L232
	shr	bp, 1
	dec	dx
	jne	short L261
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L261:
	rcl	bx, 1
	cmp	bl, 17h
	jb	short L232
	shr	bp, 1
	dec	dx
	jne	short L271
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L271:
	rcl	bx, 1
	and	bx, 0dfh
	xchg	bl, bh
	jmp	short L237

L27b:
	lodsb
	add	cl, al
	adc	ch, 0
	cmp	al, 0ffh
	jne	short L206

	pop	bx
	mov	bp, bx
	add	bx, 10h
	mov	dx, bx
patch_loc:
	mov	es, dx
	lodsw
	inc	ax
	je	short L2a5
	dec	ax
	je	short L29f
	xchg	cx, ax
	nop
L298:
	lodsw
	xchg	di, ax
	add	word ptr es:[di], bx
	loop	L298
L29f:
	add	dx, 0fffh
	jmp	short patch_loc
L2a5:
	lodsw
	add	ax, bx
	xchg	dx, ax
	lodsw
	cli
	mov	ss, dx
	mov	sp, ax
	sti
	lodsw
	add	bx, ax
	push	bx
	lodsw
	push	ax
	mov	es, bp
	mov	ds, bp
	mov	word ptr ds:[5ch], 4b50h
	xor	ax, ax
	mov	bx, ax
	mov	cx, ax
	mov	dx, ax
	mov	bp, ax
	mov	si, ax
	mov	di, ax
	retf

lentab	db	3, 0, 2, 10, 4, 5, 0, 0, 0, 0, 0, 0, 6, 7, 8, 9
offtab	db	1, 2, 0, 0, 3, 4, 5, 6, 0, 0, 0, 0, 0, 0, 0, 0
	db	7, 8, 9, 10, 11, 12, 13
stubend	dw	XORSEED
code	ends
	end	start
