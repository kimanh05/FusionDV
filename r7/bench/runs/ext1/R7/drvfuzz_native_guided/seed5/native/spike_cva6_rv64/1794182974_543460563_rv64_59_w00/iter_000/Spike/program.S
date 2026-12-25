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
li x13, 0x7d438cd8135c2146
li x14, 0xca0428e3b315f057
li x15, 0x78a509d8ac98a579
li x16, 0x8f5625dffff07e8c
li x17, 0xef7df0384309471
li x18, 0x8d549b243ba62ec5
li x19, 0x7d2ff9fdb861571
li x20, 0xda5e7426074e5535
li x8, 0x121ca5ea38372e96
fmv.d.x f13, x8
li x8, 0x3f7bcda4fa730a00
fmv.d.x f14, x8
li x8, 0x7a98226f7fa73f9c
fmv.d.x f15, x8
li x8, 0x6af48b3831972c95
fmv.d.x f16, x8
li x8, 0xca523fd229f3526a
fmv.d.x f17, x8
li x8, 0x2f324bed88ed196f
fmv.d.x f18, x8
li x8, 0x47511c1ed3c12b9b
fmv.d.x f19, x8
li x8, 0xb0a1ecf87490bc35
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1265549bd96ac37
sd x10, 0(x9)
li x10, 0x18d8ad9d595a3a41
sd x10, 8(x9)
li x10, 0x9e30466bc91e3e8
sd x10, 16(x9)
li x10, 0x6022be6738a78c19
sd x10, 24(x9)
li x10, 0xab9da5d9e7ba221e
sd x10, 32(x9)
li x10, 0x4739c9625c58a31c
sd x10, 40(x9)
li x10, 0xd3881bfa3ef7fcbc
sd x10, 48(x9)
li x10, 0xa9c23bb81fd66e09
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
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.subw x15, x13
fmax.d f19, f15, f16
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, dyn
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
slti x20, x15, 1634
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 12(sp)
fmin.d f17, f18, f17
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x20, x14, 133
fence.i
fcvt.d.w f16, x16
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rmm
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x19
c.sub x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x19, x14, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 16(x10)
csrrs x13, fflags, x0
fmv.x.w x17, f19
csrrs x20, fflags, x0
flt.d x15, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f20, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x17, x13
fence.i
fnmsub.d f17, f19, f15, f18, dyn
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x20
fsqrt.s f13, f16, rne
csrrs x16, fflags, x0
li x9, 2415919060
sd x15, 11(x9)
froundnx.s f19, f20, dyn
csrrs x17, fflags, x0
fcvt.d.w f20, x13
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fence.i
or x14, x13, x18
divu x14, x17, x14
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x15, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x17
fmadd.s f15, f19, f16, f20, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x19, f20, f20
csrrs x15, fflags, x0
fminm.s f13, f14, f13
csrrs x14, fflags, x0
fleq.s x18, f18, f15
csrrs x20, fflags, x0
fltq.s x17, f16, f17
csrrs x19, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x18
mulhsu x15, x14, x20
c.addiw x18, -20
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
fminm.s f13, f19, f14
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x16, x13, 1566
fence.tso
li x11, 2415919061
sd x15, 5(x11)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 0(sp)
fence.i
c.nop
li x10, 2415919062
c.lw x14, 0(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 43
fmv.d.x f18, x17
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, rdn
csrrs x20, fflags, x0
fsgnjn.d f14, f17, f19
csrrs x19, fflags, x0
csrrci x18, dcsr, 0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x18, x19, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
lui x17, 671744
fcvt.s.d f13, f18, dyn
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, rup
csrrs x13, fflags, x0
srliw x16, x19, 16
fsgnj.d f15, f13, f13
csrrs x16, fflags, x0
rem x20, x16, x18
fence.tso
fsqrt.d f16, f20, dyn
csrrs x14, fflags, x0
fmul.s f18, f16, f13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f16, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.d x18, f13
csrrs x14, fflags, x0
fli.s f16, -1.0
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x19, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -5274802543855658123
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, cycle, x17
li x11, 2415919036
lbu x16, 7(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919040
c.sd x13, 8(x11)
fnmsub.s f19, f14, f14, f18, dyn
csrrs x14, fflags, x0
fence.i
li x19, -8356327051382123770
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x18, mscratch, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
ori x14, x19, 587
li x10, 2415919047
c.sd x15, 8(x10)
divuw x16, x13, x13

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