.section .text.init,"ax",@progbits
.globl _start
_start:
    .option norvc
    csrw mie, zero
    csrw pmpcfg0, zero
    li t0, 0x1f1f1f1f1f1f1f1f
    csrw pmpcfg0, t0
    csrr t1, pmpcfg0
    bne t0, t1, fail
    li t0, 0x0000000000000001
    csrw pmpaddr0, t0
    csrr t1, pmpaddr0
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr0, t0
    csrr t1, pmpaddr0
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr0, t0
    csrr t1, pmpaddr0
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr0, t0
    csrr t1, pmpaddr0
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr0, t0
    csrr t1, pmpaddr0
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000001
    csrw pmpaddr1, t0
    csrr t1, pmpaddr1
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr1, t0
    csrr t1, pmpaddr1
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr1, t0
    csrr t1, pmpaddr1
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr1, t0
    csrr t1, pmpaddr1
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr1, t0
    csrr t1, pmpaddr1
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000001
    csrw pmpaddr2, t0
    csrr t1, pmpaddr2
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr2, t0
    csrr t1, pmpaddr2
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr2, t0
    csrr t1, pmpaddr2
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr2, t0
    csrr t1, pmpaddr2
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr2, t0
    csrr t1, pmpaddr2
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000001
    csrw pmpaddr3, t0
    csrr t1, pmpaddr3
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr3, t0
    csrr t1, pmpaddr3
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr3, t0
    csrr t1, pmpaddr3
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr3, t0
    csrr t1, pmpaddr3
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr3, t0
    csrr t1, pmpaddr3
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000001
    csrw pmpaddr4, t0
    csrr t1, pmpaddr4
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr4, t0
    csrr t1, pmpaddr4
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr4, t0
    csrr t1, pmpaddr4
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr4, t0
    csrr t1, pmpaddr4
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr4, t0
    csrr t1, pmpaddr4
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000001
    csrw pmpaddr5, t0
    csrr t1, pmpaddr5
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr5, t0
    csrr t1, pmpaddr5
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr5, t0
    csrr t1, pmpaddr5
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr5, t0
    csrr t1, pmpaddr5
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr5, t0
    csrr t1, pmpaddr5
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000001
    csrw pmpaddr6, t0
    csrr t1, pmpaddr6
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr6, t0
    csrr t1, pmpaddr6
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr6, t0
    csrr t1, pmpaddr6
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr6, t0
    csrr t1, pmpaddr6
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr6, t0
    csrr t1, pmpaddr6
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000001
    csrw pmpaddr7, t0
    csrr t1, pmpaddr7
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x0020000000000001
    csrw pmpaddr7, t0
    csrr t1, pmpaddr7
    li t2, 0x0020000000000001
    bne t1, t2, fail
    li t0, 0x0040000000000001
    csrw pmpaddr7, t0
    csrr t1, pmpaddr7
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0x8000000000000001
    csrw pmpaddr7, t0
    csrr t1, pmpaddr7
    li t2, 0x0000000000000001
    bne t1, t2, fail
    li t0, 0xffffffffffffffff
    csrw pmpaddr7, t0
    csrr t1, pmpaddr7
    li t2, 0x003fffffffffffff
    bne t1, t2, fail
    li t0, 0x0000000000000000
    csrw pmpcfg0, t0
    csrr t1, pmpcfg0
    bne t0, t1, fail
    li t0, 0x20000002
    csrw pmpaddr0, t0
    csrr t1, pmpaddr0
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr1, t0
    csrr t1, pmpaddr1
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr2, t0
    csrr t1, pmpaddr2
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr3, t0
    csrr t1, pmpaddr3
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr4, t0
    csrr t1, pmpaddr4
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr5, t0
    csrr t1, pmpaddr5
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr6, t0
    csrr t1, pmpaddr6
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr7, t0
    csrr t1, pmpaddr7
    bne t1, t0, fail
    li t0, 0x0f0f0f0f0f0f0f0f
    csrw pmpcfg0, t0
    csrr t1, pmpcfg0
    bne t0, t1, fail
    li t0, 0x20000002
    csrw pmpaddr0, t0
    csrr t1, pmpaddr0
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr1, t0
    csrr t1, pmpaddr1
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr2, t0
    csrr t1, pmpaddr2
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr3, t0
    csrr t1, pmpaddr3
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr4, t0
    csrr t1, pmpaddr4
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr5, t0
    csrr t1, pmpaddr5
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr6, t0
    csrr t1, pmpaddr6
    bne t1, t0, fail
    li t0, 0x20000002
    csrw pmpaddr7, t0
    csrr t1, pmpaddr7
    bne t1, t0, fail
    csrw pmpcfg0, zero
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
