.section .text.init,"ax",@progbits
.globl _start
_start:

    .option norvc
    csrw mie, zero
    csrw medeleg, zero
    li t0, 0x20000
    csrc mstatus, t0
    csrw satp, zero
    csrw pmpcfg0, zero
    li t0, 0x24000000
    csrw pmpaddr0, t0
    li t0, 15
    csrw pmpcfg0, t0
    la t0, unexpected_trap
    csrw mtvec, t0
    csrr t0, satp
    bnez t0, fail
    li t0, 0x0000000000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x00000fffffffffff
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000001
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000002
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000004
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000010
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000020
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000040
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000080
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000100
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000200
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000400
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000000800
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000001000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000002000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000004000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000008000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000010000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000020000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000040000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000080000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000100000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000200000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000400000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000800000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000001000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000002000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000004000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000008000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000010000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000020000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000040000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000080000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000100000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000200000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000400000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000800000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000001000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000002000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000004000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000008000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000010000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000020000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000040000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000080000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0ffff00000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000100000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000200000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000400000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0000800000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0001000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0002000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0004000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0008000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0010000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0020000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0040000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0080000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0100000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0200000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0400000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x0800000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x80000fffffffffff
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000001
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000002
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000004
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000010
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000020
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000040
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000080
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000100
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000200
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000400
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000000800
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000001000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000002000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000004000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000008000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000010000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000020000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000040000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000080000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000100000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000200000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000400000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000800000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000001000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000002000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000004000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000008000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000010000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000020000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000040000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000080000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000100000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000200000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000400000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000800000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000001000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000002000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000004000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000008000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000010000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000020000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000040000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000080000000000
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8ffff00000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000100000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000200000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000400000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8000800000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8001000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8002000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8004000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8008000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8010000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8020000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8040000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8080000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8100000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8200000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8400000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li t0, 0x8800000000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, t0, fail
    li s0, 0x8123400000080008
    csrw satp, s0
    li t0, 0xf432100000080008
    csrw satp, t0
    csrr t1, satp
    bne t1, s0, fail
    li t0, 0xf123400000080009
    csrw satp, t0
    csrr t1, satp
    bne t1, s0, fail
    li t0, 0xf432100000080009
    csrw satp, t0
    csrr t1, satp
    bne t1, s0, fail
    csrw satp, zero
    sfence.vma x0, x0
    j pass
.balign 4
unexpected_trap:
    j fail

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
