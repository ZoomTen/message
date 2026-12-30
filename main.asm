def rLCDC equ $ff40
def rSTAT equ $ff41
def rLY   equ $ff44
def rVDMASRC equ $ff51
def rVDMADST equ $ff53
def rVDMALEN equ $ff55
def rBGPI equ $ff68
def rBGPD equ $ff69
def rIE   equ $ffff

SECTION "ram", wram0[$c000]

wBuffer:: ds 20 * 32
wNpal:: db

SECTION "vblank_vec", rom0[$40]

jp Vblank

SECTION "entry", rom0[$100]

jr Init

SECTION "main", rom0[$150]

Init:
  di
  
  ; enforce gbc in the shittiest way possible
  cp $11
  jr nz, Init

  ld sp, $dfff

; turn off screen
.wait_off
  ldh a, [rLY]
  cp 144
  jr c, .wait_off
  xor a
  ld [rLCDC], a

; copy font
  ld de, font
  ld bc, font.end-font
  ld hl, $8000 + $200
.copy
  ld a, [de]
  ld [hli], a
  inc de
  dec bc
  ld a, c
  or b
  jr nz, .copy

  call cls

  ld a, %1 ; only vblank
  ldh [rIE], a
  ei

  ld a, 23
  ld [wNpal], a

; turn on screen
  ld a, %10010000
  ld [rLCDC], a

  ld hl, msg
  call render_msg

loop:
.l
  call fadein
  ld c, 100
  call wait
  call fadeout
  jr .l

; c = frames to wait
wait:
.loop
  halt
  nop
  dec c
  jr nz, .loop
  ret

fadein:
  ld a, 23
  ld [wNpal], a
.loop
  halt
  nop
  dec a
  ld [wNpal], a
  jr nz, .loop
  ret

fadeout:
  xor a
  ld [wNpal], a
.loop
  halt
  nop
  inc a
  ld [wNpal], a
  cp 23
  jr nz, .loop
  ret

font:
  incbin "c64_font.2bpp"
.end

pal:
  dw $0000, $4b1c, $2616, $1592
  dw $0000, $46fb, $21f5, $0d71
  dw $0000, $3eda, $19d4, $0930
  dw $0000, $3a99, $1592, $050e
  dw $0000, $3677, $1171, $00ed
  dw $0000, $3256, $0d50, $00cc
  dw $0000, $2a35, $052f, $008b
  dw $0000, $25f4, $00ed, $0069
  dw $0000, $21d2, $00cc, $0048
  dw $0000, $1db1, $00ab, $0027
  dw $0000, $1590, $008a, $0006
  dw $0000, $114f, $0048, $0004
  dw $0000, $0d2d, $0027, $0003
  dw $0000, $090c, $0006, $0002
  dw $0000, $00eb, $0005, $0001
  dw $0000, $00aa, $0003, $0000
  dw $0000, $0088, $0002, $0000
  dw $0000, $0067, $0001, $0000
  dw $0000, $0046, $0000, $0000
  dw $0000, $0005, $0000, $0000
  dw $0000, $0003, $0000, $0000
  dw $0000, $0002, $0000, $0000
  dw $0000, $0001, $0000, $0000
  dw $0000, $0000, $0000, $0000 ; 23
.end

cls:
  ld hl, wBuffer
  ld bc, 20 * 32
.clr
  xor a
  ld [hli], a
  dec bc
  ld a, c
  or b
  ret z
  jr .clr

; hl: message
render_msg:
.get_pos
  ld de, wBuffer
  ld a, [hli]
  add e
  ld e, a

  ld a, [hli]
  and a
  jr z, .skip_y
  ld b, a
  ld c, $20
  push hl
.add_y
    ld a, e
    add c
    ld e, a
    ld a, d
    adc 0
    ld d, a
    dec b
    jr nz, .add_y
  pop hl
.skip_y
.loop_char
  ld a, [hli]
  cp -1
  jr z, .done
  cp '@'
  jr z, .get_pos
  ld [de], a
  inc de
  jr .loop_char
.done
  ret

msg:
;    X  Y  message
  db 2, 7, "I really dont@"
  db 6, 9, "know...@"
  db 0, 0, -1 ; terminator

Vblank:
  push af
  push bc
  push hl

  ld a, HIGH(wBuffer)
  ldh [rVDMASRC], a
  ld a, LOW(wBuffer)
  ldh [rVDMASRC+1], a
  ld a, HIGH($9800)
  ldh [rVDMADST], a
  ld a, LOW($9800)
  ldh [rVDMADST+1], a

  ld a, (20 * 32 / 16)
  ldh [rVDMALEN], a
.wait_dma
  ldh a, [rVDMALEN]
  cp $ff
  jr nz, .wait_dma
  ; palette
  ld a, %10000000 | $00
  ldh [rBGPI], a

  ld hl, pal
  ld a, [wNpal]
  sla a
  sla a
  sla a ; * 8
  add l
  ld l, a
  ld a, h
  adc 0
  ld h, a
  ld c, 8
.pal_copy
  ld a, [hli]
  ldh [rBGPD], a
  dec c
  jr nz, .pal_copy

  pop hl
  pop bc
  pop af
  reti