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
li x13, 0xc915ce4004d6537d
li x14, 0x863da56dcd3bbdbb
li x15, 0xb756c7553f2a3d77
li x16, 0xfee9426811a27c9c
li x17, 0x9d76fd965f627641
li x18, 0x7e70cae585865763
li x19, 0x68693ac11f5465b1
li x20, 0xcdbc6b8ecc0bc5a
li x8, 0x9fddaaf4bcf2a6e0
fmv.d.x f13, x8
li x8, 0xc66924349e02af5c
fmv.d.x f14, x8
li x8, 0x2f7123e826848416
fmv.d.x f15, x8
li x8, 0x70db7ce5244ef3f3
fmv.d.x f16, x8
li x8, 0x26d7350dbf16d99b
fmv.d.x f17, x8
li x8, 0xfd9d316658952ab7
fmv.d.x f18, x8
li x8, 0x63a2d27a9aa2d269
fmv.d.x f19, x8
li x8, 0xdd9beda30efaedba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x75f2e0c275d34ac3
sd x10, 0(x9)
li x10, 0x1034b83b844b3f4
sd x10, 8(x9)
li x10, 0x1cd96eb36786c8d
sd x10, 16(x9)
li x10, 0x7e9113e3c0ec7aa
sd x10, 24(x9)
li x10, 0x4097bde2e23eec50
sd x10, 32(x9)
li x10, 0x841aab6e8b5471c4
sd x10, 40(x9)
li x10, 0xdf36c8d1da5e49b5
sd x10, 48(x9)
li x10, 0xa6b0d67a27c250bb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
c.srai x14, 2
li x11, 2415919066
c.lw x15, 8(x11)
fround.d f17, f13, rne
csrrs x17, fflags, x0
fmsub.d f20, f17, f16, f15, rne
csrrs x16, fflags, x0
fmv.w.x f16, x14
csrrs x19, fflags, x0
li x20, 8153325371034593244
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval2, x20
li x13, 4
csrrs x20, frm, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x18
fmax.d f16, f15, f18
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2321268915 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3006066456 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x18, x15
fmaxm.d f14, f17, f18
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x19
divu x19, x18, x16
csrrwi x13, instret, 30
li x16, 1 # SDModel boundary_value: integer boundary operand
and x14, x16, x17
slti x13, x16, -38
li x10, 2415919067
c.lw x15, 8(x10)
fleq.d x18, f15, f16
csrrs x17, fflags, x0
fmv.x.w x20, f15
csrrs x19, fflags, x0
fcvt.s.lu f18, x18, rtz
csrrs x15, fflags, x0
fence.i
fence.i
fle.s x19, f16, f15
csrrs x19, fflags, x0
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 24
fmin.d f20, f19, f16
csrrs x15, fflags, x0
li x11, 2415919042
flw f19, 0(x11)
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x15, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x18, x20, x20
li x8, 2415919046
c.ld x14, 0(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fence.i
fmax.s f18, f17, f16
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x18
fsub.d f20, f15, f15, rmm
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rmm
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x18, x17
c.mv x14, x17
fminm.d f20, f14, f16
csrrs x15, fflags, x0
mulw x18, x15, x13
c.ebreak
fmv.d.x f16, x20
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 5(x10)
subw x14, x18, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
remw x20, x13, x14
lui x19, 90112
fltq.s x17, f16, f17
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f15, f17, dyn
csrrs x19, fflags, x0
fence rw, irw
fround.d f15, f14, dyn
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 0(x11)
csrrsi x20, dcsr, 16
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addiw x18, -27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
subw x20, x20, x15
li x9, 2415919043
sw x20, 14(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x16, f16, f20
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f16, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f20, f15, rmm
csrrs x17, fflags, x0
fmaxm.s f14, f17, f19
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
srli x20, x14, 10
fence.i
li x8, 2415919068
sh x15, 9(x8)
li x2, 2415919071
c.lwsp x13, 16(sp)
mulh x17, x18, x14
fle.s x18, f13, f14
csrrs x14, fflags, x0
li x2, 2415919069
c.lwsp x14, 16(sp)
c.nop
li x17, 27
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919046
ld x19, 15(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x14, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x18, x16, x18
fence.i
xor x13, x18, x13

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