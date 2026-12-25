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
li x13, 0x22e483712e3c89e2
li x14, 0x43c55cccdd362ea9
li x15, 0x6607906a35b6daf6
li x16, 0xcedbbbcc5580519b
li x17, 0xd52425784a3607da
li x18, 0xaf348e081183d3bf
li x19, 0xe5340481a683d92
li x20, 0xdbec794065f55a0c
li x8, 0xfe6aefcc33eaddb3
fmv.d.x f13, x8
li x8, 0x796c71444f5d1386
fmv.d.x f14, x8
li x8, 0x411c12620332938b
fmv.d.x f15, x8
li x8, 0x9d19421b7c5b742c
fmv.d.x f16, x8
li x8, 0xc42d982d2c2f2c16
fmv.d.x f17, x8
li x8, 0xba3a0e59ad86b48e
fmv.d.x f18, x8
li x8, 0x193bcc85fa027b6e
fmv.d.x f19, x8
li x8, 0x76ee5468d96f8b4e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x683b82fdbb07edf0
sd x10, 0(x9)
li x10, 0x9d033ff762629272
sd x10, 8(x9)
li x10, 0xc1b4cb029c519d4b
sd x10, 16(x9)
li x10, 0xa4e3f22c75d93ac8
sd x10, 24(x9)
li x10, 0x7362da8b1cd94154
sd x10, 32(x9)
li x10, 0x49e630275864cbd5
sd x10, 40(x9)
li x10, 0xf39978d00f947e59
sd x10, 48(x9)
li x10, 0xfa76fe75621d13bf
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
fclass.d x18, f16
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x14
divuw x15, x17, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x13, x14, -1122
fadd.d f18, f18, f18, dyn
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x19, x20, 54
fclass.s x13, f17
csrrs x15, fflags, x0
li x12, 2415919045
sw x19, 10(x12)
fsgnjx.d f16, f17, f19
csrrs x15, fflags, x0
fence.i
fcvt.lu.s x19, f16, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x18, x17
remw x14, x19, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x16, x13
fmul.d f15, f15, f14, dyn
csrrs x15, fflags, x0
fmin.d f16, f19, f13
csrrs x15, fflags, x0
li x18, -4224181784345723149
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x18
csrrwi x18, time, 5
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 304200854 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1588614002 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x16, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x17, cycle, 25
fsqrt.s f14, f20, rdn
csrrs x18, fflags, x0
li x11, 2415919072
lw x19, 3(x11)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x20, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.s.lu f19, x14, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 353
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addiw x17, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x18, x13, 724
fdiv.d f16, f16, f14, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slliw x18, x18, 13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f20, x18
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 21
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x14
li x11, 2415919045
fsd f13, 1(x11)
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
addi x18, x19, 386
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fence.i
fcvt.wu.d x15, f20, rne
csrrs x15, fflags, x0
fence.i
fminm.d f14, f15, f14
csrrs x14, fflags, x0
li x2, 2415919049
c.sdsp x19, 0(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x16, x19, 55
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x15, 60
fmax.s f14, f16, f14
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x11, 2415919044
c.sw x13, 12(x11)
fcvt.wu.d x19, f16, dyn
csrrs x17, fflags, x0
fcvt.s.d f15, f13, rtz
csrrs x17, fflags, x0
li x15, 8039621020172339662
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fminm.d f14, f16, f19
csrrs x14, fflags, x0
feq.s x18, f14, f14
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x15, x19
li x12, 2415919061
fsd f13, 9(x12)
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rup
csrrs x13, fflags, x0
li x2, 2415919067
c.sdsp x19, 8(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
fleq.s x13, f14, f17
csrrs x17, fflags, x0
fcvt.d.w f15, x20
csrrs x16, fflags, x0
fence.i
fence.i
fadd.s f18, f17, f15, rup
csrrs x16, fflags, x0
fltq.s x17, f19, f16
csrrs x13, fflags, x0
rem x20, x15, x15
c.nop
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x14, 48
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
divuw x20, x14, x19
fmaxm.s f13, f18, f13
csrrs x13, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x19
li x11, 2415919053
c.ld x14, 0(x11)
li x10, 2415919064
fsw f16, 11(x10)
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand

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