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
li x13, 0x2592a794016f9a6e
li x14, 0x9da9ce8a2dcf3e71
li x15, 0x5713012e60aa4acc
li x16, 0x8e43f8b074cc9cd5
li x17, 0x3aae895bb0a4c907
li x18, 0x8ad1fe67a411fff
li x19, 0xa3e64fcbfb02417b
li x20, 0xdc32c9ef08d224aa
li x8, 0xfb93cc23f77c41e5
fmv.d.x f13, x8
li x8, 0xdc6163d2d371c73b
fmv.d.x f14, x8
li x8, 0x5be0f86333126576
fmv.d.x f15, x8
li x8, 0x83664ce12f488d39
fmv.d.x f16, x8
li x8, 0x8f2b3b5864fd4792
fmv.d.x f17, x8
li x8, 0xe5c9e592566fda81
fmv.d.x f18, x8
li x8, 0x3d6c30d608da13c7
fmv.d.x f19, x8
li x8, 0x59f87d0a1157bd6a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9ba131d21637ca73
sd x10, 0(x9)
li x10, 0x4e441c52235d8472
sd x10, 8(x9)
li x10, 0x7653464502873f59
sd x10, 16(x9)
li x10, 0x18a1677b96752f3b
sd x10, 24(x9)
li x10, 0x9c8a15f164e8209
sd x10, 32(x9)
li x10, 0xb2f043ce9e6274fb
sd x10, 40(x9)
li x10, 0x737cb29745a82ca
sd x10, 48(x9)
li x10, 0x5db5c4a8dbeb7e32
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
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x19, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fmul.s f20, f17, f17, rne
csrrs x20, fflags, x0
c.li x15, -27
c.nop
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f13, f17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.d x14, f13, dyn
csrrs x17, fflags, x0
li x15, 4249520101119640638
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x15
subw x17, x15, x17
fmadd.s f15, f14, f14, f17, dyn
csrrs x14, fflags, x0
c.lui x14, 0xfffe3
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -23
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x20, fflags, x0
fround.d f13, f15, dyn
csrrs x15, fflags, x0
fdiv.s f14, f15, f15, dyn
csrrs x17, fflags, x0
fmadd.d f14, f14, f14, f17, rtz
csrrs x13, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.lu f20, x19, dyn
csrrs x16, fflags, x0
fround.s f15, f13, rup
csrrs x17, fflags, x0
fence.i
c.li x15, 18
remuw x14, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x20, -30
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
fsub.s f18, f15, f17, rup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x16, fflags, x0
slliw x20, x16, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x18, x14, x16
fmaxm.d f18, f15, f19
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 669874110 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4038124124 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.d x19, f15, f16
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 9(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 921250429 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2663985381 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 2415919038
fld f18, 3(x8)
csrrs x17, fflags, x0
c.srai x15, 28
fmsub.d f14, f14, f19, f19, dyn
csrrs x19, fflags, x0
lui x13, 380928
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x18, x16
fcvt.l.d x16, f15, rup
csrrs x17, fflags, x0
divuw x15, x13, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x18, x19, 52
divw x14, x18, x15
fnmsub.s f13, f17, f15, f17, rtz
csrrs x15, fflags, x0
fence.i
fence.i
fmaxm.d f13, f18, f16
csrrs x15, fflags, x0
sltiu x16, x16, 1378
li x2, 2415919041
c.sdsp x17, 16(sp)
remw x15, x14, x18
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rne
csrrs x14, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
feq.s x20, f19, f14
csrrs x17, fflags, x0
li x11, 2415919046
lb x15, 9(x11)
csrrci x17, cycle, 8
fround.d f18, f13, dyn
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x19
srliw x15, x19, 24
c.lui x13, 0x15
fli.s f13, 0x1.0p-7
csrrs x15, fflags, x0
fence.i
fnmsub.s f20, f14, f18, f19, dyn
csrrs x13, fflags, x0
fcvt.w.d x16, f15, dyn
csrrs x18, fflags, x0
c.srai x14, 7
fcvt.wu.s x14, f18, rdn
csrrs x13, fflags, x0
xori x13, x13, -1657
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 6(x8)
sub x14, x15, x13
fadd.s f20, f20, f20, dyn
csrrs x15, fflags, x0
sltu x13, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 10(x9)
csrrs x16, fflags, x0
mulhsu x14, x15, x16
fli.d f19, 0x1.0p-15
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup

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