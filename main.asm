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
wNmsg:: db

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

; start faded out
  ld a, NPAL_RANGE
  ld [wNpal], a

  xor a
  ld [wNmsg], a

; turn on screen
  ld a, %10010000
  ld [rLCDC], a

  ld a, 0
  call Music_Play

loop:
.l
  call cls
  ld hl, msgptr
  ld a, [wNmsg]
  sla a
  add l
  ld l, a
  ld a, h
  adc 0
  ld h, a
  ld a, [hli]
  ld h, [hl]
  ld l, a
  call render_msg
  call fadein
  ld c, 255
  call wait
  call fadeout
  ld a, [wNmsg]
  inc a
  cp NMSG
  jr c, .setmsg
  xor a
.setmsg
  ld [wNmsg], a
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
  ld a, NPAL_RANGE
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
  cp NPAL_RANGE
  jr nz, .loop
  ret

font:
  incbin "c64_font.2bpp"
.end

pal:
  include "npal.inc"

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
  ld a, [hl]
  and %11110000
  swap a
  add e
  ld e, a

  ld a, [hli]
  and %1111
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

  include "text.inc"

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

  call UpdateMusic

  pop hl
  pop bc
  pop af
  reti