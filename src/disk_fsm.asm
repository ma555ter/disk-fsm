; ============================================================
; disk_fsm.asm — Mechanical FSM with 6 disks (504/168/24/21/7/3)
; ============================================================
section .data
    global disk_state
    disk_state:
        dd 1    ; d504
        dd 1    ; d168
        dd 1    ; d24
        dd 1    ; d21
        dd 1    ; d7
        dd 1    ; d3
        dd 0    ; dir
        dd 0    ; step

section .text
    global tick

; ------------------------------------------------------------
; tick: one step. rdi = pointer to state.
; Returns eax = 1 if closed (d504 == 0), else 0.
; ------------------------------------------------------------
tick:
    mov  eax, [rdi+0]
    inc  eax
    cmp  eax, 504
    jne  .d504_ok
    xor  eax, eax
.d504_ok:
    mov  [rdi+0], eax

    mov  eax, [rdi+4]
    add  eax, 3
    cmp  eax, 168
    jl   .d168_ok
    sub  eax, 168
.d168_ok:
    mov  [rdi+4], eax

    mov  eax, [rdi+8]
    add  eax, 21
    cmp  eax, 24
    jl   .d24_ok
    sub  eax, 24
.d24_ok:
    mov  [rdi+8], eax

    mov  eax, [rdi+12]
    add  eax, 24
    cmp  eax, 21
    jl   .d21_ok
    sub  eax, 21
.d21_ok:
    mov  [rdi+12], eax

    mov  eax, [rdi+16]
    add  eax, 72
    cmp  eax, 7
    jl   .d7_ok
    sub  eax, 7
.d7_ok:
    mov  [rdi+16], eax

    mov  eax, [rdi+20]
    add  eax, 168
    cmp  eax, 3
    jl   .d3_ok
    sub  eax, 3
.d3_ok:
    mov  [rdi+20], eax

    cmp  dword [rdi+12], 0
    jne  .no_flip
    xor  dword [rdi+24], 1
.no_flip:

    inc  dword [rdi+28]

    cmp  dword [rdi+0], 0
    jne  .not_closed
    mov  eax, 1
    ret
.not_closed:
    xor  eax, eax
    ret
