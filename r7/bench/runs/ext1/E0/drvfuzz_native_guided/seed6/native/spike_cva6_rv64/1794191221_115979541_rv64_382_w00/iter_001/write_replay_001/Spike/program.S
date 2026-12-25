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
li x13, 0xc2b52fc4d28bcbc2
li x14, 0xff50a68278933ba7
li x15, 0xf33917a381682550
li x16, 0xada7f592ea3487ae
li x17, 0xb55da78fb5e56755
li x18, 0xbbf8869e02ee5488
li x19, 0x238d4a396252f04c
li x20, 0x9784b90f1af3f310
li x8, 0x1258bf2aee82fe47
fmv.d.x f13, x8
li x8, 0xa6a0d81815b4433c
fmv.d.x f14, x8
li x8, 0x55ed3c8207aa8010
fmv.d.x f15, x8
li x8, 0xb0688e9d3df700ec
fmv.d.x f16, x8
li x8, 0x4b7666ab9bb248b1
fmv.d.x f17, x8
li x8, 0xd02b326f3f166ca0
fmv.d.x f18, x8
li x8, 0x9d6a9a7419496140
fmv.d.x f19, x8
li x8, 0xf80ad89f9c09b0fe
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8f7333a194aba64e
sd x10, 0(x9)
li x10, 0x8e67466ed8b93d76
sd x10, 8(x9)
li x10, 0x36f12ae34a31129d
sd x10, 16(x9)
li x10, 0x1017e0663a189520
sd x10, 24(x9)
li x10, 0x6885beb16b89ad24
sd x10, 32(x9)
li x10, 0xe73e4fbc8361f7a1
sd x10, 40(x9)
li x10, 0x6cc152ea4dfc4028
sd x10, 48(x9)
li x10, 0xf33a1cf50a6d8d89
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0xffffffff1c19012e
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff00000001
fmv.d.x f16, x8
li x8, 0xffffffffff800000
fmv.d.x f17, x8
li x8, 0xfffffffff2faf48d
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0xffffffff007ffffe
fmv.d.x f20, x8
li x8, 0xf2faf48d
li x9, 0x8fffffab
li x10, 0x8fffffb6
li x11, 0x8fffffbc
li x12, 0x8fffffd6
li x13, 0x17
li x14, 0x17
li x15, 0x0
li x16, 0x0
li x17, 0x17
li x18, 0x17
li x19, 0x17
li x20, 0xffffffffffffffff
fdiv.s f16, f13, f18, rdn # Post data-sensitive cleanup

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