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
li x13, 0xa0f0fffc4e92c852
li x14, 0x67a0ef6295377d6b
li x15, 0xb69633084d740b9a
li x16, 0x2149ac851232bf04
li x17, 0xe8b63303b5c9a070
li x18, 0x7d2ea597adc6497c
li x19, 0xb1813e72f2f88a58
li x20, 0x401bdbf608529e60
li x8, 0x4b717b00a8faa929
fmv.d.x f13, x8
li x8, 0x630bfad8a09636c9
fmv.d.x f14, x8
li x8, 0x9791e7ad867e8106
fmv.d.x f15, x8
li x8, 0x7655a238a45ca266
fmv.d.x f16, x8
li x8, 0xcf259289e8b97d2d
fmv.d.x f17, x8
li x8, 0x28fb2a94b0f2f503
fmv.d.x f18, x8
li x8, 0x73cf3bfd99259880
fmv.d.x f19, x8
li x8, 0x6b8a89f6a126a159
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb556dd1233a565d0
sd x10, 0(x9)
li x10, 0x1a650ca769c2b4ef
sd x10, 8(x9)
li x10, 0x17769f5ccddabce9
sd x10, 16(x9)
li x10, 0x17ff96b3ce2bfefb
sd x10, 24(x9)
li x10, 0x1e885cc164e964ac
sd x10, 32(x9)
li x10, 0x93bf77d8fac7c9e6
sd x10, 40(x9)
li x10, 0x3d811ebcb272a802
sd x10, 48(x9)
li x10, 0x1737b564f4140f25
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fclass.d x16, f17
csrrs x14, fflags, x0
froundnx.s f16, f17, dyn
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x19
li x17, 3901597133850077149
csrrs x19, dscratch1, x17
csrrwi x14, fcsr, 7
fence.i
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 2(x12)
csrrs x17, fflags, x0
fsub.d f15, f20, f19, dyn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rne
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, rup
csrrs x16, fflags, x0
csrrsi x17, dscratch1, 8
c.nop
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x18
fround.s f16, f17, dyn
csrrs x19, fflags, x0
subw x14, x14, x20
or x13, x13, x14
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
add x18, x18, x17
fence.i
divu x16, x16, x15
fcvt.lu.d x13, f13, rtz
csrrs x20, fflags, x0
mulhsu x17, x18, x15
fclass.d x19, f14
csrrs x18, fflags, x0
sraw x14, x14, x19
addi x15, x20, -1859
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x20, x15
fli.d f20, 0.875
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fence.i
csrrci x17, dscratch0, 0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x16, x13
fence.i
fcvt.s.l f13, x13, rne
csrrs x13, fflags, x0
li x8, 2415919054
ld x14, 7(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x14, x14
li x18, 89
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, fcsr, x18
fclass.s x19, f18
csrrs x19, fflags, x0
li x8, 2415919037
c.sd x15, 8(x8)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 5(x11)
fmaxm.d f17, f19, f17
csrrs x16, fflags, x0
fleq.d x14, f17, f13
csrrs x18, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x18, rdn
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x14
andi x15, x15, 137
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sra x17, x14, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x17, x18, -900
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x17, rtz
csrrs x15, fflags, x0
li x11, 2415919061
fsd f14, 14(x11)
csrrs x16, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, dyn
csrrs x14, fflags, x0
addi x20, x19, -1895
fleq.d x17, f19, f14
csrrs x17, fflags, x0
subw x14, x20, x20
flt.s x20, f14, f17
csrrs x14, fflags, x0
feq.s x18, f14, f14
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fmaxm.d f18, f17, f14
csrrs x19, fflags, x0
remw x18, x15, x18
csrrsi x17, mtval2, 27
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 12(x10)
fence.i
remuw x17, x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f20, f15, f13
csrrs x17, fflags, x0
c.ebreak
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 16(x9)
xor x20, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x16, x18
mulhsu x14, x14, x20
fltq.d x14, f14, f17
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x13
feq.d x13, f14, f14
csrrs x19, fflags, x0
fmadd.s f17, f13, f16, f15, rdn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x2, 2415919059
c.sdsp x16, 0(sp)
c.addw x13, x13
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x19, x20, x13
fcvt.w.s x19, f13, rup
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
lui x14, 954368
flt.s x15, f20, f18
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x20
fcvt.d.l f17, x19, dyn
csrrs x13, fflags, x0
fence.i
fence.i
xori x19, x18, 1919
fleq.s x17, f13, f16
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f13, f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srli x14, 13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.l f14, x13, dyn
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x2, 2415919063
c.sdsp x15, 0(sp)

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