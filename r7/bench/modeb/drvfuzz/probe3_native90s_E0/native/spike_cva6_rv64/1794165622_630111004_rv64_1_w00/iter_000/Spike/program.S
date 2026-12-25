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
li x13, 0x41d7f21d99a08449
li x14, 0x52ce45249ecf593f
li x15, 0x63ddef19faf24892
li x16, 0xacc3eb1d337d5a41
li x17, 0xf7caadebd183e8a4
li x18, 0xf91fa251a0aa2c17
li x19, 0x58a4817778cd223b
li x20, 0xc0afe4f7ba1d911b
li x8, 0xc447177fcdf3c2af
fmv.d.x f13, x8
li x8, 0xcd64a083ac0f441e
fmv.d.x f14, x8
li x8, 0x8957867ad133e7cc
fmv.d.x f15, x8
li x8, 0x243716a6226ef67
fmv.d.x f16, x8
li x8, 0x9dcd950f03c49eba
fmv.d.x f17, x8
li x8, 0x3be8c8e554a0a73e
fmv.d.x f18, x8
li x8, 0xd5268271e22246b7
fmv.d.x f19, x8
li x8, 0xdb99839079827423
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbfadd75eafcfd94
sd x10, 0(x9)
li x10, 0x86d620d545423692
sd x10, 8(x9)
li x10, 0x5cd2c896df4e9473
sd x10, 16(x9)
li x10, 0x8d5c2c734010639f
sd x10, 24(x9)
li x10, 0x5c8d241d4eb46ea9
sd x10, 32(x9)
li x10, 0xa89aa5984e578c36
sd x10, 40(x9)
li x10, 0x303e0dfddcab53f4
sd x10, 48(x9)
li x10, 0x2ae109f869dfd124
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
fnmadd.d f19, f20, f20, f20, dyn
csrrs x15, fflags, x0
csrrwi x14, fcsr, 26
li x15, 4668765366983034467
csrrw x17, time, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x12)
li x12, 2415919043
lb x20, 2(x12)
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x15, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x17, x18, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rtz
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
fmaxm.s f19, f16, f15
csrrs x17, fflags, x0
fsub.d f14, f14, f16, rdn
csrrs x17, fflags, x0
li x2, 2415919057
c.swsp x18, 8(sp)
fnmsub.d f14, f17, f15, f16, rup
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.s x19, f13, f13
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x20
subw x15, x18, x20
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 7(x12)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x14, fflags, x0
fltq.s x17, f13, f19
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x17
fminm.d f14, f19, f19
csrrs x15, fflags, x0
li x11, 2415919035
fsd f15, 15(x11)
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x19, x17
c.addw x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919039
c.lw x15, 12(x10)
li x8, 2415919052
sw x16, 1(x8)
li x11, 2415919036
fsw f14, 5(x11)
csrrs x18, fflags, x0
fence.i
c.ebreak
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
fminm.s f17, f18, f15
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 15(x8)
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
fltq.d x19, f13, f16
csrrs x18, fflags, x0
c.srai x13, 31
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x15, x13
fleq.d x18, f19, f17
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 510396895 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2962124356 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f17, f16, f15, rmm
csrrs x15, fflags, x0
xor x18, x13, x13
fcvt.s.wu f18, x17, rdn
csrrs x13, fflags, x0
li x9, 2415919070
lhu x16, 0(x9)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x18, x15
mulh x19, x20, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x14
sltiu x18, x16, 48
fsub.d f19, f14, f16, rmm
csrrs x18, fflags, x0
c.or x15, x13
csrrci x16, mtval, 17
fence.i
c.ebreak
li x11, 2415919032
fld f13, 6(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919053
lw x17, 7(x12)
li x2, 2415919059
c.ldsp x14, 16(sp)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919061
sh x16, 1(x12)
fence.i
rem x13, x20, x13
fsub.d f13, f15, f20, dyn
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
srai x14, x14, 46
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulw x13, x14, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rdn
csrrs x15, fflags, x0
fsub.s f16, f13, f17, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x14, f16, f13
csrrs x18, fflags, x0
fence.i
div x16, x19, x19
xori x20, x19, -1201
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 0(x11)
li x11, 2415919056
sh x20, 2(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fcvt.s.l f17, x19, dyn
csrrs x14, fflags, x0
li x12, 2415919035
c.lw x14, 8(x12)
li x8, 2415919038
lbu x19, 14(x8)
fence.i
csrrwi x17, instret, 6
fence.i
c.srli x14, 13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x13
li x19, -4412937755649293747
csrrs x19, mtval2, x19
fsub.s f19, f18, f19, dyn
csrrs x14, fflags, x0
fltq.s x19, f14, f19
csrrs x13, fflags, x0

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