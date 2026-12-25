.section .text
.globl _start
.option norvc

_start:
    # rs1 = INT_MIN (RV64)
    li t0, 1
    slli t0, t0, 63

    # rs2 = -1
    li t1, -1

    # Execute signed division
    div t2, t0, t1

    # Expected quotient = INT_MIN
    bne t2, t0, fail

pass:
    li a0, 1
    j finish

fail:
    li a0, 3

finish:
    # Signal Spike: 1 = PASS, 3 = FAIL
    la t3, tohost
    sd a0, 0(t3)

1:
    j 1b

.section .tohost, "aw", @progbits
.align 6
.globl tohost
tohost:
    .dword 0
.globl fromhost
fromhost:
    .dword 0
