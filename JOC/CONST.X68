; ==============================================================================
; GAME CONSTANTS
; ==============================================================================

; --- BALL RELATED CONTANTS ----------------------------------------------------
NAGLBALL    EQU     1                       ; NUMBER OF AGENT
BALRAD      EQU     4                       ; BALL RADIUS
BALPCOL     EQU     $00AA0000               ; BALL CONTOUR COLOR
BALFCOL     EQU     $0000FFFF               ; BALL FILL COLOR
BALSPEED    EQU     12                      ; MAGNITUDE OF THE X AND Y VEL.

; --- NAU RELATED CONSTANTS ----------------------------------------------------
NAGLNAU     EQU     1                       ; NUMBER OF AGENT
NAUWIDTH    EQU     32                      ; PAD WIDTH
NAUHEIGH    EQU     64                      ; PAD HEIGHT
NAUSPEED    EQU     10                      ; MAGNITUDE OF THE Y DISPLACEMENT
NAUPCOL     EQU     $0000BFFF               ; PAD CONTOUR COLOR
NAUFCOL     EQU     $0000AAFF               ; PAD FILL COLOR

; --- GUN RELATED CONSTANTS

GUNWIDTH    EQU     32                      ; GUN WIDTH
GUNHEIGH    EQU     8                       ; GUN HEIGHT
GUNPCOL     EQU     $00000000               ; GUN CONTOUR COLOR
GUNFCOL     EQU     $003434E4               ; GUN FILL COLOR

; --- SCOREBOARD RELATED CONSTANTS ---------------------------------------------

SCOFCOL     EQU     $00000000               ; TEXT BACKGROUND COLOR
SCOLINE1    EQU     $0101                   ; FIRST TEXT LINE COORDINATES
SCOLINE2    EQU     $0102                   ; SECOND TEXT LINE COORDINATES

; --- ENEMY RELATED CONSTANTS --------------------------------------------------
            
NAGLENM     EQU     3
ENBALNUM    EQU     4                       ; NUMBER AGENT SHOT OF ENEMY
ENMWIDTH    EQU     24                      ; ENEMY WIDTH
ENMHEIGH    EQU     64                      ; ENEMY HEIGHT
ENMSPEED    EQU     4                       ; ENEMY SPEED
ENMPCOL     EQU     $001515DC               ; PAD CONTOUR COLOR
ENMFCOL     EQU     $001515DC               ; PAD FILL COLOR
EGUNPCOL    EQU     $00000000               ; PAD CONTOUR COLOR
EGUNFCOL    EQU     $00DC15D3               ; PAD FILL COLOR


; --- RECTANGLES DE MOVIMENT DE L'ENEMIC ----------------------------------------
R1MAXHEIGH    EQU     320                     ; MAXIMA ALTURA QUE POT ASSOLIR L'ENEMIC
R1MINHEIGH    EQU     161                     ; MINIMA ALTURA DE L'ENEMIC
R2MAXHEIGH    EQU     480
R2MINHEIGH    EQU     0


; --- STATE RELATED CONSTANTS --------------------------------------------------
STANONE	EQU	-1	; NON-EXOSTENT STATE NUMBER
INSMAXTM	EQU	500	; INSTRUCTIONS SCREEN WAITING CYCLES

; --- VICTORY/DEFEAT CONSTANTS -------------------------------------------------
SCOHITMX	EQU	25	; NUMBER OF ELIMINATED ENEMYS 
HEALTHMN	EQU	0	; THE MINIMUM HEALTH OF THE SHIP

; --- INTRO --------------------------------------------------------------------
X	EQU	195
Y	EQU	115 












*~Font name~Fixedsys~
*~Font size~18~
*~Tab type~0~
*~Tab size~4~
