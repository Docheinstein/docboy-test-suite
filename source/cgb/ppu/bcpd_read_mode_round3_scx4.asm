INCLUDE "all.inc"

; Check whether BCPD can be written in various PPU modes.

EntryPoint:
    DisablePPU

    ; Set SCX=4
    ld a, $04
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

    Wait 61

    ; Read BCPD
    ldh a, [rBCPD]

    cp $ff
    jp nz, TestFail
    jp TestSuccess