; ==============================================================================
; ENMBALL MANAGEMENT (AGENT)
; BALPOSX (W)  (A0)
; BALPOSY (W) 2(A0)
; BALVELX (W) 4(A0)
; ==============================================================================

            
; ------------------------------------------------------------------------------
ENBALINIT
; INITIALIZE BALL.
; INPUT    : A0 POINTER TO THE INSTANCE VARIABLES AND X ANY POS OF ENEMY
; IF IT'S AN ENEMY SHOT D1 = X D2 = Y  D3 = UP SHOT OR DOWN SHOT
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVE.L D0,-(A7)
            
            MOVE.W  #BALSPEED,4(A0)
            MOVE.B  #SNDBLST,D7
            TRAP    #SNDPLTN 
 
            
            NEG     4(A0)
            CMP     #1,D3
            BNE     .DOWN
            SUB.W   #ENMHEIGH/2,D2
            ADD.W   #GUNHEIGH/2,D2
            MOVE.W  D2,2(A0)                ;STORE Y POSITION
            BRA     .CONTX
            
.DOWN       ADD.W   #ENMHEIGH/2,D2
            SUB.W   #GUNHEIGH/2,D2
            MOVE.W  D2,2(A0)                ;STORE Y POSITION


.CONTX      SUB.W   #ENMWIDTH/2,D1
            SUB.W   #GUNWIDTH-10,D1
            MOVE.W  D1,(A0)                 ;STORE X POSITION           

            
            MOVE.L (A7)+,D0
            RTS
            
; ------------------------------------------------------------------------------
ENBALUPD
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

            
            ;CHECK LEFT SCREEN COLISION
.LEFT       CMP     #0,D2
            BGT     .CONT
            JSR     AGLKILL
            
            
.CONT       ;STORE POINTER TO BALL DATA IN A1
            MOVE.L  A0,A1
            MOVE.W  #NAGLNAU,D0             ;MOVE TYPE OF AGENT TO D0
            JSR     DMMFRSTO
.LOOP       CMP.L   #0,A0
            BEQ     .END
            MOVE.W  8(A0),D0                 ;ENEMY POS X
            MOVE.W  D0,D4
            MOVE.W  10(A0),D1                 ;ENEMY POS Y
            MOVE.W  D1,D5
            
            ADD.W   #NAUWIDTH/2,D0          ;X1
            ADD.W   #NAUHEIGH/2,D1          ;Y1             
            SUB.W   #NAUWIDTH/2,D4          ;X0
            SUB.W   #NAUHEIGH/2,D5          ;Y0

            ;CHECK COLLISION
            CMP.W   D4,D2
            BLE     .END
            CMP.W   D0,D2
            BGE     .END
            CMP.W   D5,D3
            BLE     .END
            CMP.W   D1,D3
            BGE     .END
            MOVE.L  A1,A0
            JSR     AGLKILL                 ;DELET BALL SHOT
            SUB.W   #1,(HEALTH)
                     
           
.END              
            ;STORE POSITION
            MOVE.W  D2,(A1)
           
            MOVEM.L  (A7)+,A0-A1/D0-D5 
            RTS
            
; ------------------------------------------------------------------------------
ENBALPLOT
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
            














*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
