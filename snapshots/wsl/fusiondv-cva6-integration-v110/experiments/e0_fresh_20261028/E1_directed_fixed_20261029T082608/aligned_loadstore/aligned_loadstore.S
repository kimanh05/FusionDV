
.section .text.init,"ax",@progbits
.globl _start
_start:

    la t0, payload
    li t1, 0x1122334455667788
    sd t1, 0(t0)

    ld t2, 0(t0)
    bne t1, t2, fail

    lbu t2, 0(t0)
    li t3, 0x88
    bne t2, t3, fail

    lb t2, 0(t0)
    li t3, -120
    bne t2, t3, fail

    lhu t2, 2(t0)
    li t3, 0x5566
    bne t2, t3, fail

    lwu t2, 4(t0)
    li t3, 0x11223344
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
.align 3
payload:   .dword 0
trap_flag: .word 0

.section .tohost,"aw",@progbits
.align 6
.globl tohost
tohost:    .dword 0
.globl fromhost
fromhost:  .dword 0
