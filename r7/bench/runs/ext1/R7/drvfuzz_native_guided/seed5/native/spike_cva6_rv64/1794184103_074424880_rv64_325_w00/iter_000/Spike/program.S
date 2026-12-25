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
li x13, 0xc96aa2c388805eb0
li x14, 0x8e047a8d6253b90d
li x15, 0x2bea14cf6c5b34a5
li x16, 0xf588bf0da638e045
li x17, 0xb09ff5c3f0c5f54c
li x18, 0xbff0d83abce9b7ab
li x19, 0x7f8eb09072314a34
li x20, 0x1c613aa308bbfbd9
li x8, 0x58fd46fb3fbc5e38
fmv.d.x f13, x8
li x8, 0xca2901827a82b0cb
fmv.d.x f14, x8
li x8, 0xb368aff3b9e974fa
fmv.d.x f15, x8
li x8, 0x170ea567833b3ea5
fmv.d.x f16, x8
li x8, 0x2391dd0c26cbc115
fmv.d.x f17, x8
li x8, 0x621445934254d14d
fmv.d.x f18, x8
li x8, 0x7967b3e87ceec727
fmv.d.x f19, x8
li x8, 0x2a1d7402e05fa924
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3f0291d472bc6a00
sd x10, 0(x9)
li x10, 0x914aee1500f82950
sd x10, 8(x9)
li x10, 0x2446a9e8eec8e03e
sd x10, 16(x9)
li x10, 0x64a4175be46c695d
sd x10, 24(x9)
li x10, 0xe4473422e79ea3d7
sd x10, 32(x9)
li x10, 0x1f806760b21da56a
sd x10, 40(x9)
li x10, 0x932b2a238fb5f302
sd x10, 48(x9)
li x10, 0x413076c8de2140e2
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
flt.s x17, f17, f20
csrrs x13, fflags, x0
fmax.d f19, f19, f20
csrrs x18, fflags, x0
fnmadd.d f16, f15, f15, f15, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x19
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 27
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x14, -1849
andi x19, x13, -1371
sltiu x20, x19, 237
divuw x20, x19, x19
fence.i
fclass.s x18, f19
csrrs x17, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.w.x f18, x18
csrrs x20, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x18
slliw x17, x13, 27
fence.i
fnmadd.d f18, f20, f13, f19, rmm
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 5(x9)
sra x13, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
csrrci x20, frm, 17
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x17
fmsub.d f18, f13, f13, f13, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3051891636 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3596957758 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x13
fltq.d x20, f16, f18
csrrs x18, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 14(x12)
csrrs x18, fflags, x0
fcvt.s.w f13, x16, rtz
csrrs x19, fflags, x0
fence.i
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 7(x9)
fcvt.d.w f13, x19
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x20, dyn
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, dyn
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x18, x20, -1413
sub x19, x20, x19
fsub.d f14, f14, f13, rne
csrrs x16, fflags, x0
fmax.s f19, f18, f18
csrrs x17, fflags, x0
sltu x16, x14, x17
c.nop
mul x17, x20, x15
fmv.d.x f15, x13
csrrs x17, fflags, x0
fltq.s x15, f17, f13
csrrs x20, fflags, x0
fli.s f15, min
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
divuw x15, x14, x19
remuw x16, x20, x18
fence.i
li x12, 2415919062
sb x19, 7(x12)
fmin.s f18, f19, f13
csrrs x17, fflags, x0
remu x20, x14, x16
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
lui x19, 94208
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x15
fsgnjn.d f16, f13, f18
csrrs x19, fflags, x0
fsgnjn.d f20, f15, f14
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
slt x19, x15, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x16, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 28
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
fadd.d f14, f13, f13, rmm
csrrs x13, fflags, x0
fmin.s f17, f19, f14
csrrs x14, fflags, x0
fmaxm.s f16, f17, f16
csrrs x16, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x17, x14, x16
fsgnj.d f15, f15, f13
csrrs x19, fflags, x0
c.addw x13, x15
c.srli x15, 48
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0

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