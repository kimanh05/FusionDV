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
li x13, 0x84796d772967bf2
li x14, 0xd6286d1003143b1
li x15, 0xc2d1acb9e301e486
li x16, 0x6c22f0fd6ae74ef5
li x17, 0xaccfa4f28eb57e85
li x18, 0x666fd6d7830a1d2f
li x19, 0x4b91100eb8fa68d4
li x20, 0x4c0fb5fcb532ccff
li x8, 0xe0b1a4b915cc9e18
fmv.d.x f13, x8
li x8, 0x5de3f1faf215f306
fmv.d.x f14, x8
li x8, 0xd14e98b38f5e48bf
fmv.d.x f15, x8
li x8, 0xd9d074666cdf8b34
fmv.d.x f16, x8
li x8, 0x20df722d8d4b97fa
fmv.d.x f17, x8
li x8, 0xa1bc5f04dffb9bee
fmv.d.x f18, x8
li x8, 0xe6b1ea86a63bf0eb
fmv.d.x f19, x8
li x8, 0x13e4a7888542e00f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x82c218058435bbb0
sd x10, 0(x9)
li x10, 0x522da84411cb76da
sd x10, 8(x9)
li x10, 0xb9d00cabaa50978b
sd x10, 16(x9)
li x10, 0xd5fed0356a803f22
sd x10, 24(x9)
li x10, 0x5bd2e247341288bb
sd x10, 32(x9)
li x10, 0x5cf969201cc554a0
sd x10, 40(x9)
li x10, 0x4e53ed485f2de794
sd x10, 48(x9)
li x10, 0xd8bd3e1fdbb2464e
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
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f18, f16, f18
csrrs x20, fflags, x0
fleq.s x16, f17, f13
csrrs x16, fflags, x0
fence.i
fmin.d f16, f18, f16
csrrs x18, fflags, x0
fmadd.d f17, f14, f20, f16, rne
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
c.xor x15, x15
fsub.s f16, f19, f14, dyn
csrrs x13, fflags, x0
li x2, 2415919060
c.swsp x15, 4(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
c.nop
mulhu x16, x18, x17
fadd.d f13, f14, f14, rdn
csrrs x15, fflags, x0
fence.i
fltq.s x15, f14, f16
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x16
fence.i
remuw x16, x15, x16
fence.i
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rtz
csrrs x18, fflags, x0
fence.i
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x15
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 2(x11)
mul x18, x14, x18
mulhu x18, x14, x14
fence.i
fence.i
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 9(x10)
c.srai x13, 25
div x20, x17, x14
li x2, 2415919048
c.swsp x13, 4(sp)
fcvt.s.w f13, x18, rne
csrrs x16, fflags, x0
c.addi x17, 11
addiw x20, x16, 2033
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
fli.s f18, 3.0
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 13(x9)
mulhu x18, x19, x15
c.addw x14, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rdn
csrrs x19, fflags, x0
remu x17, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f17, f14, f20
csrrs x17, fflags, x0
fleq.s x15, f13, f13
csrrs x14, fflags, x0
fmadd.s f13, f20, f14, f18, dyn
csrrs x19, fflags, x0
or x17, x15, x14
slti x20, x19, 76
divw x19, x16, x14
csrrsi x15, dpc, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
fltq.d x20, f16, f14
csrrs x19, fflags, x0
fmaxm.d f15, f19, f14
csrrs x20, fflags, x0
fmsub.s f17, f17, f17, f17, rmm
csrrs x16, fflags, x0
li x8, 2415919052
sw x18, 0(x8)
fcvt.d.w f20, x17
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x14, 1290
sra x18, x20, x20
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 11(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x18, x20
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 16(x11)
c.slli x15, 55
li x12, 2415919067
flw f13, 8(x12)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f18, 0x1.0p-15
csrrs x13, fflags, x0
fnmsub.s f19, f15, f14, f20, dyn
csrrs x19, fflags, x0
fmaxm.d f19, f16, f16
csrrs x18, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
srlw x15, x19, x14
fcvt.d.l f17, x19, dyn
csrrs x17, fflags, x0
fsqrt.d f13, f16, rdn
csrrs x19, fflags, x0
fdiv.s f17, f17, f15, rdn
csrrs x19, fflags, x0
fcvt.s.wu f20, x14, dyn
csrrs x17, fflags, x0
c.nop
fcvt.lu.d x18, f16, dyn
csrrs x17, fflags, x0
fcvt.l.s x19, f19, dyn
csrrs x20, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fsgnj.d f13, f18, f20
csrrs x20, fflags, x0
sll x18, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
and x20, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x13, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner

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