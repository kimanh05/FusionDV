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
li x13, 0x7903e202d6f26a6a
li x14, 0x54e44894656f82f0
li x15, 0x8973b57d40710d13
li x16, 0x884f60d7e361aefb
li x17, 0x69a86f2d35065fd3
li x18, 0x4f437f2bd72b0af2
li x19, 0x7a2b6fef011c5a0a
li x20, 0x8a4dc28ca7e62cbe
li x8, 0x8875fd9a349cb5c5
fmv.d.x f13, x8
li x8, 0x2cbf259bb09a4289
fmv.d.x f14, x8
li x8, 0x45f596104b49aa97
fmv.d.x f15, x8
li x8, 0xbc1d50ca8e41e113
fmv.d.x f16, x8
li x8, 0x8d21dbdbdcc52f26
fmv.d.x f17, x8
li x8, 0xf1380596a4ed2dfd
fmv.d.x f18, x8
li x8, 0x51e4bc62450c0bed
fmv.d.x f19, x8
li x8, 0x96486a248f9ff143
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x997b93568a0a6916
sd x10, 0(x9)
li x10, 0xc8f1a030bdd79f43
sd x10, 8(x9)
li x10, 0xa47c502e6d55df71
sd x10, 16(x9)
li x10, 0x2804a6142cc7c04a
sd x10, 24(x9)
li x10, 0x88f5000620db89e5
sd x10, 32(x9)
li x10, 0xcdc0c5dcca6c7de
sd x10, 40(x9)
li x10, 0xd624ddc7ee7bab3
sd x10, 48(x9)
li x10, 0x4a58045ef04e9f03
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8875fd9a349cb5c5
fmv.d.x f13, x8
li x8, 0x2cbf259bb09a4289
fmv.d.x f14, x8
li x8, 0x7fffffffffffffff
fmv.d.x f15, x8
li x8, 0x51e4bc62450c0bed
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xf1380596a4ed2dfd
fmv.d.x f18, x8
li x8, 0x51e4bc62450c0bed
fmv.d.x f19, x8
li x8, 0xfff0000000000001
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x11
li x14, 0x0
li x15, 0x7fffffffffffffff
li x16, 0x10
li x17, 0x11
li x18, 0x8000000000000010
li x19, 0x7fffffffffffffff
li x20, 0x7fffffffffffffff
fdiv.s f16, f17, f13, rdn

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