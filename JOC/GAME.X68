; ==============================================================================
; GAME MANAGEMENT
; ==============================================================================

; ------------------------------------------------------------------------------
GAMINIT
; INITIALIZES GAME.
; INPUT    : NONE
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------
            MOVEM.L A1-A3/D0,-(A7)
            JSR	DMMINIT
            JSR     SCOINIT
            
            LEA     NAUINIT,A1              ;PLAYER AGENT
            LEA     NAUUPD,A2
            LEA     NAUPLOT,A3
            MOVE.W  #NAGLNAU,D0
            JSR     AGLADD

            
            LEA     ENMINIT,A1              ;ENEMY AGENT
            LEA     ENMUPD,A2
            LEA     ENMPLOT,A3
            MOVE.W  #NAGLENM,D0
            JSR     AGLADD
            MOVEM.L (A7)+,A1-A3/D0
            RTS

; ------------------------------------------------------------------------------
GAMUPD
; UPDATES THE GAME
; INPUT    : NONE
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------

	MOVEM.W	A0-A3/D0-D2,-(A7)
; READ INPUT DEVICES
            
; UPDATE GAME LOGIC

            MOVE.B  (SCRCYCCT),D0
            AND.B   #%00111111,D0
            BNE     .CONT
            LEA     ENMINIT,A1
            LEA     ENMUPD,A2
            LEA     ENMPLOT,A3
            MOVE.W  #NAGLENM,D0
            JSR     AGLADD                  ; ADDA AN ENEMY
            
            
            

            
.CONT       BTST.B  #4,(KBDEDGE)            ;MIR SI HAN PITJAT EL BOTO PER DISPARAR
            BEQ     .GOUPD                  ;SI ES AIXI GENER-HO UN AGENT BALL
            
            MOVE.W  #NAGLNAU,D0             ;MOVE TYPE OF AGENT TO D0
            JSR     DMMFRSTO
            
            MOVE.W  8(A0),D1                 ;ENEMY POS X
            MOVE.W  10(A0),D2                 ;ENEMY POS Y

            LEA     BALINIT,A1
            LEA     BALUPD,A2
            LEA     BALPLOT,A3
            MOVE.W  #NAGLBALL,D0
            JSR     AGLADD      
          
            
.GOUPD      JSR     AGLUPD

	CMP.W	#SCOHITMX,(SCOHIT)
	BLT	.CHKLOSS
	MOVE.W	#3,(STANEXT)
	BRA	.DONE
	
.CHKLOSS	CMP.W	#HEALTHMN,(HEALTH)
	BGT	.DONE
	MOVE.W	#4,(STANEXT)
	
.DONE	MOVEM.W	(A7)+,A0-A3/D0-D2

	RTS



; ------------------------------------------------------------------------------
GAMPLOT
; PLOTS THE GAME
; INPUT    : NONE
; OUTPUT   : NONE
; MODIFIES : NONE
; ------------------------------------------------------------------------------

            JSR     AGLPLOT
            BRA     SCOPLOT
            
            
            
            







*~Font name~Fixedsys~
*~Font size~18~
*~Tab type~0~
*~Tab size~4~
