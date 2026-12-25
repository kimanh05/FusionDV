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
li x13, 0x7437cc9319540ad1
li x14, 0xb916d06cb01d6494
li x15, 0x37ebbe2d26d5578e
li x16, 0x4b1bcf8e8de7542d
li x17, 0xfc400b3dfe348642
li x18, 0x77c5fc6d99b6d0a7
li x19, 0xd446f2d1f915d33f
li x20, 0x6c0b0424dc1be345
li x8, 0x38b9a1b9cf2a468b
fmv.d.x f13, x8
li x8, 0x4cf896bae9dc837b
fmv.d.x f14, x8
li x8, 0x632d09e30027e905
fmv.d.x f15, x8
li x8, 0x4f4152579a527dfe
fmv.d.x f16, x8
li x8, 0x313fd021b784418a
fmv.d.x f17, x8
li x8, 0xb3c650e45fafde2
fmv.d.x f18, x8
li x8, 0x5c3f866a51a1d920
fmv.d.x f19, x8
li x8, 0xb5e2d30a65b38178
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8d278605a0c7ecbb
sd x10, 0(x9)
li x10, 0xa521e775198d4d26
sd x10, 8(x9)
li x10, 0x775c5196ae3d67d5
sd x10, 16(x9)
li x10, 0xeb6a705ec4b06c64
sd x10, 24(x9)
li x10, 0x17c4e34389a9cb47
sd x10, 32(x9)
li x10, 0x87810c2dca0bfd42
sd x10, 40(x9)
li x10, 0xf0660abfe5eb5b15
sd x10, 48(x9)
li x10, 0x224313c35a111fe7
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
fmax.s f14, f16, f15
csrrs x19, fflags, x0
slt x19, x13, x17
fmin.s f20, f14, f17
csrrs x14, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 11(x8)
csrrsi x17, fflags, 31
fcvt.wu.d x14, f18, rmm
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x14, x16, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x16
mulw x19, x19, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x15, x16, 7
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
li x19, -4353740953017780331
csrrw x15, mtval, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x20, 23
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x14, fflags, x0
remuw x19, x20, x19
fmaxm.s f15, f15, f13
csrrs x20, fflags, x0
fcvt.lu.d x19, f19, dyn
csrrs x20, fflags, x0
fmaxm.d f18, f16, f20
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x16, fflags, x0
mulhsu x17, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f17, f20, f20
csrrs x16, fflags, x0
rem x18, x20, x15
fsgnj.s f18, f14, f17
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x19
fence.i
c.andi x13, 4
fsgnjn.d f17, f13, f17
csrrs x17, fflags, x0
c.and x14, x14
csrrsi x16, dcsr, 21
fence.i
ori x15, x16, 929
fmaxm.d f13, f14, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f16, x14
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x20, 29
feq.s x14, f17, f16
csrrs x20, fflags, x0
li x12, 2415919046
lbu x20, 2(x12)
fadd.d f15, f17, f16, rup
csrrs x19, fflags, x0
fsgnj.d f15, f13, f13
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f15, 0.75
csrrs x13, fflags, x0
li x11, 2415919047
fsw f18, 15(x11)
csrrs x14, fflags, x0
fence.i
fence.i
mulhsu x15, x14, x17
fminm.d f18, f13, f15
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x15, rne
csrrs x16, fflags, x0
addi x17, x15, 1662
csrrsi x16, mtval2, 11
slli x14, x18, 34
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f15, f17, f17, f17, dyn
csrrs x18, fflags, x0
divu x14, x14, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sll x17, x18, x14
remuw x13, x15, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x15, 1256
c.slli x17, 5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
rem x15, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x15, x19, -1756
c.nop
c.subw x13, x14
fence.i
fence.i
mulw x13, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
flt.s x17, f13, f19
csrrs x19, fflags, x0
c.addi x15, 26
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x18
c.ebreak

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