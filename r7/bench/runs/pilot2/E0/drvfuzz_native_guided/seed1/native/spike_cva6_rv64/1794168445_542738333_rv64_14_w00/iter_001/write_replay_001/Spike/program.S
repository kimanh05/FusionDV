    .section .text
    .globl  _start

_start:
    la      t0, trap_handler
    csrw    mtvec, t0

    csrr    t0, mstatus
    li      t1, 0x00003000       # set FS field to Dirty (0b11) so FP regs usable
    or      t0, t0, t1
    csrw    mstatus, t0
    csrw    fcsr, x0             # clear floating-point status

    # Relax PMP: one NAPOT entry covers the full address space to allow S-mode fetch/load/store
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1f             # R|W|X | A=NAPOT
    csrw    pmpcfg0, t0

    j       user_code

user_code:
li x13, 0x7e20d222c1b1bedd
li x14, 0x8a19962f2e4081d5
li x15, 0xec362235827c3a59
li x16, 0x307328cb7c6bf910
li x17, 0x5a6999920ef8da0b
li x18, 0xf63aa44c5f5ee03c
li x19, 0xcf995b2314ccc5dd
li x20, 0xc5a4292bce4d9846
li x8, 0x1b16c1ce0ec53825
fmv.d.x f13, x8
li x8, 0xca511e1cc146b6c2
fmv.d.x f14, x8
li x8, 0x3415223f7fc10a80
fmv.d.x f15, x8
li x8, 0x5bc2ffb461bb50d
fmv.d.x f16, x8
li x8, 0x8c96430081967cd2
fmv.d.x f17, x8
li x8, 0x3c6fb210dcb3983f
fmv.d.x f18, x8
li x8, 0x1e39eb4010f3b463
fmv.d.x f19, x8
li x8, 0xb6ec24f5f2cee76d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71ab1e7980ecce0a
sd x10, 0(x9)
li x10, 0xbcfe1c2ea7cb8877
sd x10, 8(x9)
li x10, 0xc0bdb222974d7ae2
sd x10, 16(x9)
li x10, 0xe61a680a0e8f7116
sd x10, 24(x9)
li x10, 0x5cc2f9d48b060781
sd x10, 32(x9)
li x10, 0x4af482df589c8679
sd x10, 40(x9)
li x10, 0x5b5b8f6bb46a0738
sd x10, 48(x9)
li x10, 0x87bf361ede6b86b9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0xffffffff07fcc558
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffffe266931c
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffffb2a96db2
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7fcc558
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb4
li x12, 0x8fffffdc
li x13, 0x11
li x14, 0xffffffff80ecce0a
li x15, 0x11
li x16, 0xef2b825
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x11
li x20, 0x8000000000000000
fdiv.s f15, f18, f13, rup # Post data-sensitive cleanup

exit:
    li      t0, 1                # report success
    la      t1, tohost
    sd      t0, 0(t1)
1:
    j       1b


.align 2
switch_to_s_mode:
    # Set up the page table: identity-map the 1GB region containing 0x80000000
    la      t0, pgtbl
    li      t1, (0x80000 << 10) | 0xCF # PPN=0x80000, full permissions
    sd      t1, 16(t0)

    # Write satp to enable paging (Sv39)
    li      t2, 8
    slli    t2, t2, 60
    srli    t1, t0, 12
    or      t2, t2, t1
    csrw    satp, t2
    sfence.vma

    # Set MPP to S-mode (1) and prepare for mret
    li      t0, ~(3 << 11)
    csrr    t1, mstatus
    and     t1, t1, t0
    li      t2, (1 << 11)
    or      t1, t1, t2
    csrw    mstatus, t1

    csrw    mepc, ra
    mret

.align 2
exit_s_mode:
    ecall                        # Trigger Environment Call (Cause 9)
    ret                          # Handler will actually adjust mepc to skip this spot


    .align  2
trap_handler:
    csrr    t0, mepc             # faulting PC
    csrr    t1, mcause           # trap cause
    csrr    t4, mtval

    # Extract the exception code
    slli    t5, t1, 1
    srli    t1, t5, 1

    # --- Added: handle requests to return to M-mode ---
    li      t3, 9                # Ecall from S-mode
    bne     t1, t3, check_page_fault
    # If it is an ecall, set MPP so mret returns to M-mode
    li      t2, 3 << 11
    csrs    mstatus, t2          # Set MPP to 3 (Machine)
    li      t2, 4                # Skip the ecall instruction
    j       update_mepc

check_page_fault:
    # --- Added: detect page faults (13 or 15) ---
    li      t3, 13
    beq     t1, t3, handle_as_normal_fault
    li      t3, 15
    beq     t1, t3, handle_as_normal_fault
    
    # If it's neither a page fault nor an ecall, fall back to the original logic
    j       original_logic

handle_as_normal_fault:
    # Page faults still need instruction-length decoding and skipping; reuse the original logic
    j       original_logic

original_logic:
    # Original logic: decode instruction length
    li      t2, 2                
    li      t3, 2                
    beq     t1, t3, illegal_len
    li      t3, 1                
    beq     t1, t3, instr_fault_len
    li      t3, 12               
    beq     t1, t3, instr_fault_len

    lhu     t4, 0(t0)
    j       decode_length

other_len:
    lhu     t4, 0(t0)
    j       decode_length

illegal_len:
    beqz    t4, other_len
    j       decode_length
    
instr_fault_len:
    li      t2, 4
    j       update_mepc

decode_length:
    andi    t4, t4, 3
    li      t3, 3
    bne     t4, t3, compressed_len
    li      t2, 4
    j       update_mepc

compressed_len:
    li      t2, 2

update_mepc:
    add     t0, t0, t2
    csrw    mepc, t0
    csrw    mcause, x0
    csrw    mtval, x0
    mret

    .section .data
    .balign 4096
pgtbl:
    .zero 4096
    

    .section .tohost,"aw",@progbits
    .align  6
    .globl  tohost
    .globl  fromhost
tohost:
    .dword  0
fromhost:
    .dword  0