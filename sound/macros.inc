MACRO mus_entry
	db \1	; speed
	dw \2	; music pointers
ENDM

MACRO m_slide				; WITH DELAY
	db s_slide
	db (\1 + $c * (\2-1))
	db \3
	ENDM

MACRO slide				; FOR AUTO
	db s_slide
	db (\1 + $c * (\2-1))
	ENDM

MACRO m_note				; WITH DELAY
	db (\1 + $c * (\2-1))
	db \3
	ENDM

MACRO note				; FOR AUTO
	db (\1 + $c * (\2-1))
	ENDM

MACRO rest
	db $00
	ENDM
	
MACRO m_rest
	db $00, \1
	ENDM
	
MACRO drum
	db \1
	ENDM
	
MACRO m_drum
	db \1, \2
	ENDM
	
MACRO m_notetie			; WITH DELAY
	db s_tie, \1
	ENDM
	
MACRO notetie			; FOR AUTO
	db s_tie
	ENDM

MACRO goEnd
	db s_end
ENDM

MACRO goReturn
	db s_return
ENDM
	
MACRO goJump
	db s_jump
	dw \1
ENDM

MACRO kickstartSound
	db 0, 1				; rest with duration of 1
					; it's just that shitty
ENDM

MACRO goLoop
	db s_loop
	dw \1
	db \2
ENDM
	
MACRO goCall
	db s_call
	dw \1
ENDM

MACRO setTranspose
	db s_transpose, \1
ENDM

MACRO useInstrument
	db s_instrument, \1
ENDM

MACRO setEnvelope
	db s_envelope, (\1 * $10 + \2)
ENDM

MACRO setLength
	db s_length, \1
ENDM

MACRO setFine
	db s_fine, \1
ENDM

MACRO setSweep
	db s_sweep, \1
ENDM

MACRO setDuty
	db s_duty, \1
ENDM

MACRO setWave
	db s_wave, \1
ENDM

MACRO setVibrato
	db s_vibtype, \1
ENDM

MACRO setOutput
	db s_output, \1
ENDM

MACRO setPitchSlide
	db s_pitchmod, \1
ENDM