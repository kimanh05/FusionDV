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
li x13, 0x94184756e3b62d87
li x14, 0x397c061bbd460c2a
li x15, 0xe63bdc044e85206f
li x16, 0xcf2c705e588b5693
li x17, 0x7ebb59d418573d5d
li x18, 0x6495a405ae8860fe
li x19, 0x63a1395e4263cd27
li x20, 0xf96683bf24f6a15a
li x8, 0xce61fcf596fd5b72
fmv.d.x f13, x8
li x8, 0x388aced29279ed49
fmv.d.x f14, x8
li x8, 0x5d7c7d93ccb4530e
fmv.d.x f15, x8
li x8, 0x81bac122e8853828
fmv.d.x f16, x8
li x8, 0x25b5ff1b99189f66
fmv.d.x f17, x8
li x8, 0xa42bba64fd6c9696
fmv.d.x f18, x8
li x8, 0x15c78c76f2e5da4a
fmv.d.x f19, x8
li x8, 0xe033582669ce4f66
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe246ee5ec2caaeb1
sd x10, 0(x9)
li x10, 0xb65d4c8280c935c2
sd x10, 8(x9)
li x10, 0xdddd21135d592657
sd x10, 16(x9)
li x10, 0xa67176091de119f0
sd x10, 24(x9)
li x10, 0x8eecad5887311d38
sd x10, 32(x9)
li x10, 0xe2ff190bf53d8249
sd x10, 40(x9)
li x10, 0xc36165988f1c5c49
sd x10, 48(x9)
li x10, 0x30a1ce64c3e2fe38
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.d f20, f13, f13, f19, dyn
csrrs x17, fflags, x0
li x11, 2415919037
lbu x15, 5(x11)
fsgnjn.d f18, f18, f17
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x13, fflags, x0
li x9, 2415919039
lbu x16, 5(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f13, f16, f18
csrrs x16, fflags, x0
fltq.s x19, f18, f15
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x19, 37
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.sub x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x20
li x8, 2415919065
flw f17, 8(x8)
csrrs x17, fflags, x0
fmadd.s f15, f20, f13, f14, dyn
csrrs x17, fflags, x0
li x9, 2415919045
ld x14, 1(x9)
fsgnjx.d f17, f15, f13
csrrs x19, fflags, x0
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
c.addw x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, rup
csrrs x20, fflags, x0
divuw x15, x18, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 0(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
fminm.s f13, f16, f18
csrrs x15, fflags, x0
fence.i
fli.d f13, nan
csrrs x14, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x18
csrrwi x18, dscratch1, 1
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x15, x15
li x10, 2415919038
lwu x14, 16(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4019672635007977082 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3636734667772158244 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x14, x15, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
fence.i
csrrwi x16, dscratch0, 6
mulh x14, x20, x13
fence.i
fmadd.d f13, f17, f18, f16, dyn
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x18, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x17, x18, 11
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
fence.i
fcvt.d.lu f13, x14, rmm
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 16
fltq.s x16, f19, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
add x13, x15, x19
c.nop
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x13, x17, x20
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x18, f17, f19
csrrs x18, fflags, x0
fmsub.s f13, f18, f19, f20, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x17
mulhsu x13, x19, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fcvt.s.lu f20, x13, rtz
csrrs x14, fflags, x0
divu x18, x20, x19
li x8, 2415919070
flw f14, 2(x8)
csrrs x18, fflags, x0
fsgnjn.s f20, f14, f15
csrrs x17, fflags, x0
csrrci x13, fcsr, 28
fsub.s f13, f14, f19, dyn
csrrs x16, fflags, x0
fmaxm.s f17, f15, f15
csrrs x20, fflags, x0
sub x15, x15, x16
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 11(x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
fence.i
or x19, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.wu f15, x20, dyn
csrrs x20, fflags, x0
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919071
c.sdsp x17, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x16, x17
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x16, x17
csrrci x18, fflags, 23
fcvt.lu.d x15, f14, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x18, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x20, x17
fli.d f19, 0x1.0p-15
csrrs x16, fflags, x0
fcvt.d.s f16, f15
csrrs x17, fflags, x0
fnmadd.d f16, f13, f19, f16, rdn
csrrs x20, fflags, x0
li x17, 2271622466771935369
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch1, x17
li x11, 2415919056
sb x15, 8(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x15, x20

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