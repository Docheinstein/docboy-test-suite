INCLUDE "all.inc"

; Check whether BCPS can be written in various PPU modes.

EntryPoint:
    DisablePPU

    ; Set 0 to BCPS and write a sentinel value ($66)
    xor a
    ldh [rBCPS], a

    ld a, $66
    ldh [rBCPD], a

    ; Set 1 to BCPS and write a sentinel value ($77)
    ld a, $01
    ldh [rBCPS], a

    ld a, $77
    ldh [rBCPD], a

    EnablePPU

    ; Wait a frame
    Wait 114 * 154

    ; Wait a couple of lines
    Wait 114 * 2

    Wait 10

    ; Write BCPS
    xor a
    ldh [rBCPS], a

    Wait 100 - 10

    ; Read BCPD
    ldh a, [rBCPD]

    cp $66
    jp nz, TestFail
    jp TestSuccess