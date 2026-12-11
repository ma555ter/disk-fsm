; ============================================================
; disk_fsm.asm — Mechanical FSM, two flip modes (7 / 21)
; ============================================================
section .data
    global disk_state
    disk_state:
        dd 1    ; +0  d504
        dd 1    ; +4  d168
        dd 1    ; +8  d24
        dd 0    ; +12 d21
        dd 1    ; +16 d7
        dd 1    ; +20 d3
        dd 0    ; +24 dir
        dd 0    ; +28 step
        dd 1    ; +32 mode (0 = FAST, 1 = SLOW)

    MODE_FAST equ 0
    MODE_SLOW equ 1

section .text
    global tick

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
    inc  eax
    cmp  eax, 21
    jl   .d21_ok
    xor  eax, eax
.d21_ok:
    mov  [rdi+12], eax

    mov  eax, [rdi+16]
    inc  eax
    cmp  eax, 7
    jl   .d7_ok
    xor  eax, eax
.d7_ok:
    mov  [rdi+16], eax

    mov  eax, [rdi+20]
    add  eax, 168
    cmp  eax, 3
    jl   .d3_ok
    sub  eax, 3
.d3_ok:
    mov  [rdi+20], eax

    cmp  dword [rdi+32], MODE_FAST
    jne  .slow_check

    cmp  dword [rdi+16], 0
    jne  .no_flip
    jmp  .do_flip

.slow_check:
    cmp  dword [rdi+12], 0
    jne  .no_flip

.do_flip:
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
