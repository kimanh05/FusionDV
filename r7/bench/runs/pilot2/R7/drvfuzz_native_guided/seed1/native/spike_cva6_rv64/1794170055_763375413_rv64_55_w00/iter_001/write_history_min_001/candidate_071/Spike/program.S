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
li x13, 0xe46c6beddd24411a
li x14, 0x3a6677a1b24ddcad
li x15, 0x87f031e04d5e276
li x16, 0x95800ee0788ee3ec
li x17, 0x822fd0b658f4b10a
li x18, 0xa0fd511b34798813
li x19, 0x42a511f3bf005213
li x20, 0xeb8c0754418fe88b
li x8, 0xbd977be35bb517c3
fmv.d.x f13, x8
li x8, 0x7dc60e0bb2be273c
fmv.d.x f14, x8
li x8, 0x5cc2f829413e21f6
fmv.d.x f15, x8
li x8, 0xa50266d2ee3c1e19
fmv.d.x f16, x8
li x8, 0xd6a43cbfdd667c32
fmv.d.x f17, x8
li x8, 0x922155cd3707624b
fmv.d.x f18, x8
li x8, 0x1d5d4597da5fe725
fmv.d.x f19, x8
li x8, 0x604a28bf3eb358b6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5a66a2144a9dfc6b
sd x10, 0(x9)
li x10, 0x66ac47a2e87cb5ff
sd x10, 8(x9)
li x10, 0xfbfcbfa79997eb27
sd x10, 16(x9)
li x10, 0x6500cc6b941bcd11
sd x10, 24(x9)
li x10, 0xa405c2d5ea14f638
sd x10, 32(x9)
li x10, 0x4c7714214e9f7083
sd x10, 40(x9)
li x10, 0x3045956f063aed92
sd x10, 48(x9)
li x10, 0x19c3c3221220965b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
c.mv x15, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x15, x17
csrrci x14, fflags, 13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f17, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrs x16, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.w f13, x20
csrrs x18, fflags, x0
fsgnjn.s f13, f13, f13
csrrs x16, fflags, x0
fcvt.l.s x16, f13, dyn
csrrs x20, fflags, x0
csrrs x13, fflags, x0
fmv.w.x f18, x18
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f19, x15, rmm
csrrs x20, fflags, x0
fence.i
fmadd.s f14, f19, f20, f13, dyn
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x16
csrrwi x17, dscratch0, 28
li x11, 2415919048
sh x15, 15(x11)
csrrs x15, fflags, x0
fence.tso
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x14, 1904
fmv.x.d x16, f15
csrrs x20, fflags, x0
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x13
c.li x18, 15
li x10, 2415919045
lbu x14, 8(x10)
fsgnjn.s f13, f15, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x17, x14
fdiv.s f19, f20, f20, rtz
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