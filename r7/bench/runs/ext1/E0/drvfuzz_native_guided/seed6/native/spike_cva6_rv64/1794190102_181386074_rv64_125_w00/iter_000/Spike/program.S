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
li x13, 0xec49fa4098d5fdb3
li x14, 0x714a371a3d1121c
li x15, 0x1dfdd0113f10dcf8
li x16, 0xdb4e3fd077ecf5f5
li x17, 0x2bbef65b8aaab57a
li x18, 0xcb0935376b777bcb
li x19, 0x297129d1303fb10e
li x20, 0x59af2570d754b371
li x8, 0x85e1fcc850813e70
fmv.d.x f13, x8
li x8, 0x5c257260a1e63a9f
fmv.d.x f14, x8
li x8, 0x96584aafa8997bc
fmv.d.x f15, x8
li x8, 0xaf26784659919679
fmv.d.x f16, x8
li x8, 0x6595091b8a34a97a
fmv.d.x f17, x8
li x8, 0x1b9d0776b3854b95
fmv.d.x f18, x8
li x8, 0x32fdc62d10be6fe2
fmv.d.x f19, x8
li x8, 0x6c0d022b5541bd9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa7814be1d59f695b
sd x10, 0(x9)
li x10, 0xd7cbf1143f3b8314
sd x10, 8(x9)
li x10, 0xb04f089d862804eb
sd x10, 16(x9)
li x10, 0x5ddec093592ca395
sd x10, 24(x9)
li x10, 0x7d22e4b04275e9ca
sd x10, 32(x9)
li x10, 0x546a92db8c2ccf3f
sd x10, 40(x9)
li x10, 0x8c8e97fd1d97bbae
sd x10, 48(x9)
li x10, 0xa8dc00bf370a554b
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
fsqrt.s f13, f15, dyn
csrrs x16, fflags, x0
fence.i
fcvt.s.l f15, x13, dyn
csrrs x17, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x19, x20, x15
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x11)
fence.i
csrrsi x13, fflags, 30
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x13, fflags, x0
fnmadd.d f16, f17, f19, f20, rmm
csrrs x19, fflags, x0
li x2, 2415919036
c.sdsp x20, 0(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x15
li x9, 2415919072
sh x13, 0(x9)
li x2, 2415919042
c.ldsp x19, 16(sp)
add x20, x13, x20
fcvt.d.s f16, f15
csrrs x19, fflags, x0
fcvt.d.s f19, f20
csrrs x17, fflags, x0
fsqrt.d f19, f14, dyn
csrrs x19, fflags, x0
c.addi x17, -4
c.addiw x15, 7
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 4(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3766759592 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2802039311 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fence.i
fcvt.s.w f14, x19, rdn
csrrs x16, fflags, x0
mul x17, x19, x13
fence.i
li x9, 2415919046
fsd f13, 5(x9)
csrrs x17, fflags, x0
fcvtmod.w.d x14, f20, rtz
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 18
c.nop
fltq.d x15, f16, f14
csrrs x18, fflags, x0
c.ebreak
fmadd.d f19, f14, f20, f15, dyn
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x17, 2
li x16, -3414809086503706099
csrrw x14, mtval2, x16
fmaxm.s f13, f14, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x18, x17, x18
rem x15, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f19, f20, f15, f15, rtz
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x16, x19, x17
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x10)
fence.i
fmax.s f19, f18, f14
csrrs x15, fflags, x0
srai x18, x16, 5
li x9, 2415919049
fsd f16, 9(x9)
csrrs x16, fflags, x0
fli.s f14, 0.375
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, -12
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f18, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x13, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x20
fcvt.s.lu f15, x16, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 15
srai x19, x19, 30
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f15, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x19, x16
li x12, 2415919047
sw x16, 1(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 5
li x11, 2415919066
lw x15, 5(x11)
li x8, 2415919037
lh x13, 14(x8)
fence.i
froundnx.s f20, f16, rne
csrrs x13, fflags, x0
fle.s x16, f13, f15
csrrs x19, fflags, x0
c.slli x13, 1
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x15, x17
c.nop
li x11, 2415919068
lhu x19, 2(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x20, x14, x15
c.and x15, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
li x10, 2415919035
sb x19, 8(x10)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 6(x11)
csrrs x15, fflags, x0
fminm.d f15, f16, f19
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x15, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x13, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x15, fflags, x0
fclass.d x13, f15
csrrs x16, fflags, x0
fcvt.s.lu f19, x17, rmm
csrrs x20, fflags, x0
fence.i
div x17, x18, x13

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