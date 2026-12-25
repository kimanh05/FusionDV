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
li x13, 0xcbbef2c51439d236
li x14, 0xbd98f6d676771ef6
li x15, 0x6e912cc1d5ecc155
li x16, 0xdedb92a0de6a0d83
li x17, 0xa1a53814d2a86844
li x18, 0x41d4b09c7d57570a
li x19, 0x461a37c32c0b0ce8
li x20, 0xcd88a94a7f81c421
li x8, 0x898acc1bbe1fdceb
fmv.d.x f13, x8
li x8, 0x3a277d74a841bd64
fmv.d.x f14, x8
li x8, 0x1f0445588c6340be
fmv.d.x f15, x8
li x8, 0x61345693efeee8eb
fmv.d.x f16, x8
li x8, 0x1f2c64a943d47198
fmv.d.x f17, x8
li x8, 0x804ff98a63ba8a92
fmv.d.x f18, x8
li x8, 0x8aec866d5c2839d4
fmv.d.x f19, x8
li x8, 0x3ffa44f56f297e36
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5f896371fcae4da
sd x10, 0(x9)
li x10, 0x8a2cb24956ac36ee
sd x10, 8(x9)
li x10, 0xeab49e5c243b9053
sd x10, 16(x9)
li x10, 0x20d21405bdbe15b1
sd x10, 24(x9)
li x10, 0x386df3f876b44f0e
sd x10, 32(x9)
li x10, 0x7575ddcce4eb64eb
sd x10, 40(x9)
li x10, 0x4bb4f6840f874ac0
sd x10, 48(x9)
li x10, 0xa966b040cd224982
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
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x14, x18
fnmsub.d f20, f13, f16, f13, dyn
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x17, x18, x19
c.nop
c.mv x16, x15
add x16, x15, x16
fsub.d f13, f18, f15, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rtz
csrrs x13, fflags, x0
slti x14, x20, 66
fmsub.s f20, f18, f17, f17, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1535851464 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3108849968 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f19, x19, dyn
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x13, x15
fmul.s f17, f18, f13, rne
csrrs x19, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x13, fflags, x0
fmul.d f15, f19, f19, rmm
csrrs x20, fflags, x0
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x14, x18, 12
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, rmm
csrrs x16, fflags, x0
fsgnjn.d f20, f13, f13
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x19, x19, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
c.li x16, 26
sraiw x15, x13, 12
fence.i
fence.i
remu x20, x18, x14
li x2, 2415919037
c.ldsp x17, 16(sp)
li x10, 2415919049
c.sw x13, 16(x10)
fnmsub.d f20, f16, f15, f15, rup
csrrs x14, fflags, x0
fsgnjx.s f14, f13, f18
csrrs x14, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
add x18, x15, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, 19
li x18, 0 # SDModel boundary_value: integer boundary operand
add x14, x18, x17
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 9(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919045
c.lwsp x18, 8(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x20, fflags, x0
fcvt.s.lu f13, x20, dyn
csrrs x17, fflags, x0
li x10, 2415919069
c.sd x14, 16(x10)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x16, x14
li x10, 2415919049
fsw f17, 4(x10)
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi x19, -16
fle.s x15, f18, f20
csrrs x18, fflags, x0
fclass.s x13, f13
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f14, f15, f15
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rne
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x13, fflags, x0
fclass.s x18, f20
csrrs x18, fflags, x0
fcvt.w.d x18, f16, rmm
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 5
c.srai x15, 15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x14, x19, x15
fence.i
c.srli x13, 56
fmin.d f14, f13, f15
csrrs x19, fflags, x0
fence.i
c.li x18, -7
fence.i
csrrsi x14, dpc, 7
fcvt.s.wu f20, x15, dyn
csrrs x15, fflags, x0
csrrci x13, mscratch, 24
fence.i
mulhsu x16, x19, x14
li x2, 2415919050
c.lwsp x14, 4(sp)
fleq.s x19, f17, f19
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x17, x18
li x15, 1091245644
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x17, dcsr, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, dyn
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x16, x19, x20
fltq.s x19, f18, f15
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f17, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x18, f17, f15
csrrs x19, fflags, x0
fadd.d f16, f18, f18, rdn
csrrs x18, fflags, x0
fence.i
xori x13, x18, -1587
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup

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