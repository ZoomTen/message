; Base notes
DEF rs		EQU	$00
DEF C_		EQU	$01
DEF C#		EQU	$02
DEF D_		EQU	$03
DEF D#		EQU	$04
DEF E_		EQU	$05
DEF F_		EQU	$06
DEF F#		EQU	$07
DEF G_		EQU	$08
DEF G#		EQU	$09
DEF A_		EQU	$0A
DEF A#		EQU	$0B
DEF B_		EQU	$0C

; Command constants
DEF s_end		EQU	$FF
DEF s_loop		EQU	$FE
DEF s_jump		EQU	$FD
DEF s_call		EQU	$FC
DEF s_transpose	EQU	$FB
DEF s_instrument	EQU	$FA
DEF s_envelope	EQU	$F9
DEF s_length	EQU	$F8
DEF s_fine		EQU	$F7
DEF s_sweep		EQU	$F6
DEF s_duty		EQU	$F5
DEF s_wave		EQU	$F5	; f5 xx
DEF s_return	EQU	$F4
DEF s_tie		EQU	$F3
DEF s_slide		EQU	$F2
DEF s_vibtype	EQU	$F1	; f1 xx
DEF s_output	EQU	$F0	; f0 xx
DEF s_pitchmod	EQU	$E9	; e9 xx

; notes
; <xx yy>
; where xx is the note value
; and yy is the duration in frames
; if fixed note length, yy is not needed

;.fx_setinstrument
; <??? xx>
; where xx is the instrument number

;.fx_setenvelope
; <??? xy>
; where x is the initial volume
; and y determines the envelope
; (0-7 down, 8-F up)

;.fx_transpose
; <??? xx>
; where xx is the note offset

;.fx_sweep
; <??? xx>
; where xx is the sweep, according to pandoc

;.fx_duty
; <??? xx>
; where xx is the duty cycle
; useless in an instrument context

;.fx_jump
; <??? xxxx>
; where xxxx is the pointer in little endian

;.fx_call
; <??? xxxx>
; where xxxx is the pointer in little endian

;.fx_loop
; <??? xxxx yy>
; where xxxx is the pointer in little endian
; yy is loop count, 0 = once, 1 = twice etc.

;.fx_return
; <???>
; Return from subroutine (loop AND jump)

;.fx_tie
; <???>
; Extend a note

;.fx_fine
; <??? xx>
; where xx is the fine pitch

;.fx_length
; <??? xx>
; where xx is the fixed note length

; slide
; <?? xx yy>
; "slides" to a new note
; in reality it's just changing to a new note
; WITHOUT resetting everything
; equivalent to QFx on FamiTracker
; where xx is the note value
; and yy is the duration in frames
; if fixed note length, yy is not needed