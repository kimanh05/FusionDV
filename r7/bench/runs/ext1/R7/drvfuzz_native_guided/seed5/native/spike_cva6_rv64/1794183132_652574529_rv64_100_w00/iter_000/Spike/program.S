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
li x13, 0xb953027c85037f4d
li x14, 0xb4e4b747fbfc5355
li x15, 0xb76f6bd7da19452a
li x16, 0xa880ef6ec029262f
li x17, 0x5967025c65aebfa1
li x18, 0x24a417b9d8569439
li x19, 0x542a51c25388f9e
li x20, 0xbe9edce913e9308f
li x8, 0xff56a001b9478a5f
fmv.d.x f13, x8
li x8, 0x897ed40ee7d36f26
fmv.d.x f14, x8
li x8, 0x70d188216c5a3332
fmv.d.x f15, x8
li x8, 0x792dfdf83e496647
fmv.d.x f16, x8
li x8, 0xb3fa506f2fd776d3
fmv.d.x f17, x8
li x8, 0xbfb2fb54194bc322
fmv.d.x f18, x8
li x8, 0x9346613f8e1e03bd
fmv.d.x f19, x8
li x8, 0x1e0e7372ae50a3cd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8c3d13d9ee9c208b
sd x10, 0(x9)
li x10, 0x18eada34fa661380
sd x10, 8(x9)
li x10, 0xcb00fd7f19acefe7
sd x10, 16(x9)
li x10, 0xa296e6b6d49b9f73
sd x10, 24(x9)
li x10, 0xbebfdfa7fb398bd2
sd x10, 32(x9)
li x10, 0x693bef3fd834ed79
sd x10, 40(x9)
li x10, 0xc2c672f61b8ea0d8
sd x10, 48(x9)
li x10, 0xe0a13c8137fb97aa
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
c.li x16, 1
li x11, 2415919034
lhu x19, 6(x11)
ori x15, x13, -237
li x2, 2415919052
c.lwsp x20, 12(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
rem x18, x18, x14
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 36
fcvt.w.s x14, f15, rtz
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
fleq.d x15, f19, f18
csrrs x13, fflags, x0
c.andi x14, -10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmv.w.x f17, x13
csrrs x18, fflags, x0
fsub.d f15, f19, f15, rne
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.slli x14, 19
fcvt.d.wu f17, x16
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, -952
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi x20, 7
fmax.s f18, f18, f20
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x14, x18, x16
fcvt.lu.s x18, f13, rne
csrrs x15, fflags, x0
fltq.s x13, f19, f17
csrrs x16, fflags, x0
fence.i
fli.d f20, 0x1.0p-8
csrrs x19, fflags, x0
fence or, ow
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x16, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, 1745
fence.i
fence.i
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 12(x9)
fcvt.l.d x13, f15, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
divw x19, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x18, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x18
divuw x16, x20, x15
sll x16, x19, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, rdn
csrrs x13, fflags, x0
sltiu x19, x18, -648
addi x17, x19, -244
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x8)
slti x15, x14, -25
c.andi x13, 4
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x8, 2415919048
lw x18, 2(x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x18, x20
remu x20, x15, x17
csrrsi x15, dcsr, 20
li x16, -8811574920693998831
csrrw x17, cycle, x16
xor x19, x15, x15
fltq.d x13, f17, f19
csrrs x16, fflags, x0
li x13, 116
csrrw x19, fcsr, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 51
fence.i
fsgnjx.s f15, f15, f15
csrrs x19, fflags, x0
fdiv.s f13, f19, f20, rup
csrrs x14, fflags, x0
fle.d x13, f13, f18
csrrs x16, fflags, x0
fle.s x19, f17, f17
csrrs x17, fflags, x0
fence.i
c.lui x15, 0xe
li x2, 2415919037
c.swsp x14, 0(sp)
li x9, 2415919070
c.lw x13, 0(x9)
fence.i
subw x18, x14, x13
feq.d x18, f13, f15
csrrs x15, fflags, x0
fmaxm.s f16, f20, f14
csrrs x16, fflags, x0
fmaxm.d f14, f20, f18
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f15, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
xori x16, x18, 1431
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x19, 1223
fmv.x.w x19, f17
csrrs x19, fflags, x0
fence.i
c.li x15, -30
li x8, 2415919036
fsw f18, 9(x8)
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rtz
csrrs x19, fflags, x0
divu x15, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.lu.s x13, f18, rtz
csrrs x20, fflags, x0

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