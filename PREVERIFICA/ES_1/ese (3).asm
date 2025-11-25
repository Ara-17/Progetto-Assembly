;#define	N	4

;int vett[N];
;int i;
;int somma;

;void main(){
;	i=0;
;	somma=0;
;	do{
;		vett(i)=i*2;
;		somma+=vett(i);
;		i++;
;	}while(i<N);
;}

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
N 				= 		4
;

    .area DATI (ABS)
    .org  STARTDATI

; Mettere qui le variabili



I:		.blkb 1
SOMMA:	.blkb 1

VETT: 	.blkb N

MAIN:	CLR I
		CLR SOMMA

DO_WHILE:	LDX I
			LDA I
			ADD I
			STA VETT,X
			LDA SOMMA
			ADD VETT,X
			STA SOMMA
			INC I
			LDA I
			CMP #N
			BLT DO_WHILE

FINE:		BRA FINE				; Loop infinito per fermare il programma
;
	.area   RESET (ABS)
	.org    RESETVECT			;inizio area RESET (il nome RESET è scelto liberamente)
	.word   MAIN				; alloca 2 byte con valore MAIN (locazione iniziale del prg)
