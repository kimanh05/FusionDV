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
li x13, 0xa5d573ffec730614
li x14, 0x7fcdf769aa88b71d
li x15, 0x2972b2921a5bcd6f
li x16, 0xe271c4ed46c4d8c1
li x17, 0xbb983a5ca13071af
li x18, 0xa70919c02b363dfd
li x19, 0x1d087b25be8f747c
li x20, 0xb5e9505c8b077420
li x8, 0x5781857c5e5fff86
fmv.d.x f13, x8
li x8, 0xff0ac438e37932c4
fmv.d.x f14, x8
li x8, 0xd13f9d2858c84bab
fmv.d.x f15, x8
li x8, 0x9c95c162d449e83f
fmv.d.x f16, x8
li x8, 0xa0ab7ff984097775
fmv.d.x f17, x8
li x8, 0x9dc757dfb98605db
fmv.d.x f18, x8
li x8, 0x96be97233afa04a7
fmv.d.x f19, x8
li x8, 0xa67a38b12f5893ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf06b821a318d9e35
sd x10, 0(x9)
li x10, 0xf1536f432bb39a3c
sd x10, 8(x9)
li x10, 0x616123038dd972ae
sd x10, 16(x9)
li x10, 0xdc670b1d5250bf76
sd x10, 24(x9)
li x10, 0xb0571ef4ecb04c94
sd x10, 32(x9)
li x10, 0x1816c0bbbfabfce7
sd x10, 40(x9)
li x10, 0x8a310eca34cd8af2
sd x10, 48(x9)
li x10, 0xafedf6b89b3a8652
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
fcvt.d.wu f15, x17
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, dyn
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x15, x18, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x16
fsgnjx.d f17, f13, f14
csrrs x18, fflags, x0
mulhsu x17, x19, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x13, x18
fclass.s x17, f18
csrrs x20, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x16
fltq.d x18, f20, f15
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x16, 0xffffb
c.addw x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x19, fflags, x0
fdiv.d f18, f13, f13, dyn
csrrs x19, fflags, x0
c.or x14, x14
fcvt.d.wu f16, x18
csrrs x19, fflags, x0
fadd.d f13, f15, f19, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x15, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x13, x17, -1411
fmsub.s f13, f19, f18, f19, dyn
csrrs x16, fflags, x0
fcvt.lu.d x18, f15, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rne
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 40
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 9(x11)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 8(x9)
fence.i
slliw x16, x18, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.andi x15, 12
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x10, 2415919054
lhu x19, 13(x10)
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 3(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x11)
divuw x15, x15, x20
fcvt.w.d x20, f17, rtz
csrrs x16, fflags, x0
fmaxm.d f17, f20, f14
csrrs x17, fflags, x0
c.mv x16, x19
fsgnjn.d f16, f19, f17
csrrs x20, fflags, x0
fence.i
fleq.s x16, f15, f15
csrrs x18, fflags, x0
sll x15, x17, x17
sub x13, x20, x20
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fltq.s x17, f14, f17
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x15
fence.i
fcvt.w.d x18, f19, rdn
csrrs x19, fflags, x0
li x12, 2415919050
c.ld x15, 8(x12)
li x8, 2415919040
c.sd x13, 0(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x19
c.andi x13, -19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhu x17, x18, x18
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 2(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x19, x19, 1980
c.nop
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sll x19, x20, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rne
csrrs x14, fflags, x0
fence.i
fle.s x20, f15, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x16, x13, 1058
fence.i
li x19, 1141544088
csrrs x18, dcsr, x19
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x19
fcvt.s.d f13, f13, rdn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
remuw x16, x15, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fclass.s x17, f14
csrrs x15, fflags, x0
fli.s f17, inf
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -5879713753502385754
csrrc x15, cycle, x14
li x16, -9223372036854775784
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x14, mcause, x16
fle.s x19, f20, f15
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup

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