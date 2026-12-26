INCLUDE "all.inc"

; Check whether OCPD can be written in various PPU modes.

EntryPoint:
    DisablePPU

    ; Write a sentinel value to OCPD ($66)
    xor a
    ldh [rOCPS], a

    ld a, $66
    ldh [rOCPD], a

    EnablePPU

    ; Wait a frame
    Wait 114 * 154

    ; Wait a couple of lines
    Wait 114 * 2

    Wait 11

    ; Write OCPS
    xor a
    ldh [rOCPS], a

    ; Write OCPD
    ld a, $10
    ldh [rOCPD], a

    Wait 100 - 11

    ; Read OCPD
    ldh a, [rOCPD]

    cp $66
    jp nz, TestFail
    jp TestSuccess