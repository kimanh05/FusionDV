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
li x13, 0x193fd443edfe9570
li x14, 0x8c3c3c71dd518f0e
li x15, 0x34cfbe5611247de5
li x16, 0xdae5a6d447d898ce
li x17, 0x2aa8785ae9612b0d
li x18, 0xfbe345dd414d30b1
li x19, 0x4dbd85a7be079663
li x20, 0x9664efeb9a38581e
li x8, 0x7ee0e9889ce81cb2
fmv.d.x f13, x8
li x8, 0x9e09b3053a78a0bd
fmv.d.x f14, x8
li x8, 0xbfe970cc3457915b
fmv.d.x f15, x8
li x8, 0xe413aae4b2afc62a
fmv.d.x f16, x8
li x8, 0x8543de17f3972dc3
fmv.d.x f17, x8
li x8, 0x9c47ebc20db7d11e
fmv.d.x f18, x8
li x8, 0xaeaab1ea3399f5a9
fmv.d.x f19, x8
li x8, 0x1dfe7ffded7c7c6d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x77d703f86b9f0168
sd x10, 0(x9)
li x10, 0x48f76261768a4c79
sd x10, 8(x9)
li x10, 0x2f0b83e0d6981c99
sd x10, 16(x9)
li x10, 0x6671e4307f61186
sd x10, 24(x9)
li x10, 0x48e6315377092d3b
sd x10, 32(x9)
li x10, 0xf0bd4b559a1bc8f9
sd x10, 40(x9)
li x10, 0xe3adb0e10be17a9e
sd x10, 48(x9)
li x10, 0x58916a598016f993
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.d.lu f15, x13, rdn
csrrs x13, fflags, x0
c.srai x13, 57
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x13
mulh x18, x14, x13
li x8, 2415919051
flw f15, 14(x8)
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x15
slt x19, x16, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x16, x14
c.and x15, x13
li x2, 2415919067
c.sdsp x13, 8(sp)
fence iw, orw
fcvt.w.s x18, f13, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x16
mulhu x19, x19, x19
fmsub.s f13, f15, f17, f17, rmm
csrrs x17, fflags, x0
c.lui x18, 0xffff9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x16, f14
csrrs x13, fflags, x0
fence.i
c.or x15, x14
or x18, x19, x16
li x10, 2415919063
lb x16, 2(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x14, x13, 573
mulw x20, x13, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x18
li x18, 3616089500844856085
csrrc x18, mtval, x18
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 8(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x17
fence.i
fle.d x15, f15, f19
csrrs x17, fflags, x0
fsgnj.d f14, f18, f20
csrrs x14, fflags, x0
li x11, 2415919037
lh x18, 2(x11)
fence.tso
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulw x14, x17, x20
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919068
fsw f18, 14(x12)
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x19, x19
li x15, -7837721878518213424
csrrc x13, instret, x15
fleq.s x17, f19, f16
csrrs x15, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rmm
csrrs x13, fflags, x0
fcvt.l.s x17, f13, rup
csrrs x20, fflags, x0
fle.d x14, f13, f13
csrrs x20, fflags, x0
fdiv.d f14, f14, f15, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 181003689 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1229838720 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fmadd.s f18, f15, f16, f16, dyn
csrrs x20, fflags, x0
fsgnjn.s f17, f13, f14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
feq.s x15, f15, f15
csrrs x17, fflags, x0
li x2, 2415919072
c.swsp x14, 16(sp)
feq.s x16, f16, f14
csrrs x18, fflags, x0
li x10, 2415919032
c.ld x13, 8(x10)
xori x17, x13, -1134
c.lui x14, 0x7
li x20, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x16
fmadd.s f14, f20, f19, f18, rmm
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
mulhsu x14, x14, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x18, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919048
c.ldsp x16, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x20, x20, x18
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x10)
addiw x15, x18, 927
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f18, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
fround.s f18, f14, rmm
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x16, x15, 46
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f14, f15, f13, rdn
csrrs x18, fflags, x0
fcvt.wu.d x17, f19, rmm
csrrs x18, fflags, x0
csrrwi x19, time, 6
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addi x14, -16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x19, f16, f19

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