.section .text.init,"ax",@progbits
.globl _start
_start:

    li t0, 9223372036854775807
    li t1, -1
    li t2, 0
    beq t0, t1, branch_taken
    j branch_end
branch_taken:
    li t2, 1
branch_end:
    li t3, 0
    bne t2, t3, fail
    j pass

pass:
    la t0, tohost
    li t1, 1
    sd t1, 0(t0)
stop:
    j stop
fail:
    la t0, tohost
    li t1, 3
    sd t1, 0(t0)
    j stop

.section .data
.align 4
payload: .space 128
trap_flag: .word 0
.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
