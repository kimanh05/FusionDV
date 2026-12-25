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
li x13, 0xd35f0ff0bd26503d
li x14, 0x8ff9c070177bf540
li x15, 0x74da77cc3e220fc9
li x16, 0x4afa6c1e6581a822
li x17, 0x23a846b19fe33f6a
li x18, 0x541136c5e318cb5c
li x19, 0x227df091bcc0ff27
li x20, 0xad6c614e6f8017ed
li x8, 0x7ac7a1fff6b61583
fmv.d.x f13, x8
li x8, 0x758b05d4edd01445
fmv.d.x f14, x8
li x8, 0x74b5b79e85d83def
fmv.d.x f15, x8
li x8, 0x3f8796e8e348df05
fmv.d.x f16, x8
li x8, 0xb730b113102f111b
fmv.d.x f17, x8
li x8, 0x399ceb34d9464e30
fmv.d.x f18, x8
li x8, 0x4e3cb5af6fa4b7cb
fmv.d.x f19, x8
li x8, 0x8c6118ced4895285
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3f04a1a34273534e
sd x10, 0(x9)
li x10, 0xf6dce448554c425d
sd x10, 8(x9)
li x10, 0x5b420248cf3d7fdf
sd x10, 16(x9)
li x10, 0x8b1a58568fc0b75d
sd x10, 24(x9)
li x10, 0xa34133dc4a227f5a
sd x10, 32(x9)
li x10, 0x16576a56b59af494
sd x10, 40(x9)
li x10, 0x4fa036d5eb6e982d
sd x10, 48(x9)
li x10, 0x4b188732eb56ed78
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.andi x13, 1
or x13, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.or x14, x14
fence.i
csrrs x20, fflags, x0
fcvt.d.s f14, f17
csrrs x16, fflags, x0
lui x16, 548864
fence.i
fmax.s f18, f16, f16
csrrs x15, fflags, x0
csrrs x17, fflags, x0
fadd.s f17, f20, f17, rne
csrrs x17, fflags, x0
li x9, 2415919066
lbu x14, 14(x9)
xori x14, x20, -1674
fdiv.s f19, f14, f14, rtz
csrrs x13, fflags, x0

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