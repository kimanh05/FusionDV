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
li x13, 0xba286fa8426b9b1b
li x14, 0x3f95f09c2f09682e
li x15, 0xd8474bc5751cf89d
li x16, 0xf5bd295a29819067
li x17, 0x44132e1b6a99697f
li x18, 0xf0cdd2d303756378
li x19, 0x3d441c71bfc43af1
li x20, 0x68d8c18529858a94
li x8, 0x5b61e0a4d57a246f
fmv.d.x f13, x8
li x8, 0xbd2431a8a627301e
fmv.d.x f14, x8
li x8, 0xf80519e07ecbb744
fmv.d.x f15, x8
li x8, 0x4b7bce95ddde270
fmv.d.x f16, x8
li x8, 0x66f6d4685c3f3564
fmv.d.x f17, x8
li x8, 0x3c7dd0c5d0bd04c2
fmv.d.x f18, x8
li x8, 0x8a3c18e88e04c570
fmv.d.x f19, x8
li x8, 0xd47a498bcfba0229
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x49dec28e71c5c523
sd x10, 0(x9)
li x10, 0xd5011da7eef0a8aa
sd x10, 8(x9)
li x10, 0x87018e329f9e4988
sd x10, 16(x9)
li x10, 0xab52e95c7f92be1d
sd x10, 24(x9)
li x10, 0x4002b2c6319e8e37
sd x10, 32(x9)
li x10, 0xccce3fd79fe1850
sd x10, 40(x9)
li x10, 0x709a300449b97be8
sd x10, 48(x9)
li x10, 0x6aa9f31d8ee223b2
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
li x12, 2415919036
c.sd x14, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x16, x17, 43
sub x13, x14, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x18, x18, x14
csrrwi x18, frm, 14
fnmsub.s f18, f17, f13, f14, rmm
csrrs x18, fflags, x0
fmaxm.s f13, f18, f19
csrrs x14, fflags, x0
fsqrt.s f18, f15, rtz
csrrs x17, fflags, x0
div x14, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x17, f17, f14
csrrs x13, fflags, x0
fnmadd.s f13, f15, f18, f20, rne
csrrs x17, fflags, x0
li x20, -3830982414896780874
csrrc x20, mtval, x20
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x11)
csrrs x20, fflags, x0
remu x16, x13, x19
c.li x16, -27
fmadd.d f17, f19, f15, f14, dyn
csrrs x13, fflags, x0
fence.i
srli x18, x15, 60
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, dyn
csrrs x16, fflags, x0
mulw x16, x16, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 62
sraiw x16, x19, 2
fence.i
c.ebreak
fnmadd.s f16, f19, f15, f19, dyn
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x14
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x14, x19, 33
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 2(x10)
csrrs x19, fflags, x0
fminm.d f19, f14, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x18, fflags, x0
fsgnjn.s f19, f17, f18
csrrs x14, fflags, x0
fli.d f16, 128.0
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rmm
csrrs x14, fflags, x0
ori x18, x17, 1992
xori x18, x19, 1626
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
fminm.s f14, f16, f16
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x14, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f16, 1.5
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x14, x19
fcvtmod.w.d x16, f20, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x16, x17
fli.s f14, 32768.0
csrrs x16, fflags, x0
li x17, 4716286374582664237
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x16, time, x17
fli.s f14, 16.0
csrrs x16, fflags, x0
fence.i
sllw x17, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x17, x16, x20
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
fround.d f15, f18, rtz
csrrs x19, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 4(x10)
c.nop
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
addw x20, x16, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.d f15, f17, f15, f15, dyn
csrrs x14, fflags, x0
mulhsu x14, x19, x13
fmv.x.w x18, f17
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
li x12, 2415919043
sh x14, 16(x12)
fminm.s f18, f18, f15
csrrs x14, fflags, x0
c.sub x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x14, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
srli x18, x20, 35
mulhsu x14, x19, x20
fle.d x18, f15, f19
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4307925090479380614 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1879097787354190558 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x15, -2
fence.i
divuw x13, x14, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x14, x20
fltq.d x13, f16, f16
csrrs x20, fflags, x0
lui x18, 184320
fence.i
fence.i
feq.s x17, f16, f13
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x10)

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