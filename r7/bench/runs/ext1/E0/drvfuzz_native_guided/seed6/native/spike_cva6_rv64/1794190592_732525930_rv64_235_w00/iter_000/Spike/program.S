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
li x13, 0x83f6e2cdff61582a
li x14, 0x8a950b449cbe6ca5
li x15, 0xb3a2925577522b26
li x16, 0x5f5acfe72381c9f2
li x17, 0x1261238456b3fb08
li x18, 0xae21011bf0b536bf
li x19, 0x70d690969c29b60b
li x20, 0xfc4a2b1ba78c0e22
li x8, 0xefee6324581ea1b6
fmv.d.x f13, x8
li x8, 0x579bb13354bc9d38
fmv.d.x f14, x8
li x8, 0xb3152463036aeed7
fmv.d.x f15, x8
li x8, 0x33a5951ad94eb3fb
fmv.d.x f16, x8
li x8, 0x9febb847efccc92d
fmv.d.x f17, x8
li x8, 0xcf6489f65ea87ee3
fmv.d.x f18, x8
li x8, 0x78c8daddb7285bb6
fmv.d.x f19, x8
li x8, 0x3b39fad1b9205ad3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe39e4dd83af215ce
sd x10, 0(x9)
li x10, 0xd9e8b7b3d6fa0f0d
sd x10, 8(x9)
li x10, 0x6b9ecff8ec5fdbe2
sd x10, 16(x9)
li x10, 0xc8c2eea51300ac14
sd x10, 24(x9)
li x10, 0xf010376b1cdb64a1
sd x10, 32(x9)
li x10, 0x4ea41f1f36980c78
sd x10, 40(x9)
li x10, 0x1d716b6fbd756327
sd x10, 48(x9)
li x10, 0x8eaafe83995c68b6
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
slliw x19, x16, 10
fnmadd.d f18, f19, f15, f19, rmm
csrrs x20, fflags, x0
fence.i
div x16, x15, x19
mulhsu x20, x17, x18
remuw x14, x15, x13
fence.i
fence.i
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x13, x13
fmaxm.s f19, f14, f16
csrrs x15, fflags, x0
li x2, 2415919067
c.sdsp x18, 16(sp)
fence.i
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 9(x9)
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x14, 1611
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
fcvt.s.wu f13, x20, rtz
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 45
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x17, x17, x17
xori x16, x18, -521
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srai x17, x18, 61
subw x20, x20, x13
fcvt.lu.d x15, f16, rmm
csrrs x15, fflags, x0
fleq.d x15, f15, f19
csrrs x17, fflags, x0
fadd.d f14, f14, f14, dyn
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
c.mv x13, x19
li x12, 2415919045
sb x13, 1(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
addi x14, x14, 1919
li x8, 2415919061
flw f17, 0(x8)
csrrs x20, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addw x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 23
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x2, 2415919069
c.ldsp x16, 16(sp)
li x11, 2415919069
c.lw x15, 8(x11)
froundnx.d f14, f15, rdn
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 6(x10)
fmax.s f18, f17, f16
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x20, x14, x16
fcvt.wu.s x15, f16, rup
csrrs x20, fflags, x0
fence.i
fadd.s f18, f17, f19, rne
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x17, -821
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 47
fcvt.lu.d x15, f17, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x16, -7
fleq.s x16, f14, f16
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x20, x19
li x17, 3
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, frm, x17
fence rw, orw
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x13, mtval, 12
feq.d x20, f20, f14
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x14
csrrs x18, fflags, x0
li x11, 2415919064
sh x15, 11(x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x15
csrrsi x20, mscratch, 16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x19, x16
li x2, 2415919036
c.swsp x18, 12(sp)
fcvt.wu.s x15, f17, rup
csrrs x19, fflags, x0
mulhsu x13, x20, x16
c.and x15, x14
csrrsi x15, dscratch1, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
subw x13, x13, x16
fmin.s f16, f18, f18
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 1108028160
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x15, dcsr, x17
mulhu x18, x16, x20
li x10, 2415919055
lwu x20, 13(x10)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 15(x8)
csrrs x19, fflags, x0
slliw x19, x17, 10
fmadd.d f14, f16, f14, f19, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f19, f16, dyn # Post data-sensitive cleanup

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