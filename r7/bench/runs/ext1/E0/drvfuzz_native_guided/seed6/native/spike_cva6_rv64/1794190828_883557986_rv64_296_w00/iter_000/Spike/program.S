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
li x13, 0x9c9975f7840767e7
li x14, 0xc95d28de49f830bf
li x15, 0x3897708712709f24
li x16, 0x97bb703f9d9436d6
li x17, 0x21f8d9b523b42c54
li x18, 0xe1df782584996594
li x19, 0x5a27ce41af24ce09
li x20, 0x20d9f97c1805b44c
li x8, 0xc6f444062da6ed4d
fmv.d.x f13, x8
li x8, 0x1b73f0851f37c0b6
fmv.d.x f14, x8
li x8, 0xac9c64c64ecfb7dc
fmv.d.x f15, x8
li x8, 0xbdaa735c7253eb69
fmv.d.x f16, x8
li x8, 0x367e101a2bf50f60
fmv.d.x f17, x8
li x8, 0x252abd9ee41b1c7c
fmv.d.x f18, x8
li x8, 0xf93c1393a7f2d396
fmv.d.x f19, x8
li x8, 0x962fcb17e0f6726f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3dd16b2f5393e0b4
sd x10, 0(x9)
li x10, 0xc6a79ee7196eba7b
sd x10, 8(x9)
li x10, 0xab6524a324251c86
sd x10, 16(x9)
li x10, 0xd235981a93a6b096
sd x10, 24(x9)
li x10, 0x7d6f5304ba4fba57
sd x10, 32(x9)
li x10, 0x828bb0b68ec74cbf
sd x10, 40(x9)
li x10, 0xb03cc8f5f96b33f4
sd x10, 48(x9)
li x10, 0xd7b82e134907b9cd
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
li x16, -1 # SDModel boundary_value: integer boundary operand
sub x14, x16, x20
fence.i
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x16, -103
li x15, 3035554015883380781
csrrc x20, cycle, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x17, f16, f17
csrrs x17, fflags, x0
fcvt.d.wu f15, x19
csrrs x16, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x17, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fcvt.w.s x16, f16, rdn
csrrs x14, fflags, x0
csrrsi x19, dpc, 25
fcvt.l.s x17, f15, rne
csrrs x19, fflags, x0
c.addw x14, x13
divw x17, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f16, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
remu x14, x13, x15
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mul x15, x14, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f13, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x14, x18
divuw x13, x16, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -6
div x18, x20, x14
fcvt.lu.s x19, f14, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2767059257467578850 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -761261218629981631 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f13, x20, rtz
csrrs x14, fflags, x0
fence.i
divu x19, x20, x19
mul x15, x20, x15
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x11)
csrrs x16, fflags, x0
fence.i
fcvt.w.d x17, f15, rne
csrrs x16, fflags, x0
c.xor x14, x15
fclass.s x17, f13
csrrs x20, fflags, x0
fnmsub.s f14, f20, f16, f18, rne
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x19, 7
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x15
fltq.s x16, f13, f13
csrrs x15, fflags, x0
fmv.x.d x20, f20
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, -108
fence.i
fmv.x.d x20, f18
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x13, fflags, x0
lui x17, 45056
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x17, fflags, x0
fcvt.s.d f13, f17, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919060
sh x16, 13(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
c.add x19, x13
fcvt.lu.s x16, f17, rup
csrrs x14, fflags, x0
li x10, 2415919044
c.lw x13, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x11)
csrrs x16, fflags, x0
fle.s x15, f14, f18
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
c.xor x15, x15
fcvt.d.l f17, x16, dyn
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rmm
csrrs x20, fflags, x0
li x2, 2415919064
c.swsp x16, 8(sp)
li x19, 4420328653840486528
csrrs x20, cycle, x19
fcvt.s.l f19, x20, dyn
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x20
remuw x18, x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 10
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x13, fflags, x0
fminm.s f15, f15, f16
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x17
csrrsi x14, frm, 21
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x18
fmaxm.d f17, f19, f17
csrrs x16, fflags, x0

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