INCLUDE "all.inc"

; Check whether BCPD auto increment works if BCPD write fails.

EntryPoint:
    DisablePPU

    ; Write a sentinel value to BCPD 0 ($66) and BCPD 1 ($77).
    ld a, $00
    ldh [rBCPS], a

    ld a, $66
    ldh [rBCPD], a

    ld a, $01
    ldh [rBCPS], a

    ld a, $77
    ldh [rBCPD], a

    EnablePPU

    ; Wait a frame
    Wait 114 * 154

    ; Wait a couple of lines
    Wait 114 * 2

    Wait 20

    ; Write BCPS and enable auto increment
    ld a, $80
    ldh [rBCPS], a

    ; Write BCPD
    ld a, $10
    ldh [rBCPD], a

    Wait 100 - 20

    ; Read BCPD
    ldh a, [rBCPD]

    cp $77
    jp nz, TestFail
    jp TestSuccess