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
li x13, 0x1dfbd397d0654173
li x14, 0x709c09eec7ba2da9
li x15, 0x9567c12a3f59201c
li x16, 0xc4b976cfd26b68e4
li x17, 0xefe0423c5690dfaa
li x18, 0xe930529b1bcb23d1
li x19, 0x1405ff28154e4a52
li x20, 0x2a45b60fb948271a
li x8, 0xf054187102a85db1
fmv.d.x f13, x8
li x8, 0x38f93ad2ed78c53e
fmv.d.x f14, x8
li x8, 0x36585bf6ca363b75
fmv.d.x f15, x8
li x8, 0xb975495fb0525d1f
fmv.d.x f16, x8
li x8, 0x7feae5cb9bf34e21
fmv.d.x f17, x8
li x8, 0x8018f12c06fafbc4
fmv.d.x f18, x8
li x8, 0x698e0193f8da5182
fmv.d.x f19, x8
li x8, 0x8f3dafd21938412c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xab63e9e695e4c8e8
sd x10, 0(x9)
li x10, 0x41948931321f8b5d
sd x10, 8(x9)
li x10, 0xac0eac4fc9e00393
sd x10, 16(x9)
li x10, 0x9621bdaeda12dfd9
sd x10, 24(x9)
li x10, 0x65d8cfea768837a8
sd x10, 32(x9)
li x10, 0x58fba7e0cd8d1684
sd x10, 40(x9)
li x10, 0x2a431322ef628a70
sd x10, 48(x9)
li x10, 0xfbaacc66e6a7a988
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
fence.i
csrrwi x18, fcsr, 20
fsgnjn.d f16, f15, f19
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x14, x18
c.mv x14, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x14, x14
sra x20, x20, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x18, -735
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -27
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.s f15, f16, f16, f19, rtz
csrrs x17, fflags, x0
remu x14, x19, x17
fmaxm.s f17, f14, f20
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f19, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x10)
fence.i
fmul.d f20, f18, f17, rmm
csrrs x15, fflags, x0
li x12, 2415919059
sd x18, 6(x12)
c.addiw x20, 20
csrrci x17, instret, 28
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x12)
slti x19, x17, -1732
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
srai x18, x18, 25
fmin.d f15, f20, f20
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x17, x17, x20
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 38
fmin.s f17, f19, f19
csrrs x17, fflags, x0
li x12, 2415919043
ld x13, 1(x12)
fsub.d f17, f17, f18, rne
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x8)
fli.s f17, 1.5
csrrs x16, fflags, x0
c.li x16, -27
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x8)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919043
sh x14, 0(x8)
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 1(x10)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x14, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f14, f18, f13
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x16, x19
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 7(x8)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 5(x11)
csrrs x18, fflags, x0
li x11, 2415919055
sb x18, 8(x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
and x13, x16, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x16, x14
c.mv x20, x19
fence.i
fltq.s x19, f19, f20
csrrs x18, fflags, x0
fsgnjn.s f20, f15, f19
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x13
li x13, 0
csrrc x17, frm, x13
fmv.d.x f13, x17
csrrs x16, fflags, x0
fence.i
fmaxm.s f16, f14, f20
csrrs x18, fflags, x0
c.ebreak
fround.s f13, f13, dyn
csrrs x13, fflags, x0
fcvt.s.wu f15, x17, rtz
csrrs x16, fflags, x0
fmin.s f14, f17, f17
csrrs x16, fflags, x0
remu x14, x20, x17
fsgnj.s f14, f15, f18
csrrs x15, fflags, x0
fmin.d f14, f20, f16
csrrs x18, fflags, x0
c.li x17, 7
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x17
fence.i
flt.d x20, f19, f19
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x13, x17, 1485
fdiv.d f19, f20, f17, rmm
csrrs x14, fflags, x0
xor x19, x19, x17
fcvt.s.d f16, f17, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup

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