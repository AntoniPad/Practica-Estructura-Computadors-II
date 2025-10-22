; ==============================================================================
; ENEMY MANAGEMENT  (AGENT)
; ENMPOSX (W)  (A0)
; ENMPOSY (W) 2(A0)
; ENMVELX (W) 4(A0)
; ENMVELY (W) 6(A0)
; ENMRECT (W) 8(A0)
; FIRERATE (W) 10(A0)
; ==============================================================================
            
; ------------------------------------------------------------------------------
ENMINIT
; INITIALIZE NAU.
; INPUT    : A0 POINTER TO THE INSTANCE VARIABLES 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            ADD.W   #1,(NUMAG)       
            MOVEM.L  D0-D1/A1,-(A7)
            CLR     6(A0)
            CLR     4(A0)
            CLR     10(A0)
            JSR     UTLRAND
            AND.L   #$00000006,D0
            LEA     .MOVRECT,A1
            MOVE.W  (A1,D0),D1
                        
            CMP     #1,D1
            BNE     .RECT2
            MOVE.W  #450,(A0)
            MOVE.W  #240,2(A0)
            MOVE.W  #ENMSPEED,4(A0)
            BRA     .FI
            
.RECT2      CMP     #2,D1
            BNE     .RECT3
            MOVE.W  #SCRWIDTH/2,(A0)
            MOVE.W  #SCRHEIGH/2,2(A0)
            BRA     .FI

.RECT3      CMP     #3,D1
            BNE     .RECT4
            MOVE.W  #450,(A0)
            MOVE.W  #80,2(A0)
            MOVE.W  #ENMSPEED,4(A0)
            BRA     .FI
            
.RECT4      MOVE.W  #450,(A0)
            MOVE.W  #400,2(A0)
            MOVE.W  #ENMSPEED,4(A0)

.FI
            
            
            MOVE.W  #ENMSPEED,6(A0)
            MOVE.W  D1,8(A0)
            
.MOVRECT    DC.W    1       ;0
            DC.W    2       ;2  
            DC.W    3       ;4
            DC.W    4       ;6
            
            MOVEM.L  (A7)+,D0-D1/A1
            RTS
            
; ------------------------------------------------------------------------------
ENMUPD
; UPDATES THE NAU.
; INPUT    : A0 POINTER TO THE INSTANCE VARIABLES 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.W D0-D5,-(A7)
            ;UPDATE ENEMY COORDINATES
            MOVE.W  (A0),D0
            ADD.W   4(A0),D0
            
            MOVE.W  2(A0),D1
            ADD.W   6(A0),D1
            ;CHECK RECTANGLE OF MOVEMENT
            CMP     #1,8(A0)           
            BNE     .RECT2
            MOVE.W  #350,D2         ;LEFT X COORDINATE
            MOVE.W  #161,D3         ;LEFT Y COORDINATE
            MOVE.W  #640,D4         ;RIGHT X COORDINATE
            MOVE.W  #320,D5         ;RIGHT Y COORDINATE
            ;CHECK COLISION
            JSR     RECTCOL
            BRA     .FI
            
.RECT2      CMP     #2,8(A0)
            BNE     .RECT3
            MOVE.W  #310,D2         ;LEFT X COORDINATE
            MOVE.W  #0,D3           ;LEFT Y COORDINATE
            MOVE.W  #330,D4         ;RIGHT X COORDINATE
            MOVE.W  #480,D5         ;RIGHT Y COORDINATE
            ;CHECK COLISION
            JSR     RECTCOL
            BRA     .FI

.RECT3      CMP     #3,8(A0)
            BNE     .RECT4
            MOVE.W  #350,D2         ;LEFT X COORDINATE
            MOVE.W  #0,D3           ;LEFT Y COORDINATE
            MOVE.W  #640,D4         ;RIGHT X COORDINATE
            MOVE.W  #160,D5         ;RIGHT Y COORDINATE
            ;CHECK COLISION
            JSR     RECTCOL
            BRA     .FI
            
.RECT4      ;CHECK COLISION
            MOVE.W  #350,D2         ;LEFT X COORDINATE
            MOVE.W  #321,D3         ;LEFT Y COORDINATE
            MOVE.W  #640,D4         ;LEFT X COORDINATE
            MOVE.W  #480,D5         ;LEFT Y COORDINATE
            JSR     RECTCOL

.FI
            
            ;STORE POSITION
            MOVE.W  D0,(A0)
            MOVE.W  D1,2(A0)
            
            MOVE.W  10(A0),D2
            CMP     #0,D2
            BNE     .END
            AND.L   #$00000006,D0
            LEA     .RATEFIRE,A1
            MOVE.W  (A1,D0),D1
            MOVE.W  D1,10(A0)
            JSR     CREATESHOT

.END        MOVE.W  10(A0),D2
            SUBQ.W  #1,D2
            MOVE.W  D2,10(A0)
            MOVEM.W (A7)+,D0-D5
            RTS
            
.RATEFIRE   DC.W    270       ;0
            DC.W    150       ;2  
            DC.W    200       ;4
            DC.W    250       ;6
            
; ------------------------------------------------------------------------------
ENMPLOT
; PLOT THE NAU.
; INPUT    : A0 POINTER TO THE INSTANCE VARIABLES
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------


            
            MOVEM.L D0-D5,-(A7)
            
            ;DRAW BODY
            ;SET CONTOUR COLOR
            MOVE.B  #80,D0
            MOVE.L  #ENMPCOL,D1
            TRAP    #15
            
            ;SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #ENMFCOL,D1
            TRAP    #15
            CLR.L   D1
            
            ;DEFINE COORDINATES
            MOVE.W  (A0),D1
            SUB.W   #ENMWIDTH/2,D1
            MOVE.W  (A0),D3
            ADD.W   #ENMWIDTH/2,D3
            MOVE.W  2(A0),D2
            SUB.W   #ENMHEIGH/2,D2
            MOVE.W  D2,D4
            ADD.W   #ENMHEIGH,D4
            
            ;DRAW REACTANGLE
            MOVE.B  #87,D0
            TRAP    #15   


            ;DRAW GUN 1
            ;SET CONTOUR COLOR
            MOVE.B  #80,D0
            MOVE.L  #EGUNPCOL,D1
            TRAP    #15
            ;SET FILL COLOR
            MOVE.B  #81,D0
            MOVE.L  #EGUNFCOL,D1
            TRAP    #15
            
            ;DEFINE COORDINATES
            MOVE.W  (A0),D1
            MOVE.W  D1,D3
            SUB.W   #GUNWIDTH-10,D3
            
            MOVE.W  D2,D4
            ADD.W   #GUNHEIGH, D4
            
            ;DRAW REACTANGLE
            MOVE.B  #87,D0
            TRAP    #15
            
            
            ;DRAW GUN 2
            
            ;DEFINE COORDINATES
            MOVE.W  (A0),D1
            MOVE.W  D1,D3
            SUB.W   #GUNWIDTH-10,D3
            ADD.W   #ENMHEIGH-GUNHEIGH,D2
            ADD.W   #ENMHEIGH-GUNHEIGH,D4
            
            ;DRAW REACTANGLE
            MOVE.B  #87,D0
            TRAP    #15

     
            
            MOVEM.L (A7)+,D0-D5
            
            RTS
            
; ------------------------------------------------------------------------------
RECTCOL
; CHECK COLISION WITH
; INPUT    : D0,D1 COORDENADES DE LA NAU D0=X D1=Y
;            D2,D3,D4,D5 GUARD LES CORDENADES DELS DOS CANTONS DEL RECTANGLE 
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.W D0-D5,-(A7)
            
            ;CHECK TOP COLISION
            ADD.W   #ENMHEIGH/2,D3
            CMP.W   D3,D1
            BGT     .BOTTOM
            NEG.W   6(A0)
            BRA     .LEFT
            ;CHECK BOTTOM COLISION
.BOTTOM     SUB.W   #ENMHEIGH/2,D5
            CMP.W   D5,D1
            BLE     .LEFT
            NEG.W   6(A0)
            ;CHECK LEFT COLISION
.LEFT       ADD.W   #ENMWIDTH/2,D2
            CMP.W   D2,D0
            BGT     .RIGHT
            NEG.W   4(A0)
            BRA     .CONT
            ;CHECK RIGHT COLISION
.RIGHT      SUB.W   #ENMWIDTH/2,D4
            CMP.W   D4,D0
            BLE     .CONT
            NEG.W   4(A0)             
            
.CONT        
            MOVEM.W (A7)+,D0-D5         
            RTS
            
; ------------------------------------------------------------------------------
ENMEXPLODE
; EXPLODE 
; INPUT    : NONE
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            SUB.W   #1,(NUMAG)  
            MOVE.B  #SNDEXPL,D7
            TRAP    #SNDPLTN          
            BRA     AGLKILL
            
   
        
; ------------------------------------------------------------------------------
CREATESHOT
; CREAT A ENEMY BALL AGENT 
; INPUT    : NONE
; OUTPUT   : POSX ENEMY POS Y ENEMY, D3 STORE THE SHOT POSITION 1=UP 0=DOWN
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.L A0/D0-D3,-(A7)
            MOVE.W  #1,D3
            MOVE.W  (A0),D1
            MOVE.W  2(A0),D2
            LEA     ENBALINIT,A1
            LEA     ENBALUPD,A2
            LEA     ENBALPLOT,A3
            MOVE.W  #ENBALNUM,D0
            JSR     AGLADD
            
            CLR.W   D3
            JSR     AGLADD
            MOVEM.L (A7)+,A0/D0-D3
            RTS

            



*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
