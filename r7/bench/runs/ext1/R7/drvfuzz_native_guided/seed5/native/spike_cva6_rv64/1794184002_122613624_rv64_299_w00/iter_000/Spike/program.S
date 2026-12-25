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
li x13, 0xccd1da6c6c8a7bf1
li x14, 0x25b8bfef89ee255c
li x15, 0x436fbfc55ef4beb3
li x16, 0xb15ee13a5330014
li x17, 0x186c7a4a8d0dbc8e
li x18, 0x4b5851ae733bff79
li x19, 0xc7a446a42513793d
li x20, 0x3cc44e55cd483196
li x8, 0x82cf56cf6e61a695
fmv.d.x f13, x8
li x8, 0x200c2749968a3c96
fmv.d.x f14, x8
li x8, 0x329e26e34f379ff3
fmv.d.x f15, x8
li x8, 0xf3b9bc10e60c7faa
fmv.d.x f16, x8
li x8, 0x6b24ec4faf498f32
fmv.d.x f17, x8
li x8, 0x241f1a8f41da72c1
fmv.d.x f18, x8
li x8, 0x51cbb823d88a149e
fmv.d.x f19, x8
li x8, 0x6f6aae6633fd25f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf07b5d3b3ba17319
sd x10, 0(x9)
li x10, 0x2740f48b1c3f40d1
sd x10, 8(x9)
li x10, 0x4c9ac8a10cb02ed1
sd x10, 16(x9)
li x10, 0x752279c494c86cfb
sd x10, 24(x9)
li x10, 0x72ad07ce6fe26632
sd x10, 32(x9)
li x10, 0xdf48ffa583900b3d
sd x10, 40(x9)
li x10, 0x76fd6905b9cf962c
sd x10, 48(x9)
li x10, 0x81d711e4b53cfba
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
li x12, 2415919033
lh x18, 6(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3673148265089141671 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6324637735551176628 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
srliw x13, x16, 26
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -388188638322796410
csrrc x17, cycle, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 11(x8)
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f19, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fcvt.s.wu f15, x18, dyn
csrrs x19, fflags, x0
remuw x18, x13, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, -26
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x14
fence.i
fcvt.lu.d x19, f20, dyn
csrrs x20, fflags, x0
li x10, 2415919065
fsd f19, 15(x10)
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, dyn
csrrs x20, fflags, x0
fround.d f19, f16, rmm
csrrs x19, fflags, x0
fence.i
fence.i
fleq.s x18, f19, f20
csrrs x18, fflags, x0
fence.i
c.xor x14, x15
fence iow, w
fmadd.d f13, f19, f15, f15, dyn
csrrs x18, fflags, x0
fence.i
fli.s f17, 0.25
csrrs x14, fflags, x0
srliw x14, x18, 24
fsgnj.s f15, f14, f13
csrrs x16, fflags, x0
fmin.s f20, f20, f20
csrrs x15, fflags, x0
mulhsu x14, x17, x17
li x10, 2415919053
lbu x16, 1(x10)
li x17, -1005309966126895425
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrw x15, dscratch1, x17
li x2, 2415919054
c.sdsp x20, 0(sp)
c.sub x14, x14
fmv.x.d x20, f16
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x13, x18
or x19, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulh x17, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x20, f16, f16
csrrs x14, fflags, x0
c.addw x14, x15
fsgnjx.s f14, f13, f13
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x16, x18, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x17, f15, f13
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
fence.i
li x12, 2415919043
fsd f16, 15(x12)
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x18, x18
fli.d f20, 16.0
csrrs x18, fflags, x0
fence.i
addi x18, x16, -429
fsqrt.d f20, f16, rtz
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x17
c.li x14, -11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.s f18, f14, rup
csrrs x19, fflags, x0
rem x19, x15, x16
fcvt.w.s x19, f19, dyn
csrrs x19, fflags, x0
remw x18, x16, x20
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x16
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x16
li x10, 2415919039
fsd f17, 9(x10)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrwi x16, mcause, 27
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 5(x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fround.d f18, f15, rmm
csrrs x15, fflags, x0
c.andi x15, -22
rem x13, x15, x17
fmsub.s f19, f13, f14, f14, dyn
csrrs x14, fflags, x0
fltq.d x16, f14, f19
csrrs x18, fflags, x0
sll x15, x13, x14
csrrwi x16, dpc, 25
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x16, rdn
csrrs x18, fflags, x0
sraiw x14, x18, 25
fnmadd.s f16, f16, f15, f17, dyn
csrrs x17, fflags, x0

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