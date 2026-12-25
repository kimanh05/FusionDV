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
li x13, 0xe37224c0b8e8efe
li x14, 0x7e319d855488d1e7
li x15, 0x9c4eee72b0b3533b
li x16, 0xaea2fb48013db292
li x17, 0x55fe2fc790fe436
li x18, 0x4ff87a189a4269dd
li x19, 0xc831f3cd3e6e7fbd
li x20, 0xf5df1e6184dc22eb
li x8, 0xfe4767e384fb1579
fmv.d.x f13, x8
li x8, 0xb70209810a5a1eb8
fmv.d.x f14, x8
li x8, 0x8df25bd2ad91b6a3
fmv.d.x f15, x8
li x8, 0x4130bf999fe79fe4
fmv.d.x f16, x8
li x8, 0xdf98c3ce2992c614
fmv.d.x f17, x8
li x8, 0x55c0f2ab668c6854
fmv.d.x f18, x8
li x8, 0xee2908f12236322d
fmv.d.x f19, x8
li x8, 0x7ff08f33d07f0fee
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8a45e8bad3d79f07
sd x10, 0(x9)
li x10, 0x92af7d6f3f1f92dc
sd x10, 8(x9)
li x10, 0xb0a37e5c46e25d47
sd x10, 16(x9)
li x10, 0xc12d1652361ddb5d
sd x10, 24(x9)
li x10, 0xa7924682b6d13725
sd x10, 32(x9)
li x10, 0x360b52255e445d70
sd x10, 40(x9)
li x10, 0xc874e317148b08fd
sd x10, 48(x9)
li x10, 0x4a6cf02ac6472d23
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 41
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x18, f17, f18
csrrs x18, fflags, x0
fsub.s f16, f20, f13, rne
csrrs x18, fflags, x0
c.slli x18, 54
c.ebreak
li x2, 2415919035
c.ldsp x20, 16(sp)
csrrsi x13, dscratch1, 17
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 19
mulw x13, x18, x18
fence.i
c.lui x15, 0x13
fcvt.w.s x16, f16, dyn
csrrs x18, fflags, x0
fcvt.s.wu f19, x20, rtz
csrrs x20, fflags, x0
divw x17, x20, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, dyn
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
fsgnjn.s f17, f18, f14
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x15, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x14, 57
fence.i
fli.d f20, 4.0
csrrs x16, fflags, x0
fence.i
c.lui x17, 0x18
fmin.s f18, f18, f14
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x18, x18
li x12, 2415919054
lwu x15, 11(x12)
divw x16, x16, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x18, x19, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 52
divuw x19, x20, x13
addw x17, x15, x13
feq.s x13, f15, f17
csrrs x16, fflags, x0
fsqrt.d f18, f19, dyn
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 9(x8)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x13, 0xffff9
divu x20, x18, x17
remw x19, x13, x19
li x16, 10
csrrw x14, fflags, x16
fleq.d x16, f17, f13
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
fsqrt.d f14, f17, rdn
csrrs x13, fflags, x0
c.subw x13, x14
fsgnjx.d f17, f20, f15
csrrs x14, fflags, x0
fleq.s x17, f17, f19
csrrs x13, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 1(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fnmsub.s f18, f17, f13, f13, rtz
csrrs x15, fflags, x0
fsub.s f13, f15, f15, dyn
csrrs x13, fflags, x0
fence.i
flt.s x17, f13, f18
csrrs x19, fflags, x0
li x8, 2415919041
c.sd x14, 0(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x13
fltq.d x14, f17, f18
csrrs x13, fflags, x0
fli.d f17, 65536.0
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x13
li x2, 2415919045
c.ldsp x13, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 20
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 15(x8)
c.addi x16, -17
fcvt.s.wu f16, x19, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032
lhu x17, 11(x8)
c.or x15, x15
mulh x18, x13, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f18, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f18, f15, f18, f13, rtz
csrrs x20, fflags, x0
fcvt.d.s f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x16
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4772321701068093202 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 6128184677412620486 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f16, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.s f16, f14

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