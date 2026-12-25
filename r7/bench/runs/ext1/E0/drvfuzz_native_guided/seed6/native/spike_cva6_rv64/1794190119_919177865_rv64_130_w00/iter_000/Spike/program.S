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
li x13, 0x93d2c2c8ec2086ec
li x14, 0x5e44b79739044c5c
li x15, 0x9699fe2950f8ee42
li x16, 0x620d14c12600ac5b
li x17, 0x1f0de28ca10c155
li x18, 0x84e20d82afa9fe9e
li x19, 0x16668b3d4b485228
li x20, 0x6db8768d4c7cfb2d
li x8, 0xccf92680068a618
fmv.d.x f13, x8
li x8, 0x66f43e31bf79d3f
fmv.d.x f14, x8
li x8, 0xca079fb3aa25f07
fmv.d.x f15, x8
li x8, 0xc9a10320e87ddf69
fmv.d.x f16, x8
li x8, 0xd9bfbd6cc584a4b2
fmv.d.x f17, x8
li x8, 0xcb5aaefac6fb1eb5
fmv.d.x f18, x8
li x8, 0x5a010e62a8982815
fmv.d.x f19, x8
li x8, 0x5a12d9ed0753500c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3bd9e0cf4dae4293
sd x10, 0(x9)
li x10, 0x325082a176313d0e
sd x10, 8(x9)
li x10, 0x293438c4aa373320
sd x10, 16(x9)
li x10, 0xda527f3d674c747e
sd x10, 24(x9)
li x10, 0xdcd4fd187d15bd01
sd x10, 32(x9)
li x10, 0x8fd764b2982d490c
sd x10, 40(x9)
li x10, 0x63eb217792b56c2f
sd x10, 48(x9)
li x10, 0x6dcf9f7a2d596c46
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
fence.i
divw x16, x17, x14
fmv.w.x f17, x19
csrrs x13, fflags, x0
sra x17, x16, x15
csrrwi x16, fflags, 12
divw x20, x18, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
li x18, -731418649018648742
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval2, x18
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 7(x10)
fence.i
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x20, x14
div x20, x17, x18
fnmsub.d f13, f20, f19, f19, rne
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x20, x13, 26
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x15, x17, 1035
lui x17, 700416
fleq.s x20, f19, f20
csrrs x20, fflags, x0
fround.s f15, f18, dyn
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add x19, x15, x20
c.srli x15, 29
fsgnjx.s f15, f14, f18
csrrs x17, fflags, x0
addw x18, x16, x19
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x13, 703
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 1(x12)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
slliw x17, x16, 8
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7767731184133464398 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -5367516809323973691 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f20, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x18, fflags, x0
fltq.s x14, f16, f13
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x18, fflags, x0
remuw x16, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4004585856 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3687236584 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x18, f18, f17
csrrs x13, fflags, x0
csrrci x17, mcause, 3
csrrsi x15, fcsr, 7
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 11(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -17
rem x19, x20, x19
li x9, 2415919056
lbu x16, 0(x9)
fence.i
fmadd.d f15, f15, f16, f16, rup
csrrs x14, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f17, f15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x14
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x16, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f14, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.s f20, f16, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x18
fcvt.s.l f16, x18, rne
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x19, x20
li x12, 2415919032
c.sw x15, 8(x12)
fmadd.s f13, f19, f16, f16, rup
csrrs x18, fflags, x0
fsqrt.d f20, f18, rtz
csrrs x19, fflags, x0
fcvt.w.s x20, f14, rmm
csrrs x17, fflags, x0
slt x20, x17, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x20, rtz
csrrs x15, fflags, x0
c.nop
mulhsu x17, x19, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x20, fflags, x0
c.mv x13, x14
remuw x14, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x13, x14
fltq.s x13, f15, f13
csrrs x19, fflags, x0
fence.i
sltu x13, x20, x14
c.lui x15, 0xfffe6
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x8)
fcvt.d.lu f14, x13, rne
csrrs x15, fflags, x0
c.addw x15, x13
li x2, 2415919035
c.lwsp x19, 12(sp)
fsub.s f15, f16, f16, rup
csrrs x19, fflags, x0
fminm.s f20, f16, f18
csrrs x17, fflags, x0
li x9, 2415919067
fsd f15, 9(x9)
csrrs x17, fflags, x0
c.andi x14, 30
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access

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