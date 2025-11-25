; ese.asm
; ordinare un array

STARTPGM	= 0xee00    		; L'inizio dell'ipotetica ROM  
RESETVECT	= 0xfffe    		; La posizione del vettore di reset (punt a prima riga da eseguire)
STARTDATI	= 0b10000000		; Inizio area dati (primo indirizzo di RAM disponibile) indirizzo esad = 80
								; le pseudo istruzioni sul come tradurre sono precedute dal simbolo punto
								
								
		.area	DATI (ABS)		; tutti i .area DATI verranno messi insieme 
		.org	STARTDATI		; indirizzo da cui parte l'area di definizione DATI
;
VETT:	.blkb 8
ENDVETT:
I:    	.blkb 1
J:    	.blkb 1
TEMP:	.blkb 1
;
		.area   PROGRAMMA (ABS)
		.org    STARTPGM		;inizio area PROGRAMMA (il nome PROGRAMMA è scelto liberamente)
;
VETT2:  .byte   8     
		.byte   7            
		.byte   6 
		.byte   5
		.byte   4 
		.byte   3 
		.byte   2
		.byte   1
;
MAIN:	
		LDX #0
;
LOOP:	CBEQX #8,S
		LDA VETT2,X
		STA VETT,X
		INCX
		BRA LOOP
;
S:
		LDX #0
		MOV #7,I
;
;for(intouter=size-1;  outer > 0; outer--){
FOR:    LDA *I    
		CMP #0    
		BEQ FINE
		MOV #0,J
		BRA FOR2   
		BRA AUMENTO
;
;for(intinner=0; inner < outer; inner++) {
FOR2:   LDA I 
		CMP J   
		BEQ AUMENTO
		LDX J
;if( data[inner] > data[inner+1] )    
		LDA VETT,X
		INC X
		CMP VETT,X
		BGT SCAMBIO
		BRA AUMENTO2
;
SCAMBIO:		
;temp = data[inner];
		DEC X
		LDA VETT,X
		STA TEMP
;data[inner] = data[inner+1];
		INC X
		LDA VETT,X
		DEC X
		STA VETT,X
;data[inner+1] = temp;
		LDA TEMP
		INC X
		STA VETT,X
		BRA AUMENTO2
;
AUMENTO:
		DEC I
		BRA FOR
;
AUMENTO2:
		INC J   
		BRA FOR2
;
FINE:	BRA FINE				; Loop infinito per fermare il programma
;
	.area   RESET (ABS)
	.org    RESETVECT			;inizio area RESET (il nome RESET è scelto liberamente)
	.word   MAIN				; alloca 2 byte con valore MAIN (locazione iniziale del prg)
