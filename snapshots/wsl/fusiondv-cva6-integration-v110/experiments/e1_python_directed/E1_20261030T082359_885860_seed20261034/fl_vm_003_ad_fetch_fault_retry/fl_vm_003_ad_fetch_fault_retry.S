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
    la t0, fetch_handler
    csrw mtvec, t0

    la t0, vm_l1
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 1
    la t1, vm_root
    sd t0, 8(t1)
    la t0, vm_l0
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 1
    la t1, vm_l1
    sd t0, 0(t1)
    la t0, vm_root
    srli t0, t0, 12
    li t1, 0x8123400000000000
    or t0, t0, t1
    csrw satp, t0
    csrr t1, satp
    bne t0, t1, fail
    li s4, 0x40000000
    la s7, vm_page_a
    srli s7, s7, 12
    slli s7, s7, 10
    ori s7, s7, 11
    la s6, vm_l0
    sd s7, 0(s6)
    la t0, vm_page_a
    li t1, 0xffffffff
    sw t1, 0(t0)
    fence rw, rw
    fence.i
    sfence.vma x0, x0
    li s5, 0
    csrw mepc, s4
    li t0, 0x21800
    csrc mstatus, t0
    li t0, 0x800
    csrs mstatus, t0
    mret
fetch_done:
    li t0, 2
    bne s5, t0, fail
    ld t0, 0(s6)
    ori t1, s7, 64
    bne t0, t1, fail
    j pass
.balign 4
fetch_handler:
    li t0, 0x20000
    csrc mstatus, t0
    csrr t0, mepc
    bne t0, s4, fail
    csrr t0, mstatus
    li t1, 0x1800
    and t0, t0, t1
    li t1, 0x800
    bne t0, t1, fail
    bnez s5, fetch_after_retry
    csrr t0, mcause
    li t1, 12
    bne t0, t1, fail
    csrr t0, mtval
    bne t0, s4, fail
    ld t0, 0(s6)
    bne t0, s7, fail
    ori t0, s7, 64
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s5, 1
    mret
fetch_after_retry:
    li t0, 1
    bne s5, t0, fail
    csrr t0, mcause
    li t1, 2
    bne t0, t1, fail
    csrr t0, mtval
    li t1, 0xffffffff
    bne t0, t1, fail
    li s5, 2
    csrw satp, zero
    sfence.vma x0, x0
    la t0, fetch_done
    csrw mepc, t0
    li t0, 0x1800
    csrs mstatus, t0
    mret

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

.section .vmdata,"aw",@progbits
.balign 4096
vm_root: .zero 4096
vm_l1: .zero 4096
vm_l0: .zero 4096
vm_page_a: .zero 4096
vm_page_b: .zero 4096
