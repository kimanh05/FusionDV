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
li x13, 0xd7de73b86767b3c6
li x14, 0x754f87a99f70f4a2
li x15, 0xa28f79df6db8b654
li x16, 0x9a62088410de426d
li x17, 0x223d035aad96c33d
li x18, 0xe752e62f07f77e01
li x19, 0xa57aa2c14dcdb49e
li x20, 0x40bd2c633aae5da8
li x8, 0x6ade32733a24654b
fmv.d.x f13, x8
li x8, 0x1992e860606a8b5b
fmv.d.x f14, x8
li x8, 0x56a4218b57e048b
fmv.d.x f15, x8
li x8, 0xa4d90c3f500c9013
fmv.d.x f16, x8
li x8, 0x627f5bcefe7534d8
fmv.d.x f17, x8
li x8, 0x2b2780adaa736be
fmv.d.x f18, x8
li x8, 0x4fb6757becb5ecca
fmv.d.x f19, x8
li x8, 0xc24f5337f73aa179
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x29c3221f52a94c0
sd x10, 0(x9)
li x10, 0x39602abd3ea6e271
sd x10, 8(x9)
li x10, 0xedde969e45f47293
sd x10, 16(x9)
li x10, 0x2a0e66b0de38e078
sd x10, 24(x9)
li x10, 0xa22beafcb1e14b51
sd x10, 32(x9)
li x10, 0xf03af9d6541ad737
sd x10, 40(x9)
li x10, 0xf1244e9c4db071d3
sd x10, 48(x9)
li x10, 0xb6fc778207f81cb1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f14, f16, f13
csrrs x20, fflags, x0
fleq.d x17, f16, f17
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x18, x16, -1583
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x20, x14, 836
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f18, f19, f19
csrrs x20, fflags, x0
fmv.d.x f16, x16
csrrs x16, fflags, x0
fcvt.wu.s x19, f20, dyn
csrrs x17, fflags, x0
fli.d f15, 65536.0
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f15, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
srliw x15, x20, 23
fmaxm.s f19, f13, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 28
c.addi x13, 19
fmin.s f14, f19, f19
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x13, f17, f20
csrrs x17, fflags, x0
ori x18, x17, -1665
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x13, x16, x17
fence.i
li x13, -4013198997036727017
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x16, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 0(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919063
sw x13, 16(x11)
fleq.s x14, f13, f18
csrrs x16, fflags, x0
mulh x13, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x16, x19, x16
fcvt.s.wu f17, x13, rmm
csrrs x17, fflags, x0
fmax.d f14, f17, f17
csrrs x14, fflags, x0
fence.i
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 12(x12)
fcvt.w.s x14, f14, rmm
csrrs x19, fflags, x0
fence.i
divu x18, x19, x15
froundnx.s f15, f14, rmm
csrrs x14, fflags, x0
add x18, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f17, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x13, x14
li x9, 2415919070
flw f13, 4(x9)
csrrs x19, fflags, x0
c.mv x17, x15
fence.i
fleq.d x13, f20, f17
csrrs x20, fflags, x0
c.lui x14, 0x8
fence.i
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x14, x16
fsgnjn.s f18, f19, f16
csrrs x17, fflags, x0
srlw x15, x19, x19
fnmsub.s f13, f20, f20, f16, dyn
csrrs x15, fflags, x0
sra x18, x15, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x16, x16
fence.i
remw x15, x18, x13
csrrsi x20, mcause, 3
mulhsu x14, x13, x15
divuw x18, x16, x13
li x12, 2415919036
lbu x14, 2(x12)
li x11, 2415919053
c.ld x15, 0(x11)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmsub.d f15, f15, f13, f17, rup
csrrs x16, fflags, x0
li x10, 2415919038
c.sd x14, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slti x17, x15, -235
li x15, 7358294973107003834
csrrc x14, time, x15
li x8, 2415919032
c.sd x13, 16(x8)
fmadd.s f15, f18, f17, f20, rup
csrrs x13, fflags, x0
c.mv x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
ori x18, x15, 1567
c.add x17, x20
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x14, x13
mulw x17, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x17, x17, x16
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 12(x9)
mulw x20, x19, x19
li x20, -1 # SDModel boundary_value: integer boundary operand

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