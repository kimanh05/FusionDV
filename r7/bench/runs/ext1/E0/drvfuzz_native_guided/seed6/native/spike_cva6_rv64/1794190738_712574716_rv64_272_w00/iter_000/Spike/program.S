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
li x13, 0x67cca981c7ad971d
li x14, 0xfb5df5f5ca074641
li x15, 0x4b9ae3bf79b6af08
li x16, 0xf0de6791e4c20a44
li x17, 0xa12916bf6c2d65a5
li x18, 0xa464b3c3079a33b7
li x19, 0x2cb0bc8f843f6251
li x20, 0x14fbf7aa8d8b2f8e
li x8, 0x71b539ea5f5a2b96
fmv.d.x f13, x8
li x8, 0xa39ec1b442377c5d
fmv.d.x f14, x8
li x8, 0x92ff03e2f6806be1
fmv.d.x f15, x8
li x8, 0xfe2418bdc68f3d67
fmv.d.x f16, x8
li x8, 0x9e028fec1129ee16
fmv.d.x f17, x8
li x8, 0xea59d6034aa35ee4
fmv.d.x f18, x8
li x8, 0xa9105978678bb8a2
fmv.d.x f19, x8
li x8, 0xb6a896c336785dae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95b774e27da4833d
sd x10, 0(x9)
li x10, 0xc18e936145bb5cf7
sd x10, 8(x9)
li x10, 0x38d7023426d9679c
sd x10, 16(x9)
li x10, 0xddfd993e300667fb
sd x10, 24(x9)
li x10, 0xb12960c01b2cd93c
sd x10, 32(x9)
li x10, 0xd2d2d0b1df79fed1
sd x10, 40(x9)
li x10, 0xacb30a68b1963677
sd x10, 48(x9)
li x10, 0x3d5146a2200c05ff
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
fmv.x.w x19, f16
csrrs x16, fflags, x0
fence.i
li x10, 2415919063
lb x14, 7(x10)
fmv.x.d x14, f14
csrrs x17, fflags, x0
fmaxm.d f15, f13, f15
csrrs x15, fflags, x0
fli.s f13, 0.4375
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x17, 24
csrrw x13, fflags, x17
li x2, 2415919033
c.ldsp x16, 8(sp)
fleq.d x15, f17, f18
csrrs x13, fflags, x0
fcvt.wu.d x15, f20, rdn
csrrs x19, fflags, x0
fcvt.d.lu f15, x15, rmm
csrrs x19, fflags, x0
slt x20, x15, x19
mul x15, x18, x20
csrrwi x18, frm, 27
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x13
remu x20, x18, x19
fsub.s f20, f19, f13, dyn
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x17, -1974
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x17, x18
fmv.x.d x17, f18
csrrs x15, fflags, x0
remw x19, x20, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x20, x15, 110
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x20, f20, f18
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fle.s x20, f15, f15
csrrs x14, fflags, x0
fcvtmod.w.d x19, f20, rtz
csrrs x15, fflags, x0
xori x19, x13, 1697
fence.i
li x8, 2415919062
fsw f15, 0(x8)
csrrs x13, fflags, x0
fleq.s x16, f13, f20
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x10, 2415919034
sw x13, 7(x10)
fcvt.wu.s x20, f17, rdn
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x13, x13
c.nop
fclass.s x17, f17
csrrs x20, fflags, x0
fcvt.w.s x20, f13, rdn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fcvt.d.w f19, x14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, 23
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x15, x17, -1106
li x9, 2415919060
fsw f19, 8(x9)
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x19
csrrs x18, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x14, 1 # SDModel boundary_value: integer boundary operand
add x15, x14, x16
c.lui x20, 0xffff4
fence.i
li x11, 2415919034
sd x17, 16(x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x16, x13
fcvt.s.d f15, f18, rdn
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, -22
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x13
div x14, x14, x20
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 13(x11)
csrrs x14, fflags, x0
fmaxm.d f18, f17, f18
csrrs x14, fflags, x0
fence.i
c.or x14, x15
c.addi16sp sp, 16
csrrci x17, frm, 22
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 7(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 17
csrrs x16, fflags, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x13
mulhsu x17, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
divu x13, x16, x17
fsgnj.s f18, f15, f15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1074343572
li x18, 2147483647 # SDModel boundary_value: integer boundary operand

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