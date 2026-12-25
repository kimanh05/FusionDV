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
li x13, 0x9735dc026ca48050
li x14, 0xe3e3c78da05e1c55
li x15, 0x8145397aac93332a
li x16, 0x820f19cb4c0ff821
li x17, 0xf61c78a69fa91281
li x18, 0xd33e8923369c33f5
li x19, 0x55c2c6db8adc0dd0
li x20, 0x3222a646a8f3a547
li x8, 0x5a1108e6fa42d940
fmv.d.x f13, x8
li x8, 0xceac84dae761dc89
fmv.d.x f14, x8
li x8, 0x11bcb45b12cd99bf
fmv.d.x f15, x8
li x8, 0xb470f471854e02f1
fmv.d.x f16, x8
li x8, 0x6ef862f8f80a997c
fmv.d.x f17, x8
li x8, 0x4df9537af7485d9d
fmv.d.x f18, x8
li x8, 0x5c94900d1ca6a0c1
fmv.d.x f19, x8
li x8, 0x2ff8d91ecdd9a4a8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7968a774754b7d61
sd x10, 0(x9)
li x10, 0xc40594972bee175b
sd x10, 8(x9)
li x10, 0xddebe1ee95f955cb
sd x10, 16(x9)
li x10, 0xf774ba15a76e19db
sd x10, 24(x9)
li x10, 0x6cb2b3e2c2a2e5e3
sd x10, 32(x9)
li x10, 0x6100edc2ea9bc47e
sd x10, 40(x9)
li x10, 0x3fdf638c76848bc6
sd x10, 48(x9)
li x10, 0x282a6cf17f9cbc75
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
fence.i
andi x14, x15, 1279
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x11)
froundnx.d f13, f14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x14, f16, f16
csrrs x19, fflags, x0
fltq.s x20, f15, f15
csrrs x14, fflags, x0
fmsub.d f18, f14, f17, f18, rtz
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rup
csrrs x17, fflags, x0
fence.i
fnmsub.s f19, f13, f19, f19, rup
csrrs x19, fflags, x0
fleq.s x17, f15, f20
csrrs x19, fflags, x0
fence.i
csrrwi x13, dscratch1, 30
lui x16, 561152
fsgnjn.d f13, f17, f15
csrrs x18, fflags, x0
fsqrt.s f15, f16, rmm
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x11, 2415919033
lb x14, 16(x11)
mulh x19, x20, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, rup
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x19, 5
fmadd.d f20, f20, f17, f17, dyn
csrrs x20, fflags, x0
fcvtmod.w.d x15, f14, rtz
csrrs x20, fflags, x0
li x8, 2415919033
lbu x17, 2(x8)
li x9, 2415919032
lwu x17, 15(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x15
fsub.d f17, f15, f19, rup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
fence.i
fsub.s f17, f15, f15, rup
csrrs x16, fflags, x0
fence.i
mulw x17, x16, x15
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slti x19, x17, -466
c.ebreak
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rdn
csrrs x14, fflags, x0
fmaxm.d f20, f17, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 3(x11)
fli.d f16, 0x1.0p-3
csrrs x18, fflags, x0
fcvt.s.w f20, x14, rmm
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.lu f19, x14, rne
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -969
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x16, x19
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919033
lw x16, 16(x12)
fence.i
fmax.s f20, f16, f16
csrrs x19, fflags, x0
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x13, 0xfffe3
divw x18, x18, x14
li x8, 2415919068
lh x15, 5(x8)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x11)
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x20, 25
divw x14, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x17, x14, x14
fcvtmod.w.d x16, f13, rtz
csrrs x18, fflags, x0
fminm.d f16, f13, f20
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x8)
mul x19, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x14, dyn
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x9)
mul x15, x16, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, dyn
csrrs x15, fflags, x0
li x2, 2415919060
c.swsp x13, 16(sp)
fsgnjn.s f17, f19, f13
csrrs x18, fflags, x0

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