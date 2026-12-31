; PKLITE v1.15 large-model "extra" (-e) decompression stub (reconstructed source).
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
	sub	ax, 26h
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
	db	81h, 0c3h		; add bx, 3ch (imm16 form)
	dw	3ch
	add	bx, dx
	mov	bp, cs
	mov	ax, dx
	and	ah, 0fh
	mov	cl, 4
	mov	si, dx
	shl	si, cl
	shr	dx, cl
	inc	dh
	mov	cx, si
	shr	cx, 1
	dec	si
	dec	si
	mov	di, si
L17b:
	sub	bp, ax
	sub	bx, ax
	mov	es, bp
	mov	ds, bx
	rep	movsw
	mov	ax, 1000h
	mov	ch, 80h
	dec	dh
	jne	short L17b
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
	jmp	short L1e0

L1a6:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L1f0
L1ac:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L1f7
L1b2:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L203
L1b8:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L20e
L1be:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L21a
L1c4:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L234
L1ca:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L23b
L1d0:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jmp	short L242
L1d6:
	lodsw
	xchg	bp, ax
	mov	dl, 10h
	jb	short L1e7
L1dc:
	lodsb
	xor	al, dl
	stosb
L1e0:
	shr	bp, 1
	dec	dx
	je	short L1d6
	jae	short L1dc
L1e7:
	xor	cx, cx
	xor	bx, bx
	shr	bp, 1
	dec	dx
	je	short L1a6
L1f0:
	rcl	bx, 1
	shr	bp, 1
	dec	dx
	je	short L1ac
L1f7:
	rcl	bx, 1
	cmp	bl, 2
	jae	short L226
	shr	bp, 1
	dec	dx
	je	short L1b2
L203:
	rcl	bx, 1
	test	bx, bx
	je	short L221
	shr	bp, 1
	dec	dx
	je	short L1b8
L20e:
	rcl	bx, 1
	cmp	bl, 5
	jb	short L221
	shr	bp, 1
	dec	dx
	je	short L1be
L21a:
	rcl	bx, 1
	cmp	bl, 0ch
	ja	short L29e
L221:
	mov	bl, byte ptr cs:[bx + offset lentab1 - offset reloc]
L226:
	xchg	bx, cx
L228:
	xor	bx, bx
	cmp	cx, 2
	je	short L259
	shr	bp, 1
	dec	dx
	je	short L1c4
L234:
	jb	short L259
	shr	bp, 1
	dec	dx
	je	short L1ca
L23b:
	rcl	bx, 1
	shr	bp, 1
	dec	dx
	je	short L1d0
L242:
	rcl	bx, 1
	shr	bp, 1
	dec	dx
	jne	short L24d
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L24d:
	rcl	bx, 1
	cmp	bl, 2
	jae	short L26b
L254:
	mov	bh, byte ptr cs:[bx + offset offtab - offset reloc]
L259:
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
	jmp	L1e0

L26b:
	shr	bp, 1
	dec	dx
	jne	short L274
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L274:
	rcl	bx, 1
	cmp	bl, 8
	jb	short L254
	shr	bp, 1
	dec	dx
	jne	short L284
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L284:
	rcl	bx, 1
	cmp	bl, 17h
	jb	short L254
	shr	bp, 1
	dec	dx
	jne	short L294
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L294:
	rcl	bx, 1
	and	bx, 0dfh
	xchg	bl, bh
	jmp	short L259

L29e:
	and	bl, 3
	shr	bp, 1
	dec	dx
	jne	short L2aa
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L2aa:
	rcl	bx, 1
	cmp	bl, 5
	jb	short L2c1
	shr	bp, 1
	dec	dx
	jne	short L2ba
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L2ba:
	rcl	bx, 1
	cmp	bl, 0ch
	ja	short L306
L2c1:
	mov	cl, byte ptr cs:[bx + offset lentab2 - 2 - offset reloc]
	cmp	cl, 19h
	je	short L2ce
	jmp	L228
L2ce:
	lodsb
	add	cl, al
	adc	ch, 0
	cmp	al, 0feh
	jae	short L2db
	jmp	L228
L2db:
	push	ax
	lea	bx, [di - 2000h]
	and	di, 0fh
	add	di, 2000h
	mov	cl, 4
	shr	bx, cl
	mov	ax, es
	add	ax, bx
	mov	es, ax
	mov	ax, ds
	mov	bx, si
	and	si, 0fh
	shr	bx, cl
	add	ax, bx
	mov	ds, ax
	pop	ax
	cmp	al, 0ffh
	je	short L32c
	jmp	L1e0

L306:
	and	bl, 3
	shr	bp, 1
	dec	dx
	jne	short L312
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L312:
	rcl	bx, 1
	cmp	bl, 5
	jb	short L324
	shr	bp, 1
	dec	dx
	jne	short L322
	lodsw
	xchg	bp, ax
	mov	dl, 10h
L322:
	rcl	bx, 1
L324:
	mov	cl, byte ptr cs:[bx + offset lentab3 - 2 - offset reloc]
	jmp	L228

L32c:
	pop	bx
	mov	bp, bx
	add	bx, 10h
	mov	dx, bx
patch_loc:
	mov	es, dx
	lodsw
	inc	ax
	je	short L34b
	dec	ax
	je	short L345
	xchg	cx, ax
L33e:
	lodsw
	xchg	di, ax
	add	word ptr es:[di], bx
	loop	L33e
L345:
	add	dx, 0fffh
	jmp	short patch_loc
L34b:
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

lentab1	db	4, 0, 5, 6, 7, 0, 0, 0, 0, 0, 8, 9, 10
lentab2	db	11, 12, 25, 0, 0, 0, 0, 0, 13, 14, 15
lentab3	db	16, 17, 18, 0, 0, 0, 0, 0, 19, 20, 21, 22, 23, 24
offtab	db	1, 2, 0, 0, 3, 4, 5, 6, 0, 0, 0, 0, 0, 0, 0, 0
	db	7, 8, 9, 10, 11, 12, 13
stubend	dw	XORSEED
code	ends
	end	start
