; ==============================================================================
; BALL MANAGEMENT (AGENT)
; BALPOSX (W)  (A0)
; BALPOSY (W) 2(A0)
; BALVELX (W) 4(A0)
; ==============================================================================

            
; ------------------------------------------------------------------------------
BALINIT
; INITIALIZE BALL.
; INPUT    : A0 POINTER TO THE INSTANCE VARIABLES AND X ANY POS OF PLAYER
;            D1 = X  D2 = Y
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.L D0-D1,-(A7)
                 
            
.NAUSHOT    ADD.W   #GUNWIDTH,D1
            MOVE.W  D1,(A0)
            
            MOVE.W  D2,2(A0)
            
                        
            MOVE.W  #BALSPEED,4(A0)
            MOVE.B  #SNDBLST,D7
            TRAP    #SNDPLTN
            
            MOVEM.L (A7)+,D0-D1
            RTS
            
; ------------------------------------------------------------------------------
BALUPD
; UPDATES THE BALL.
; INPUT    : A0 POINTER TO THE INSTANCE VARIABLES 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.L  A0-A1/D0-D5,-(A7)
            ;UPDATE BALL COORDINATES AND PREPARE FOR COLLISION
            MOVE.W  (A0),D2
            ADD.W   4(A0),D2                ;POS X
            MOVE.W  2(A0),D3                ;POS Y

            
            ;CHECK RIGTH SCREEN COLISION
            CMP.W   #SCRWIDTH-BALRAD,D2
            BLT     .CONT
            JSR     AGLKILL
            
            
.CONT       ;STORE POINTER TO BALL DATA IN A1
            MOVE.L  A0,A1
            MOVE.W  #NAGLENM,D0             ;MOVE TYPE OF AGENT TO D0
            JSR     DMMFRSTO
.LOOP       CMP.L   #0,A0
            BEQ     .END
            MOVE.W  8(A0),D0                 ;ENEMY POS X
            MOVE.W  D0,D4
            MOVE.W  10(A0),D1                 ;ENEMY POS Y
            MOVE.W  D1,D5
            
            ADD.W   #ENMWIDTH/2,D0          ;X1
            ADD.W   #ENMHEIGH/2,D1          ;Y1             
            SUB.W   #ENMWIDTH/2,D4          ;X0
            SUB.W   #ENMHEIGH/2,D5          ;Y0

            ;CHECK COLLISION
            CMP.W   D4,D2
            BLE     .NOCOLL 
            CMP.W   D0,D2
            BGE     .NOCOLL
            CMP.W   D5,D3
            BLE     .NOCOLL
            CMP.W   D1,D3
            BGE     .NOCOLL
            JSR     ENMEXPLODE
            MOVE.L  A1,A0
            JSR     AGLKILL                 ;DELET BALL SHOT
            ADD.W   #1,(SCOHIT)
         
.NOCOLL            
            MOVE.W  #NAGLENM,D0             ;MOVE TYPE OF AGENT TO D0
            JSR     DMMNEXTO
            BRA     .LOOP
.END              
            ;STORE POSITION
            MOVE.W  D2,(A1)
           
            MOVEM.L  (A7)+,A0-A1/D0-D5 
            RTS
            
; ------------------------------------------------------------------------------
BALPLOT
; PLOT THE BALL.
; INPUT    : A0 POINTER TO THE INSTANCE VARIABLES
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.L D0-D4,-(A7)

            ; SET PEN COLOR
            MOVE.B  #80,D0
            MOVE.L  #BALPCOL,D1
            TRAP    #15
            
            ; SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #BALFCOL,D1
            TRAP    #15
            
            ; DEFINE COORDINATES
            MOVE.W  (A0),D1
            SUB.W   #BALRAD,D1
            MOVE.W  2(A0),D2
            SUB.W   #BALRAD,D2
            MOVE.W  D1,D3
            ADD.W   #2*BALRAD,D3
            MOVE.W  D2,D4
            ADD.W   #2*BALRAD,D4
            
            ; DRAW CIRCLE
            MOVE.B  #88,D0
            TRAP    #15
            
            MOVEM.L (A7)+,D0-D4
            RTS
            










*~Font name~Fixedsys~
*~Font size~24~
*~Tab type~0~
*~Tab size~4~
