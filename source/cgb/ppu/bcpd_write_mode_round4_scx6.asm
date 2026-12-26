INCLUDE "all.inc"

; Check whether BCPD can be written in various PPU modes.

EntryPoint:
    DisablePPU

    ; Set SCX=6
    ld a, $06
    ldh [rSCX], a

    ; Write a sentinel value to BCPD ($66)
    xor a
    ldh [rBCPS], a

    ld a, $66
    ldh [rBCPD], a

    EnablePPU

    ; Wait a frame
    Wait 114 * 154

    ; Wait a couple of lines
    Wait 114 * 2

    Wait 56

    ; Write BCPS
    xor a
    ldh [rBCPS], a

    ; Write BCPD
    ld a, $10
    ldh [rBCPD], a

    Wait 100 - 56

    ; Read BCPD
    ldh a, [rBCPD]

    cp $10
    jp nz, TestFail
    jp TestSuccess