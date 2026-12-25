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
li x13, 0xed1224aa42814b39
li x14, 0xcc74983c72134a02
li x15, 0x5a2ef3764da74f53
li x16, 0x919354f8d5a57a7e
li x17, 0x7060837377c4414e
li x18, 0x20c6a8b9a7377007
li x19, 0x263cfc184710be02
li x20, 0x229ffd2063b301b3
li x8, 0xa2df812aa9ba715f
fmv.d.x f13, x8
li x8, 0x8aee98401612f585
fmv.d.x f14, x8
li x8, 0xd611266d64af2199
fmv.d.x f15, x8
li x8, 0x919ea519bf05175f
fmv.d.x f16, x8
li x8, 0xf5ca8b0082d16cfb
fmv.d.x f17, x8
li x8, 0x7ebf1982911d5574
fmv.d.x f18, x8
li x8, 0x28d87e8f4f3877f1
fmv.d.x f19, x8
li x8, 0x6d1e4268c091122f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x89ad31a7c053cb99
sd x10, 0(x9)
li x10, 0xd1d83ed3bc4839ab
sd x10, 8(x9)
li x10, 0xb397ae45eca82807
sd x10, 16(x9)
li x10, 0xe322c8af1b850821
sd x10, 24(x9)
li x10, 0x58c9e519b0bcfd0b
sd x10, 32(x9)
li x10, 0x2bf85e4d91c1d57c
sd x10, 40(x9)
li x10, 0x60624f4b5facf10f
sd x10, 48(x9)
li x10, 0x68785360352a2f81
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x68
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff4f7fffff
fmv.d.x f14, x8
li x8, 0x7ff0000000000000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xf5ca8b0082d16cfb
fmv.d.x f17, x8
li x8, 0x7ff0000000000000
fmv.d.x f18, x8
li x8, 0xfff0000000000000
fmv.d.x f19, x8
li x8, 0xffffffff5eaaaaab
fmv.d.x f20, x8
li x8, 0xfff0000000000000
li x9, 0x8fffffb8
li x10, 0x0
li x11, 0x8fffffd6
li x12, 0x8fffffde
li x13, 0x11
li x14, 0x1
li x15, 0x11
li x16, 0x11
li x17, 0x8000000000000000
li x18, 0x11
li x19, 0x7fffffffffffffff
li x20, 0x11
fcvt.s.d f20, f15, dyn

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