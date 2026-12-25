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
    la t0, ad_handler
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
    li s5, 0
    la t0, vm_page_a
    li s11, 0x1122334455667788
    sd s11, 0(t0)
    li s10, 0x6677889911223344
    la s7, vm_page_a
    srli s7, s7, 12
    slli s7, s7, 10
    ori s7, s7, 135
    la s6, vm_l0
    sd s7, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s3, 13
    li s8, 64
    la s2, ad_site_0
    la s9, retry_setup_0
retry_setup_0:

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
ad_site_0:
    ld t2, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    li t0, 1
    bne s5, t0, fail
    la t0, vm_page_a
    ld t1, 0(t0)
    bne t1, s11, fail
    bne t2, s11, fail
    ld t0, 0(s6)
    or t1, s7, s8
    bne t0, t1, fail
    li s5, 0
    la t0, vm_page_a
    li s11, 0x1122334455667788
    sd s11, 0(t0)
    li s10, 0x6677889911223344
    la s7, vm_page_a
    srli s7, s7, 12
    slli s7, s7, 10
    ori s7, s7, 135
    la s6, vm_l0
    sd s7, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s3, 15
    li s8, 64
    la s2, ad_site_1
    la s9, retry_setup_1
retry_setup_1:

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
ad_site_1:
    sd s10, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    li t0, 1
    bne s5, t0, fail
    la t0, vm_page_a
    ld t1, 0(t0)
    bne t1, s10, fail
    ld t0, 0(s6)
    or t1, s7, s8
    bne t0, t1, fail
    li s5, 0
    la t0, vm_page_a
    li s11, 0x1122334455667788
    sd s11, 0(t0)
    li s10, 0x6677889911223344
    la s7, vm_page_a
    srli s7, s7, 12
    slli s7, s7, 10
    ori s7, s7, 71
    la s6, vm_l0
    sd s7, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s3, 15
    li s8, 128
    la s2, ad_site_2
    la s9, retry_setup_2
retry_setup_2:

    li t4, 0x21800
    csrc mstatus, t4
    li t4, 0x20800
    csrs mstatus, t4
ad_site_2:
    sd s10, 0(s4)
    li t4, 0x20000
    csrc mstatus, t4
    li t0, 1
    bne s5, t0, fail
    la t0, vm_page_a
    ld t1, 0(t0)
    bne t1, s10, fail
    ld t0, 0(s6)
    or t1, s7, s8
    bne t0, t1, fail
    csrw satp, zero
    sfence.vma x0, x0
    j pass
.balign 4
ad_handler:
    li t0, 0x20000
    csrc mstatus, t0
    bnez s5, fail
    csrr t0, mcause
    bne t0, s3, fail
    csrr t0, mepc
    bne t0, s2, fail
    csrr t0, mtval
    bne t0, s4, fail
    ld t0, 0(s6)
    bne t0, s7, fail
    la t0, vm_page_a
    ld t1, 0(t0)
    bne t1, s11, fail
    or t0, s7, s8
    sd t0, 0(s6)
    fence rw, rw
    sfence.vma x0, x0
    li s5, 1
    csrw mepc, s9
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
