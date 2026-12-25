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
li x13, 0x35811d723f4af801
li x14, 0x3ad876007dedf15f
li x15, 0x93718013d2cf632f
li x16, 0x4e6dce7dc24f225f
li x17, 0x52b2a03190fbd559
li x18, 0x401d3a91dae465e5
li x19, 0xae959299bfaeded4
li x20, 0x5c18884976e49987
li x8, 0x10f49a2104ec8890
fmv.d.x f13, x8
li x8, 0xebaefcee4eaebdca
fmv.d.x f14, x8
li x8, 0xbefd530451aedcd3
fmv.d.x f15, x8
li x8, 0x9f0a2496cae727cd
fmv.d.x f16, x8
li x8, 0xdd9f7f410726cf18
fmv.d.x f17, x8
li x8, 0xaf2d0aa93c4389c0
fmv.d.x f18, x8
li x8, 0x73318711dddc4869
fmv.d.x f19, x8
li x8, 0x7a9bbee383dd6e38
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2810f57c743d8719
sd x10, 0(x9)
li x10, 0x3e96e93b10aa3382
sd x10, 8(x9)
li x10, 0x55d91d6c78b7e14
sd x10, 16(x9)
li x10, 0x1eefb9f2e0919d5b
sd x10, 24(x9)
li x10, 0x4074cd879bba42b3
sd x10, 32(x9)
li x10, 0xb260c3432b31f7cf
sd x10, 40(x9)
li x10, 0x1ab333f9ca19c628
sd x10, 48(x9)
li x10, 0x12e599995cb74336
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fcvt.d.s f20, f14
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 18
li x10, 2415919042
sh x15, 1(x10)
c.andi x14, 5
fence.i
li x10, 2415919068
sh x16, 7(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x17, f19, rmm
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.x.d x13, f19
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, -3
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x14, fflags, x0
mulhu x16, x13, x17
fence.i
li x10, 2415919049
c.lw x15, 0(x10)
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, dyn
csrrs x20, fflags, x0
fcvt.s.w f17, x18, rne
csrrs x20, fflags, x0
fleq.s x19, f13, f20
csrrs x15, fflags, x0
fround.s f18, f19, rne
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
fcvt.d.l f19, x13, rtz
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f16, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x13, dcsr, 20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
li x2, 2415919054
c.lwsp x13, 16(sp)
fsqrt.d f19, f16, rne
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.d f13, f20, f17, dyn
csrrs x18, fflags, x0
c.addi x14, 13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x18
fence.i
divuw x17, x17, x17
fence.i
c.nop
mulhsu x13, x18, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x8)
fli.s f13, 32768.0
csrrs x20, fflags, x0
ori x13, x16, 1573
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f19, x20
csrrs x14, fflags, x0
fnmsub.s f16, f14, f14, f14, rdn
csrrs x18, fflags, x0
rem x18, x16, x20
mulhu x19, x18, x18
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 10(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x19, x18
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x18, x17
sllw x15, x17, x17
li x15, 4963193334449788300
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x13, dpc, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, dyn
csrrs x13, fflags, x0
fnmsub.s f13, f13, f13, f16, dyn
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x20
mulhsu x20, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f18, f15, f14
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -3
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, dyn
csrrs x14, fflags, x0
fcvt.s.wu f20, x16, dyn
csrrs x17, fflags, x0
feq.d x16, f13, f17
csrrs x15, fflags, x0
fli.s f19, 0.25
csrrs x15, fflags, x0
fclass.s x16, f20
csrrs x19, fflags, x0
slliw x13, x15, 5
slti x15, x18, -664
csrrsi x15, mtval, 27
fmul.s f20, f17, f17, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x15
and x13, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f13, f15, f17
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x19, x16
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 11(x9)
csrrs x13, fflags, x0
li x2, 2415919041
c.sdsp x19, 0(sp)
c.lui x13, 0xffff1
fsub.s f19, f19, f20, dyn
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
fence.i
fence.i
fence.tso
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x16, x18, x15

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