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
li x13, 0xbf609e7dd32a8a0d
li x14, 0xbbf93debf6385c9e
li x15, 0x1a86a793470824e5
li x16, 0x886faaa9c9601def
li x17, 0x5a2718293bfb3dac
li x18, 0xf7d6bf7d303f9c28
li x19, 0x763cfc2fa0a35d66
li x20, 0xaa8e070b0b486e38
li x8, 0x5e68c950123443ad
fmv.d.x f13, x8
li x8, 0x16630aed7aa498b
fmv.d.x f14, x8
li x8, 0xfa22b04ef606f728
fmv.d.x f15, x8
li x8, 0x8b62024d1544e74a
fmv.d.x f16, x8
li x8, 0x56a683dae7715de5
fmv.d.x f17, x8
li x8, 0x2467061c505f5b76
fmv.d.x f18, x8
li x8, 0x2c1732a56257b609
fmv.d.x f19, x8
li x8, 0xbe7806da066c4a52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf32a2ca470bc05de
sd x10, 0(x9)
li x10, 0x19be6e016a5b9c06
sd x10, 8(x9)
li x10, 0xf1260e3004822d2f
sd x10, 16(x9)
li x10, 0xee17af20f1c7691d
sd x10, 24(x9)
li x10, 0xf1717bc893fbb011
sd x10, 32(x9)
li x10, 0x954d1b89f2179a0d
sd x10, 40(x9)
li x10, 0x2fb4d7b69a9003d4
sd x10, 48(x9)
li x10, 0xf2ec22fad80834df
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0xffffffff807fffff
fmv.d.x f13, x8
li x8, 0xffffffff00000000
fmv.d.x f14, x8
li x8, 0xffffffff00000001
fmv.d.x f15, x8
li x8, 0x4033000000000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff880b98b7
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff007fffff
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffcb
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb2
li x13, 0x0
li x14, 0x13
li x15, 0x2
li x16, 0x0
li x17, 0x13
li x18, 0x1
li x19, 0xaaaaaaaaaaaaaaaa
li x20, 0x13
fsqrt.s f16, f16, dyn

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