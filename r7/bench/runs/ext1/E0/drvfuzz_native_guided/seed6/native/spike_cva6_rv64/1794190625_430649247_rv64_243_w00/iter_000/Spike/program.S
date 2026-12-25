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
li x13, 0xd3f40df79b3f2510
li x14, 0xb9dfb84a90582e2a
li x15, 0xd81df0f5543e6d8b
li x16, 0x535312c7e298abb1
li x17, 0xbb3f8c353f92c1e0
li x18, 0x19ad669f1196c79a
li x19, 0xaf0562de7858b447
li x20, 0x73b536aa3fcdf0e6
li x8, 0x30db81e7b0655c69
fmv.d.x f13, x8
li x8, 0xef4697f2a0767ede
fmv.d.x f14, x8
li x8, 0x74b27a82d8e0e106
fmv.d.x f15, x8
li x8, 0xe3d97e4ac743c3fb
fmv.d.x f16, x8
li x8, 0x4a6ff2634b772fd
fmv.d.x f17, x8
li x8, 0xc1a3563e0a3da554
fmv.d.x f18, x8
li x8, 0xa78737543b0c9c7c
fmv.d.x f19, x8
li x8, 0xfd1ad4cf8c6c90c1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe8c4a25541a91ea5
sd x10, 0(x9)
li x10, 0xcd456f77971e66f1
sd x10, 8(x9)
li x10, 0x60e438773142bd36
sd x10, 16(x9)
li x10, 0xf4ee0c36ea6332af
sd x10, 24(x9)
li x10, 0x19e898e00591c4fc
sd x10, 32(x9)
li x10, 0xd8bada6423ea9fc4
sd x10, 40(x9)
li x10, 0x27eee111262bc8ef
sd x10, 48(x9)
li x10, 0xb3dcee720837e6b7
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
fcvt.d.s f19, f13
csrrs x17, fflags, x0
c.addi16sp sp, 16
fence.i
li x12, 2415919039
fsw f20, 7(x12)
csrrs x19, fflags, x0
csrrwi x14, fflags, 27
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x17, x13, -431
slti x20, x17, -1561
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x19, x20, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 16(x11)
csrrs x13, fflags, x0
fnmsub.s f18, f17, f20, f16, dyn
csrrs x18, fflags, x0
li x9, 2415919051
c.ld x13, 8(x9)
div x15, x14, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
fcvt.l.s x16, f17, rdn
csrrs x15, fflags, x0
fcvt.l.d x13, f20, dyn
csrrs x18, fflags, x0
li x2, 2415919045
c.lwsp x13, 4(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, dyn
csrrs x19, fflags, x0
c.li x20, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x14, -7957186972109334038
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, dscratch0, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x16, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f13, f19, f13, dyn
csrrs x18, fflags, x0
fcvt.l.s x18, f15, rdn
csrrs x14, fflags, x0
c.slli x13, 44
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
mulhsu x15, x14, x13
fdiv.d f15, f18, f15, rdn
csrrs x18, fflags, x0
fence.i
fli.d f18, 0x1.0p-7
csrrs x19, fflags, x0
fadd.d f14, f13, f16, rne
csrrs x17, fflags, x0
li x2, 2415919056
c.swsp x20, 16(sp)
fence i, iw
srl x16, x13, x17
fence.i
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x18
divu x17, x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f15, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f20, f16, f13
csrrs x19, fflags, x0
fmax.s f20, f14, f13
csrrs x18, fflags, x0
mulhu x14, x20, x17
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x16, x20
fdiv.d f20, f14, f14, rne
csrrs x16, fflags, x0
fcvt.w.s x16, f14, rup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x15
li x16, 1869950809063525904
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 41
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 23164168 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2449455076 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.andi x13, -19
c.or x14, x14
sllw x15, x19, x15
flt.d x19, f20, f17
csrrs x19, fflags, x0
fcvt.d.wu f16, x16
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x16, x13
fnmsub.s f16, f17, f13, f15, rmm
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x15
fence.i
fence.i
fsub.s f18, f13, f14, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x17, f19, rtz
csrrs x17, fflags, x0
sra x14, x18, x20
mulh x18, x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x14
li x2, 2415919062
c.lwsp x13, 8(sp)
li x2, 2415919047
c.swsp x20, 8(sp)
fence.i
fcvt.w.s x18, f15, rtz
csrrs x19, fflags, x0
feq.s x17, f18, f17
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 1693
fence.i
remu x13, x19, x15
fmsub.d f19, f15, f17, f13, dyn
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x20, x20, x19
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 4(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fmsub.d f15, f16, f18, f19, dyn
csrrs x14, fflags, x0
fcvt.wu.d x14, f15, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919072
flw f18, 4(x12)
csrrs x13, fflags, x0
sll x15, x13, x19
fsub.d f14, f17, f15, dyn
csrrs x14, fflags, x0
fcvt.wu.s x17, f20, rdn
csrrs x16, fflags, x0
fle.s x16, f16, f15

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