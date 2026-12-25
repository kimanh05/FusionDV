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
    la t0, vm_page_a
    li s10, 0x1122334455667788
    sd s10, 0(t0)
    la t0, vm_page_b
    li s11, 0x6677889911223344
    sd s11, 0(t0)
    la t0, vm_page_a
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    la s6, vm_l0
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
old_0:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s10, fail
    la t0, vm_page_b
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    sd t0, 0(s6)
    fence rw, rw

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
before_fence_0:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    beq t2, s10, before_ok_0
    bne t2, s11, fail
before_ok_0:
    li s1, 0x1234
    sfence.vma x0, x0

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
new_0:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s11, fail

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
store_0:
    sd s10, 8(s4)
    li t4, 0x20000
    csrc mstatus, t4
    la t0, vm_page_b
    ld t1, 8(t0)
    bne t1, s10, fail
    la t0, vm_page_a
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    la s6, vm_l0
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
old_1:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s10, fail
    la t0, vm_page_b
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    sd t0, 0(s6)
    fence rw, rw

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
before_fence_1:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    beq t2, s10, before_ok_1
    bne t2, s11, fail
before_ok_1:
    li s1, 0x1234
    sfence.vma s4, x0

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
new_1:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s11, fail

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
store_1:
    sd s10, 8(s4)
    li t4, 0x20000
    csrc mstatus, t4
    la t0, vm_page_b
    ld t1, 8(t0)
    bne t1, s10, fail
    la t0, vm_page_a
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    la s6, vm_l0
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
old_2:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s10, fail
    la t0, vm_page_b
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    sd t0, 0(s6)
    fence rw, rw

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
before_fence_2:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    beq t2, s10, before_ok_2
    bne t2, s11, fail
before_ok_2:
    li s1, 0x1234
    sfence.vma x0, s1

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
new_2:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s11, fail

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
store_2:
    sd s10, 8(s4)
    li t4, 0x20000
    csrc mstatus, t4
    la t0, vm_page_b
    ld t1, 8(t0)
    bne t1, s10, fail
    la t0, vm_page_a
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    la s6, vm_l0
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
old_3:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s10, fail
    la t0, vm_page_b
    srli t0, t0, 12
    slli t0, t0, 10
    ori t0, t0, 199
    sd t0, 0(s6)
    fence rw, rw

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
before_fence_3:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    beq t2, s10, before_ok_3
    bne t2, s11, fail
before_ok_3:
    li s1, 0x1234
    sfence.vma s4, s1

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
new_3:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    bne t2, s11, fail

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
store_3:
    sd s10, 8(s4)
    li t4, 0x20000
    csrc mstatus, t4
    la t0, vm_page_b
    ld t1, 8(t0)
    bne t1, s10, fail
    csrw satp, zero
    sfence.vma x0, x0
    j pass
.balign 4
unexpected_trap:
    li t0, 0x20000
    csrc mstatus, t0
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

.section .vmdata,"aw",@progbits
.balign 4096
vm_root: .zero 4096
vm_l1: .zero 4096
vm_l0: .zero 4096
vm_page_a: .zero 4096
vm_page_b: .zero 4096
