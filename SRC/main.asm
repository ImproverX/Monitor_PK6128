L_MON:	.EQU	08000h+04000h
	.ORG	00100h
START:	DI
	XRA  A
	OUT	010h
	OUT	011h
	MVI  A, 033h	; ОЗУ: Банк 0, Банк 2
	OUT     00Eh	; режим ОЗУ
	LXI SP,	08000h
	LXI  B, L_PAK	; откуда
	LXI  D, L_MON	; куда
	CALL	UNPACK	; распаковка
	JMP	L_MON
;
	.db "-= (c) Ларин "
	.db "Юрий aka IMPROVER"
	.db " =- 03/12/2026 "
;
UNPACK:
	#include lzo28_s.asm
L_PAK:	.end
	
