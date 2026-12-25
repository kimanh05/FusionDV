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
li x13, 0xc1ff892ffd563042
li x14, 0x5bbb7cda33f78a39
li x15, 0xeffb2e53372333ec
li x16, 0x9b1bf54a44be0eb0
li x17, 0x1698d8c373393c64
li x18, 0xaa918a5beb3fce91
li x19, 0x95bd1a75523b190
li x20, 0x9c0f12a38fde7fe0
li x8, 0x3b03f31076a61208
fmv.d.x f13, x8
li x8, 0x51275d34e5c8d5a
fmv.d.x f14, x8
li x8, 0x969f06dd10bbb408
fmv.d.x f15, x8
li x8, 0xea1c2f3f076eb389
fmv.d.x f16, x8
li x8, 0x14796a4590c7df7a
fmv.d.x f17, x8
li x8, 0x12a2eca3d43dd568
fmv.d.x f18, x8
li x8, 0x3acc1f251c2ddd5e
fmv.d.x f19, x8
li x8, 0x5c6d794f94c3bfba
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb815730ece15dffb
sd x10, 0(x9)
li x10, 0xe4d4a2e97827dac1
sd x10, 8(x9)
li x10, 0x675d5fe94f08457a
sd x10, 16(x9)
li x10, 0xaac66d75eed7aafe
sd x10, 24(x9)
li x10, 0x8b32e20ea72572df
sd x10, 32(x9)
li x10, 0x343882098f106476
sd x10, 40(x9)
li x10, 0xedc448bdbbf64c0e
sd x10, 48(x9)
li x10, 0xe7b2e9fc068951ee
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x17, x14
fence.i
mulh x16, x20, x16
divu x17, x17, x17
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f16, f20, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
or x19, x18, x17
fcvt.s.w f14, x16, rtz
csrrs x20, fflags, x0
fence.i
li x8, 2415919055
fsd f19, 2(x8)
csrrs x17, fflags, x0
fmin.s f19, f14, f19
csrrs x13, fflags, x0
fence.i
li x10, 2415919071
sd x17, 6(x10)
fcvt.s.lu f20, x13, dyn
csrrs x13, fflags, x0
fltq.s x14, f13, f19
csrrs x20, fflags, x0
c.addi x20, -24
sll x15, x16, x19
fmaxm.s f19, f18, f18
csrrs x19, fflags, x0
fmaxm.d f17, f14, f19
csrrs x14, fflags, x0
remuw x16, x14, x17
fmax.s f18, f13, f13
csrrs x15, fflags, x0
fli.s f13, 0.625
csrrs x19, fflags, x0
flt.d x19, f15, f18
csrrs x18, fflags, x0
fround.d f16, f20, dyn
csrrs x20, fflags, x0
fcvt.s.d f17, f20, dyn
csrrs x13, fflags, x0
sltiu x19, x16, 173
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x16, -11
sllw x14, x16, x13
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x19, x16
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x18, x15
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x9)
csrrs x19, fflags, x0
li x10, 2415919063
flw f19, 15(x10)
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x20, 1277
fence.tso
li x19, -4229851006750271946
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, dscratch1, x19
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 6(x10)
sltiu x19, x16, -1603
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.d x14, f13, rup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 12(x10)
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
csrrci x19, instret, 11
c.and x14, x13
fcvt.d.lu f14, x19, rup
csrrs x18, fflags, x0
flt.d x14, f16, f16
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x19, -32
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 16(x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x13, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 10
divu x16, x20, x20
fence.i
mulh x13, x18, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rmm
csrrs x16, fflags, x0
flt.s x13, f19, f19
csrrs x17, fflags, x0
srl x18, x20, x20
fence.i
fcvt.d.wu f20, x14
csrrs x17, fflags, x0
mul x17, x15, x20
fnmsub.s f15, f17, f13, f13, rdn
csrrs x14, fflags, x0
fcvt.wu.d x13, f20, rdn
csrrs x16, fflags, x0
fcvt.s.d f17, f19, dyn
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x18, x18
fcvt.s.wu f18, x19, rdn
csrrs x13, fflags, x0
csrrci x20, mtval, 31
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 51
div x20, x20, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x13
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919070
lhu x17, 9(x11)
c.srli x13, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f16, f14, f14
csrrs x16, fflags, x0
feq.d x14, f13, f16
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2868758035041491514 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -3363199562930432993 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f13, f15, f15
csrrs x13, fflags, x0
fcvt.l.s x14, f14, rne
csrrs x19, fflags, x0
c.addw x15, x13
li x12, 2415919040
fld f14, 14(x12)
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