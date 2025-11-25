; ese.asm
; massimo fra 2 numeri

STARTPGM	= 0xee00    		; L'inizio dell'ipotetica ROM  
RESETVECT	= 0xfffe    		; La posizione del vettore di reset (punt a prima riga da eseguire)
STARTDATI	= 0b10000000		; Inizio area dati (primo indirizzo di RAM disponibile) indirizzo esad = 80
								; le pseudo istruzioni sul come tradurre sono precedute dal simbolo punto
								
								
		.area	DATI (ABS)		; tutti i .area DATI verranno messi insieme 
		.org	STARTDATI		; indirizzo da cui parte l'area di definizione DATI
;
MAX:	.blkb 	1
;
VETT: 	.blkb 5
;
		.area   PROGRAMMA (ABS)
		.org    STARTPGM		;inizio area PROGRAMMA (il nome PROGRAMMA è scelto liberamente)
;
VETT_2: .byte 0x06					;vettore di 3 celle
		.byte 0x03					;con dati costanti esadecimali
		.byte 0x04
		.byte 0x09
		.byte 0x07
;
MAIN:	LDX #0 	
		LDA #0
		STA MAX					;Inizializzo registro indice X al valore 0
		  				
;		
COPIA: 	LDA VETT_2,X 
		STA VETT,X 
		INCX 
		CBEQX #5, INIZIALIZZAZIONE
		BRA COPIA 

;
INIZIALIZZAZIONE: LDX #0
;
LOOP: 	LDA VETT,X
		CMP MAX					
		BGT  MAX_T0
		INCX
		CBEQX #5, FINE 
		BRA LOOP
		 
;
MAX_T0: STA MAX
		INCX
		CBEQX #5, FINE 
		BRA LOOP
;
FINE:	BRA FINE				; Loop infinito per fermare il programma
;
	.area   RESET (ABS)
	.org    RESETVECT			;inizio area RESET (il nome RESET è scelto liberamente)
	.word   MAIN				; alloca 2 byte con valore MAIN (locazione iniziale del prg)
	
