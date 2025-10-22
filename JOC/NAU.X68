; ==============================================================================
; PADDLE MANAGEMENT
; ENMPOSX (W)  (A0)
; ENMPOSY (W) 2(A0)
; ==============================================================================
            
; ------------------------------------------------------------------------------
NAUINIT
; INITIALIZE NAU.
; INPUT    : NONE 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
	;DEFINE X AND Y COORDINATES
            MOVE.W  #SCRHEIGH/2,2(A0)
            MOVE.W  #48,(A0)
            RTS
            
; ------------------------------------------------------------------------------
NAUUPD
; UPDATES THE NAU.
; INPUT    : NONE 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------

            MOVEM.L  A0-A1/D0-D6,-(A7)
            
            ; UPDATE COORDINATE
            MOVE.W  2(A0),D2
            MOVE.W  (A0),D3
            BTST.B  #1,(KBDVAL)
            BEQ     .CHKDWN
            SUB.W   #NAUSPEED,D2
.CHKDWN     BTST.B  #3,(KBDVAL)
            BEQ     .CHKLFT
            ADD.W   #NAUSPEED,D2
.CHKLFT     BTST.B  #0,(KBDVAL)
            BEQ     .CHKRGT
            SUB.W   #NAUSPEED,D3
.CHKRGT     BTST    #2,(KBDVAL)
            BEQ     .CONT
            ADD.W   #NAUSPEED,D3
            
            ; CHECK COLLISIONS
.CONT       CMP.W   #NAUHEIGH/2,D2
            BGE     .CONT2
            MOVE.W  #NAUHEIGH/2,D2
            BRA     .COLL2
.CONT2      CMP.W   #SCRHEIGH-NAUHEIGH/2,D2
            BLE     .COLL2
            MOVE.W  #SCRHEIGH-NAUHEIGH/2,D2
.COLL2      CMP.W   #NAUWIDTH/2,D3
            BGE     .CONT3
            MOVE.W  #NAUWIDTH/2,D3
            BRA     .DONE
.CONT3      CMP.W   #SCRWIDTH-NAUWIDTH/2,D3
            BLE     .DONE
            MOVE.W  #SCRWIDTH-NAUWIDTH/2,D3
            
.DONE	; UPDATE VARIABLE
            MOVE.W  D2,2(A0)
            MOVE.W  D3,(A0)
            
            ;STORE POINTER TO NAU DATA IN A1
            MOVE.L  A0,A1
            MOVE.W  #NAGLENM,D0             ;MOVE TYPE OF AGENT TO D0
            JSR     DMMFRSTO
            
.LOOP       CMP.L   #0,A0
            BEQ     .END
            MOVE.W  8(A0),D0                 ;ENEMY POS X
            MOVE.W  10(A0),D1                 ;ENEMY POS Y

            
            ;CHECK COLLISIN WITH AN ENEMY
	JSR	  ENMCOL
	CMP.W	  #1,D7
	BEQ	  .END	  	  
         
.NOCOLL            
            MOVE.W  #NAGLENM,D0             ;MOVE TYPE OF AGENT TO D0
            JSR     DMMNEXTO
            BRA     .LOOP
            

.END          
            MOVEM.L  (A7)+,A0-A1/D0-D6

            RTS
            
; ------------------------------------------------------------------------------
NAUPLOT
; PLOT THE NAU.
; INPUT    : NONE 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------


            
            MOVEM.L D0-D4,-(A7)
            
            ;DRAW BODY
            ;SET CONTOUR COLOR
            MOVE.B  #80,D0
            MOVE.L  #NAUPCOL,D1
            TRAP    #15
            
            ;SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #NAUFCOL,D1
            TRAP    #15
            
            ;DEFINE COORDINATES
            MOVE.W  (A0),D1
            SUB.W   #NAUWIDTH/2,D1
            MOVE.W  (A0),D3
            ADD.W   #NAUWIDTH/2,D3
            MOVE.W  2(A0),D2
            SUB.W   #NAUHEIGH/2,D2
            MOVE.W  D2,D4
            ADD.W   #NAUHEIGH,D4
            
            ;DRAW REACTANGLE
            MOVE.B  #87,D0
            TRAP    #15
            
            ;DRAW GUN
            ;SET CONTOUR COLOR
            MOVE.B  #80,D0
            MOVE.L  #GUNPCOL,D1
            TRAP    #15
            ;SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #GUNFCOL,D1
            TRAP    #15
            
            ;DEFINE COORDINATES
            MOVE.W  (A0),D1
            MOVE.W  (A0),D3
            ADD.W   #GUNWIDTH,D3
            MOVE.W  2(A0),D2
            SUB.W   #GUNHEIGH/2,D2
            MOVE.W  D2,D4
            ADD.W   #GUNHEIGH,D4
            
            ;DRAW REACTANGLE
            MOVE.B  #87,D0
            TRAP    #15
            
            
            MOVEM.L (A7)+,D0-D4
            
            RTS
            

; ------------------------------------------------------------------------------
ENMCOL
; CHECK COLISION WITH ENEMY
; INPUT    : ENEMY COORDINATES AND NAU COORDINATES
;          : ENEMY X,Y=D0,D1   NAU X,Y = D3,D2 
; OUTPUT   : D7 1 = COL    0 = NOCOL
; MODIFIES : NONE
; ------------------------------------------------------------------------------
	MOVEM.L D0-D4,-(A7)
	CLR.W	D7
	MOVE.W	#ENMWIDTH/2,D4
	ADD.W	#NAUWIDTH/2,D4          
	SUB.W	D3,D0
	CMP	#0,D0
	BGT	.CONT
	NEG	D0
.CONT	CMP	D4,D0
	BGT	.FI
	
	MOVE.W	#ENMHEIGH/2,D4
	ADD.W	#NAUHEIGH/2,D4
	SUB.W	D2,D1
	BGT	.CONT1
	NEG	D1

.CONT1	CMP	D4,D1
	BGT	.FI

	CLR.W	(HEALTH)	
	MOVE.W	#1,D7          


.FI	MOVEM.L (A7)+,D0-D4 
	RTS    

	
















*~Font name~Fixedsys~
*~Font size~18~
*~Tab type~0~
*~Tab size~4~
