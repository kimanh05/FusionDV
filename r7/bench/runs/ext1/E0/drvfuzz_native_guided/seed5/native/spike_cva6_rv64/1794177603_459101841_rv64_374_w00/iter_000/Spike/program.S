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
li x13, 0xece4dc2d135b0178
li x14, 0x23cb709ad1ac0650
li x15, 0xa5b2bdfcbe59eaaf
li x16, 0x7f1991d8ce890ffc
li x17, 0xc43a673265f901da
li x18, 0x555b352e8cb14667
li x19, 0x343337c579214e63
li x20, 0x720f03b7984d256f
li x8, 0xd585e20e4f56b3d9
fmv.d.x f13, x8
li x8, 0xf2e730f127a732b0
fmv.d.x f14, x8
li x8, 0x4c0ab49fbada1704
fmv.d.x f15, x8
li x8, 0xda37bc974f6089bb
fmv.d.x f16, x8
li x8, 0xc2574b4f69a48d18
fmv.d.x f17, x8
li x8, 0x1baf9222716089b0
fmv.d.x f18, x8
li x8, 0x2dbcc18fa41d047f
fmv.d.x f19, x8
li x8, 0xecf13431ea09bdb8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1962776bd0b2d6a
sd x10, 0(x9)
li x10, 0x4ca493497613ad75
sd x10, 8(x9)
li x10, 0xdb7ec0f34e960647
sd x10, 16(x9)
li x10, 0x340645765e9815b7
sd x10, 24(x9)
li x10, 0x648ba111b93b9d73
sd x10, 32(x9)
li x10, 0x460b75b7a0004bcd
sd x10, 40(x9)
li x10, 0xfea1169f0ec9b870
sd x10, 48(x9)
li x10, 0xdcb415fe6f2ea0a3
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
addw x18, x17, x19
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.andi x15, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f18, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhsu x19, x20, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033
lbu x16, 15(x12)
li x12, 2415919054
c.ld x13, 16(x12)
divw x20, x18, x19
fence.i
li x9, 2415919067
flw f14, 1(x9)
csrrs x14, fflags, x0
c.mv x14, x19
andi x13, x16, 945
c.addw x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x19
fmax.d f18, f16, f19
csrrs x16, fflags, x0
addi x17, x18, -1856
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x14, x14
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 1(x8)
froundnx.d f17, f13, rup
csrrs x18, fflags, x0
fence.tso
fclass.d x20, f15
csrrs x19, fflags, x0
c.and x14, x15
sub x17, x16, x15
c.subw x14, x14
fmaxm.s f14, f15, f18
csrrs x15, fflags, x0
divu x15, x13, x17
fltq.s x17, f18, f17
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x15, x19, x17
fcvt.d.l f14, x13, dyn
csrrs x20, fflags, x0
fmin.s f19, f13, f18
csrrs x17, fflags, x0
fence.i
fdiv.s f15, f20, f19, dyn
csrrs x20, fflags, x0
fdiv.d f15, f19, f19, dyn
csrrs x14, fflags, x0
fminm.d f19, f17, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x15, f17, f15
csrrs x15, fflags, x0
mulw x17, x19, x13
csrrwi x17, cycle, 16
fcvt.l.s x18, f17, rup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x16, x17, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x19
c.ebreak
fmaxm.s f19, f13, f20
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fcvt.s.lu f13, x13, dyn
csrrs x16, fflags, x0
c.ebreak
c.srai x14, 48
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x13, x19, 60
fround.d f14, f18, rne
csrrs x15, fflags, x0
fleq.d x15, f15, f20
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fence.i
c.ebreak
froundnx.s f16, f15, rtz
csrrs x15, fflags, x0
fcvt.s.lu f14, x17, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x14
fcvt.w.d x13, f18, dyn
csrrs x15, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 10(x12)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x17, x13
divuw x18, x19, x17
li x11, 2415919059
sd x17, 4(x11)
csrrci x18, frm, 8
mulhu x17, x14, x18
fence.i
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x17, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 53
c.li x16, -15
li x2, 2415919061
c.ldsp x18, 16(sp)
srl x17, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f15, f16, dyn
csrrs x15, fflags, x0
li x8, 2415919034
sb x17, 2(x8)
froundnx.d f16, f13, dyn
csrrs x18, fflags, x0
xor x19, x17, x15
fence.i
fmsub.d f19, f16, f16, f15, rdn
csrrs x20, fflags, x0
c.lui x14, 0x1
fence.i
fleq.d x13, f16, f14
csrrs x18, fflags, x0
fsqrt.s f18, f16, rne
csrrs x14, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x10)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 15(x12)
csrrs x16, fflags, x0
fclass.d x13, f20
csrrs x15, fflags, x0
fnmadd.d f17, f14, f14, f14, rtz
csrrs x17, fflags, x0
fence.i
fnmadd.s f18, f19, f17, f15, dyn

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