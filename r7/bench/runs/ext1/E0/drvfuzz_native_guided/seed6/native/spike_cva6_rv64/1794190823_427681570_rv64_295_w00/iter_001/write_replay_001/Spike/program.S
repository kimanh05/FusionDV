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
li x13, 0xefa8552bd0abcab4
li x14, 0x849c4986ade76b76
li x15, 0xf835add4917284ea
li x16, 0xefec4c19542a60c9
li x17, 0xfb23ab416b1cf576
li x18, 0x5c259858bd43a1c4
li x19, 0x221004462078fa58
li x20, 0x2ee77090cc274996
li x8, 0x32fe30ed6c6b09e3
fmv.d.x f13, x8
li x8, 0x747d1a04eb05b823
fmv.d.x f14, x8
li x8, 0xb284b5918cbfae49
fmv.d.x f15, x8
li x8, 0xef41ad66e6db934a
fmv.d.x f16, x8
li x8, 0x698a9a561be374c7
fmv.d.x f17, x8
li x8, 0xb363bd94c457377d
fmv.d.x f18, x8
li x8, 0x1da13378bd471cf1
fmv.d.x f19, x8
li x8, 0x4c55f307b68ec9ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5db422c6f827fe1f
sd x10, 0(x9)
li x10, 0x2a884b44fa696700
sd x10, 8(x9)
li x10, 0xd53c2cdc6af49e9a
sd x10, 16(x9)
li x10, 0xffdd182f2988781
sd x10, 24(x9)
li x10, 0x6ed945abaaf01dd6
sd x10, 32(x9)
li x10, 0x236001856317c4ad
sd x10, 40(x9)
li x10, 0x51ea8c2ec3c91b71
sd x10, 48(x9)
li x10, 0x15592376af6ef8b4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x15
sb x9, 0(x8)
li x8, 0x6fae4004a1897311
fmv.d.x f13, x8
li x8, 0x88677efe6c4d8043
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff8440b160
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff8440b160
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x8fffffb1
li x11, 0x8fffffb9
li x12, 0x8fffffb5
li x13, 0x0
li x14, 0x1
li x15, 0x8000000000000000
li x16, 0xffffffffffffffe7
li x17, 0x13
li x18, 0x13
li x19, 0x5555555555555555
li x20, 0xd555555555555555
fdiv.s f14, f19, f13, dyn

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