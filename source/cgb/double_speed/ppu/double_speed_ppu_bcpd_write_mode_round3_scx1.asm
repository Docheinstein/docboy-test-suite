INCLUDE "all.inc"

; Check whether BCPD can be written in various PPU modes.

EntryPoint:
    ; Reset PPU
    DisablePPU

    ; Set SCX=1
    ld a, $01
    ldh [rSCX], a

    ; Write a sentinel value to BCPD ($66)
    xor a
    ldh [rBCPS], a

    ld a, $66
    ldh [rBCPD], a

    ; Prepare speed switch
    ld a, $01
    ldh [rKEY1], a

	; Switch to double speed
    stop

    ; Enable PPU
    EnablePPU

    ; Wait a frame
    Wait 114 * 154 * 2

    ; Wait a couple of lines
    Wait 114 * 2 * 2

    Wait 117

    ; Write BCPS
    xor a
    ldh [rBCPS], a

    ; Write BCPD
    ld a, $10
    ldh [rBCPD], a

    Wait 200 - 117

    ; Read BCPD
    ldh a, [rBCPD]

    cp $66
    jp nz, TestFail
    jp TestSuccess