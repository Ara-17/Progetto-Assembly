; ese.asm
; massimo fra 2 numeri

STARTPGM	= 0xee00    		; L'inizio dell'ipotetica ROM  
RESETVECT	= 0xfffe    		; La posizione del vettore di reset (punt a prima riga da eseguire)
STARTDATI	= 0b10000000		; Inizio area dati (primo indirizzo di RAM disponibile) indirizzo esad = 80
								; le pseudo istruzioni sul come tradurre sono precedute dal simbolo punto
								
								
		.area	DATI (ABS)		; tutti i .area DATI verranno messi insieme 
		.org	STARTDATI		; indirizzo da cui parte l'area di definizione DATI
;
AA:		.blkb 	1				; definisco tre variabili scalari AA BB CC (alloco spazio)
BB:		.blkb 	1				; blkb definisce blocco di byte non iniz. (nell'esempio 1 byte)
MAX:	.blkb 	1
;
		.area   PROGRAMMA (ABS)
		.org    STARTPGM		;inizio area PROGRAMMA (il nome PROGRAMMA è scelto liberamente)
;
MAIN:	LDA	#128			        ;LoaDA mette in A (registro accumulatore) il valore 129 
		STA AA				    ;SToreA mette in AA il valore che trova nell'accumulatore A --> AA=129
		LDA #8					;LoaDA mette in A (registro accumulatore) il valore 1 
		STA BB	  				;SToreA mette in BB il valore che trova nell'accumulatore A --> BB=1
;		
		LDA AA
		CMP BB
		BEQ  MAX0				;LoaDA mette in A (registro accumulatore) il valore AA (129)
		BGT  MAX_T0				;aggiunge il valore BB (1) in A (registro accumulatore) che avrà quindi valore 130
		BRA  MAX_L0				;SToreA mette in CC il valore che trova nell'accumulatore A --> CC=1  (CC=AA+BB)
;
MAX0:	LDA AA
		STA MAX	
		BRA FINE	
;
MAX_T0: LDA AA
		STA MAX
		BRA FINE
;
MAX_L0: LDA BB
		STA MAX
;
FINE:	BRA FINE				; Loop infinito per fermare il programma
;
	.area   RESET (ABS)
	.org    RESETVECT			;inizio area RESET (il nome RESET è scelto liberamente)
	.word   MAIN				; alloca 2 byte con valore MAIN (locazione iniziale del prg)
	
