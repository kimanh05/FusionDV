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
li x13, 0x4557a59baecabc51
li x14, 0x67c26b476be01b78
li x15, 0x86c7216b058f46fc
li x16, 0x4299b4df71a8f1c2
li x17, 0x789b041afac79c6d
li x18, 0x42e22349dbe3ec97
li x19, 0xfcfabf27a7dc8ca6
li x20, 0xdb565137f0c991b1
li x8, 0x558374090e27f087
fmv.d.x f13, x8
li x8, 0x1592505aa89f69e
fmv.d.x f14, x8
li x8, 0xc8fa02508aa063b3
fmv.d.x f15, x8
li x8, 0x3246adc8c508518c
fmv.d.x f16, x8
li x8, 0x240564ad03b8381a
fmv.d.x f17, x8
li x8, 0x1f4c2cff39d46b1a
fmv.d.x f18, x8
li x8, 0x46140db7840fba29
fmv.d.x f19, x8
li x8, 0x7a01e2e87e2ce9a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc0cdcb23670b9f87
sd x10, 0(x9)
li x10, 0x55e19fae739ac8e8
sd x10, 8(x9)
li x10, 0x97d58d2acca72cb0
sd x10, 16(x9)
li x10, 0x2168d8ccc0cf0457
sd x10, 24(x9)
li x10, 0x4c326d0074d6d29e
sd x10, 32(x9)
li x10, 0xa9fceee2bbaa562b
sd x10, 40(x9)
li x10, 0xb24f7db1d4c6cff8
sd x10, 48(x9)
li x10, 0x369447ba219a2144
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f20, f15, f18, f16, rdn
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
sltiu x16, x17, 221
fleq.d x19, f14, f19
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f16, f17, f13
csrrs x18, fflags, x0
froundnx.d f18, f20, dyn
csrrs x17, fflags, x0
c.lui x14, 0x7
divw x14, x20, x15
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 7(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, dyn
csrrs x14, fflags, x0
fmv.x.w x20, f14
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x19, x14, -1033
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x16, x13, x15
c.nop
c.lui x17, 0xfffea
fence.i
c.lui x19, 0xfffe8
fmax.d f15, f17, f18
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
slt x17, x14, x20
c.mv x14, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x14, x17, x19
fsgnjn.s f13, f13, f16
csrrs x19, fflags, x0
fcvt.l.d x18, f20, rup
csrrs x18, fflags, x0
fsgnjx.s f20, f17, f18
csrrs x14, fflags, x0
csrrci x19, fflags, 16
fli.d f15, 1.25
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x20
divu x19, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x16
li x8, 2415919061
lbu x17, 5(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x14, 1
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remw x16, x18, x19
li x10, 2415919063
c.lw x14, 4(x10)
fleq.d x19, f19, f16
csrrs x20, fflags, x0
fclass.s x16, f16
csrrs x13, fflags, x0
lui x20, 679936
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x17, f20, f20
csrrs x20, fflags, x0
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x17
fmax.d f19, f15, f14
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x20, x18
fcvt.w.s x15, f16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjx.s f13, f20, f17
csrrs x20, fflags, x0
fmsub.s f15, f19, f13, f17, rtz
csrrs x16, fflags, x0
fsgnjn.s f15, f20, f19
csrrs x13, fflags, x0
fcvt.s.w f17, x15, dyn
csrrs x20, fflags, x0
sra x13, x18, x14
fsub.d f16, f18, f18, dyn
csrrs x13, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
fmaxm.s f19, f19, f13
csrrs x15, fflags, x0
c.addi x14, 29
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x19
li x19, 5160199449443240563
csrrw x15, cycle, x19
fmsub.d f13, f19, f13, f13, rdn
csrrs x20, fflags, x0
fmv.w.x f17, x15
csrrs x18, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x17, x13
li x10, 2415919033
sd x19, 14(x10)
fnmsub.s f19, f20, f20, f17, dyn
csrrs x17, fflags, x0
li x12, 2415919062
lh x14, 9(x12)
fcvt.l.d x15, f15, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x10, 2415919070
c.ld x15, 0(x10)
fli.s f17, 0x1.0p-7
csrrs x17, fflags, x0
remu x18, x19, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f16, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.andi x15, -16
c.nop
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x19, x15
sltiu x13, x16, -810
fence.i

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