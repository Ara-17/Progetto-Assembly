; ese.asm
; confronta OK (messo in A) con ERR  ->>> salta x maggiore uguale non salta ma salta per minore
; autore: Stefano Salvi
; CCR:
; V x x H I N Z C
;
; DISPLAY:
;  DB4       15          PTB0
;  DB5       14          PTB1
;  DB6       11          PTB2
;  DB7       10          PTB3
;
;  EN_LCD    3           PTB6                LED Verde
;  RS_LCD    5           PTA4                LED Giallo
;
;  S5        2           PTB7                Pulsante centrale
;
;     PTA   ???G????
;     PTB   TV??RRRR
;
STARTPGM  = 0xee00    ; L'inizio dell'ipotetica ROM
RESETVECT = 0xfffe    ; La posizione del vettore di reset
STARTDATI = 0x80    ; Inizio area dati


PTA             =       0x0000  ;DDRA [determinerà quali bit di porta A sono in input (0) e quali in output (1)]
PTB             =       0x0001	;DDRB [determinerà quali bit di porta B sono in input (0) e quali in output (1)]
DDRA            =       0x0004  
DDRB            =       0X0005
PTAPUE          =       0X000B
PTBPUE          =       0X000C
CONFIG2         =       0x001e
CONFIG1         =       0x001f
;

    .area DATI (ABS)
    .org  STARTDATI

; Mettere qui le variabili
I:	.blkb 1
J:	.blkb 1
K:	.blkb 1

MASK_AZZERA_PTB =  0b10110000

MASK_ACCENDO_PTB = 0b01001111

MASK_AZZERA_PTA =  0b11101111

MASK_ACCENDO_PTA = 0b00010000

    .area   PROGRAMMA (ABS)
    .org    STARTPGM


DO_WHILE:	

PREMUTO:	BRCLR	#7,*PTB,PREMUTO

RILASCIATO:	BRSET	#7,*PTB,RILASCIATO

			RTS

;DO_WHILE:	MOV #2, *I
;			CLR *J
;			CLR *K
			
;DO_WHILE_1: DBNZ *K, DO_WHILE_1
;			DBNZ *J, DO_WHILE_1
;			DBNZ *I, DO_WHILE_1
;			RTS
			
;DO_WHILE_1:	
;DO_WHILE_2:	
;DO_WHILE_3: 
;			DBNZ *K, DO_WHILE_3
;			DBNZ *J, DO_WHILE_2
;			DBNZ *I, DO_WHILE_1
;			RTS

VETT:   .byte 0b00001111					;vettore di 3 celle
		.byte 0b00010110					;con dati costanti esadecimali
		.byte 0b01001001
		.byte 0b01011010
		.byte 0b00000101
		.byte 0b00011000
		.byte 0b01000101
		.byte 0b01011010
;	

MAIN:
; ***********************
; Setup processore e porte di I/O
; ***********************
        MOV     #0x31,*CONFIG1  ; LVIRSTD, VIPWRD, COPD
        CLR     *CONFIG2        ; Tutti i flag spenti
        
        MOV     #0x00,*PTA      ; PTA (la porta A ha un solo led, quello giallo, in bit posizione 4 e quindi lo imposto a 1 --> 0010000)
        MOV     #0x10,*DDRA     ; PTA4 impostata in output (ora si accende il LED Giallo) 
        MOV     #0x00,*PTAPUE   ; Disattiva tutte le resistenze di pull-up sugli ingressi
        
        MOV     #0x00,*PTB      ; PTB (la porta B ha 5 led, 4 rossi in pos 0 1 2 3 e uno verde in posizione 6, che imposto a 1 --> 01001111)
        MOV     #0x4f,*DDRB     ; PTB6 e PTB0-3 in output (ora si accendono i led rossi e il led verde)      
        MOV     #0x80,*PTBPUE   ; Attiva le resistenze di pull-up sul tasto
        
        LDA #0
        

INIZIALIZZAZIONE: LDX #0
  
CONFRONTO:

		LDA *PTB
		
		AND #MASK_AZZERA_PTB
		
		STA *PTB

		LDA VETT,X
		
		AND #MASK_ACCENDO_PTB
		
		ORA *PTB
        
        STA *PTB		
        
        LDA *PTA
		
		AND #MASK_AZZERA_PTA
		
		STA *PTA

		LDA VETT,X
		
		AND #MASK_ACCENDO_PTA
		
		ORA *PTA
        
        STA *PTA
        
        BSR DO_WHILE
        
        INC X
        
        CBEQX #8, INIZIALIZZAZIONE 
        
        BRA CONFRONTO

;
  .area   RESET (ABS)
  .org    RESETVECT
  .word   MAIN


;01001111
;01001111
;01011111
