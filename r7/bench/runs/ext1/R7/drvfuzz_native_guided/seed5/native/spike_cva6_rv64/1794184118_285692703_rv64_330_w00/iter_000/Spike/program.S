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
li x13, 0x585bb1ea249585f7
li x14, 0x274ab005fda68b96
li x15, 0xba4fb4b21dcd4172
li x16, 0x33eed283284b4b1
li x17, 0xaadf3879ea90430f
li x18, 0x819561f837189e22
li x19, 0xf097fe6e7666d2a6
li x20, 0xa20cfbb207b30206
li x8, 0x8978a4efaa431a4b
fmv.d.x f13, x8
li x8, 0x81a9dddf324bfb35
fmv.d.x f14, x8
li x8, 0x2b67c31c84b1a5b5
fmv.d.x f15, x8
li x8, 0xd9701fc4821e793e
fmv.d.x f16, x8
li x8, 0x54b3bc66858fbed6
fmv.d.x f17, x8
li x8, 0x9f0bc046eb9a7d5c
fmv.d.x f18, x8
li x8, 0x25891b389af01f3
fmv.d.x f19, x8
li x8, 0x53a575f5c62141ea
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8bb330538743f48d
sd x10, 0(x9)
li x10, 0x7e4ac0013e006a97
sd x10, 8(x9)
li x10, 0x8b58260cea34e4b1
sd x10, 16(x9)
li x10, 0x51b429fd3e246abb
sd x10, 24(x9)
li x10, 0x886113fc5718e137
sd x10, 32(x9)
li x10, 0x7fe67af4e5bde4fa
sd x10, 40(x9)
li x10, 0x5ef4365642fd2150
sd x10, 48(x9)
li x10, 0x33fecde02a0d978c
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
li x2, 2415919068
c.lwsp x19, 16(sp)
fence.i
fnmadd.s f13, f20, f19, f20, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 452
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.w f18, x15
csrrs x18, fflags, x0
csrrci x19, fflags, 9
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x19
fence.i
fleq.s x13, f17, f13
csrrs x13, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x19, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 8(x9)
c.addi16sp sp, 16
mulhsu x17, x14, x13
fleq.d x14, f16, f17
csrrs x16, fflags, x0
c.srli x14, 3
fcvt.wu.d x15, f16, dyn
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f20, f13, f19
csrrs x13, fflags, x0
c.subw x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4229411464521412393 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4125167104315536199 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x20, x13, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x17
li x9, 2415919071
c.sd x15, 0(x9)
fsgnjn.d f17, f14, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x20, 18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 15
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, 1636
li x9, 2415919044
lw x19, 9(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x18
fmul.s f18, f13, f14, rne
csrrs x16, fflags, x0
fence.i
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x13
fltq.s x20, f14, f19
csrrs x17, fflags, x0
li x11, 2415919071
c.lw x14, 12(x11)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 15(x9)
csrrs x17, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x20
ori x17, x15, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 2(x11)
csrrs x19, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x14
fence.i
fli.s f18, 0x1.0p-4
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
csrrci x20, fflags, 4
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6172093813593123455
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x18, cycle, x17
fmv.x.w x13, f14
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x18, x20, 1934
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 29
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x20, x13, 173
xori x13, x19, -277
fence.i
fsqrt.d f20, f14, rdn
csrrs x14, fflags, x0
fmax.d f16, f16, f16
csrrs x13, fflags, x0
fcvt.w.d x15, f18, rup
csrrs x13, fflags, x0
fence.i
sll x19, x15, x15
mulh x14, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.and x13, x13
xor x20, x20, x18
fnmsub.s f13, f15, f15, f15, dyn
csrrs x15, fflags, x0
c.subw x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.d f15, f17, rtz
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 4826904727830053690
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x17, mtval2, x13
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 1(x8)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 7(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x14, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x17, -3917207660251460871
csrrs x19, mtval, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x15, x19, x13
li x2, 2415919046
c.swsp x14, 4(sp)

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