.section .text.init,"ax",@progbits
.globl _start
_start:

    .option norvc
    csrw mie, zero
    csrw medeleg, zero
    csrw satp, zero
    # Unlocked TOR RWX covers program and tohost for S/U execution.
    csrw pmpcfg0, zero
    li t0, 0x24000000
    csrw pmpaddr0, t0
    li t0, 15
    csrw pmpcfg0, t0
    csrr t1, pmpcfg0
    andi t1, t1, 255
    bne t0, t1, fail
    la t0, machine_handler
    ori t0, t0, 1
    csrw mtvec, t0
    la t0, supervisor_handler
    ori t0, t0, 1
    csrw stvec, t0
    li s7, 0
    la s0, user_first
    csrw mepc, s0
    li t0, 0x21800
    csrc mstatus, t0
    mret
user_first:
    .word 0xffffffff
    j fail
user_second:
    .word 0xffffffff
    j fail
user_done:
    li t0, 2
    bne s7, t0, fail
    j pass
    .balign 256
machine_handler:
    bnez s7, fail
    csrr t0, mcause
    li t1, 2
    bne t0, t1, fail
    csrr t0, mepc
    bne t0, s0, fail
    csrr t0, mtval
    li t1, 0xffffffff
    bne t0, t1, fail
    csrr t0, mstatus
    li t1, 0x1800
    and t0, t0, t1
    bnez t0, fail
    li s7, 1
    li t0, 4
    csrw medeleg, t0
    csrr t1, medeleg
    and t1, t1, t0
    bne t1, t0, fail
    la s0, user_second
    csrw mepc, s0
    mret
    .balign 256
supervisor_handler:
    li t0, 1
    bne s7, t0, fail
    csrr t0, scause
    li t1, 2
    bne t0, t1, fail
    csrr t0, sepc
    bne t0, s0, fail
    csrr t0, stval
    li t1, 0xffffffff
    bne t0, t1, fail
    csrr t0, sstatus
    andi t0, t0, 256
    bnez t0, fail
    li s7, 2
    la t0, user_done
    csrw sepc, t0
    sret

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
