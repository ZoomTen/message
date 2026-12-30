VibratoTable:				; blech.,
	dw .v020			; 01
	dw .v040			; 02
	
.v020
	db 0, -4, -8, -8, -4, 0, 4, 8, 8, 4
	db $80
	dw .v020
.v040
	db 0, -1
	db $80
	dw .v040