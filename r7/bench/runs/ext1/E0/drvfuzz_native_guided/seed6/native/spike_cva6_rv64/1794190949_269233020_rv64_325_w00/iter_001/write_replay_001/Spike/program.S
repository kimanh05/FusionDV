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
li x13, 0x1cbfedf78c07db28
li x14, 0xc1dd737290177497
li x15, 0x21df22b7a3819ff3
li x16, 0x530ba10312b98e2b
li x17, 0x98f3baa938211638
li x18, 0x8584172139e80efb
li x19, 0xd50010f70661da76
li x20, 0x7f910956bce926f4
li x8, 0xb04b4d5e9b3e127a
fmv.d.x f13, x8
li x8, 0xe6486ea61641635d
fmv.d.x f14, x8
li x8, 0x667491c71d764751
fmv.d.x f15, x8
li x8, 0x8b1ad52a9951da24
fmv.d.x f16, x8
li x8, 0xc9628cd622de7815
fmv.d.x f17, x8
li x8, 0x77236a5f5392467e
fmv.d.x f18, x8
li x8, 0xa81ae9b21960da78
fmv.d.x f19, x8
li x8, 0xb69559a3106ce504
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc26daf42dbf8b20a
sd x10, 0(x9)
li x10, 0xc40618e8ad9501df
sd x10, 8(x9)
li x10, 0xabe1516ba728c7b2
sd x10, 16(x9)
li x10, 0xb4a8f86ce543b2e0
sd x10, 24(x9)
li x10, 0x88fb78abb91dd651
sd x10, 32(x9)
li x10, 0x36b9edd7427e8bb0
sd x10, 40(x9)
li x10, 0x59f467fea9e482d8
sd x10, 48(x9)
li x10, 0xbca24ef6cc42301d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0xffffffff009f3ca3
fmv.d.x f13, x8
li x8, 0x75648032402b88e6
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7b6c3072be02c2cc
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x36a0000000000000
fmv.d.x f20, x8
li x8, 0x7b6c3072be02c2cc
li x9, 0x8fffffcd
li x10, 0x0
li x11, 0x8fffffca
li x12, 0x8fffffae
li x13, 0x13
li x14, 0x7fffffffffffffff
li x15, 0x13
li x16, 0x1000
li x17, 0x13
li x18, 0x13
li x19, 0x13
li x20, 0x169
fdiv.d f20, f14, f17, dyn # Post data-sensitive cleanup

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