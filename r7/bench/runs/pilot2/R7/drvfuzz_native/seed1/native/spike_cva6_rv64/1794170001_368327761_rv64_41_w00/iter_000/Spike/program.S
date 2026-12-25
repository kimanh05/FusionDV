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
li x13, 0x1b43c41872b2b040
li x14, 0x73413f79787fc673
li x15, 0xe7f497b0c1fb9a9d
li x16, 0xa234cf60fabcff95
li x17, 0xe992fb743301b21c
li x18, 0xf86a5ba9453f5e7e
li x19, 0x676d1e590f65431
li x20, 0x74d45eac9c63df9c
li x8, 0x10dfaadb7cf824b7
fmv.d.x f13, x8
li x8, 0x236baec139c30f3
fmv.d.x f14, x8
li x8, 0x860aab01b68e44b3
fmv.d.x f15, x8
li x8, 0x5680b08f3b49104
fmv.d.x f16, x8
li x8, 0x3b48ac319c2dea3b
fmv.d.x f17, x8
li x8, 0xe3d629b782ae4508
fmv.d.x f18, x8
li x8, 0x8c9a9db2cbcc1524
fmv.d.x f19, x8
li x8, 0x380b786a06d75db2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf19141a507ccc4e4
sd x10, 0(x9)
li x10, 0x49ad238f929367e8
sd x10, 8(x9)
li x10, 0x6ec01689467981e0
sd x10, 16(x9)
li x10, 0x98db28967129ccad
sd x10, 24(x9)
li x10, 0xf1e2ee9a48c2cd6d
sd x10, 32(x9)
li x10, 0x54c445989f7fde3
sd x10, 40(x9)
li x10, 0x6fd28956dfedb51c
sd x10, 48(x9)
li x10, 0x2d39af684fba09d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 25
feq.s x13, f15, f15
csrrs x13, fflags, x0
fminm.d f17, f19, f13
csrrs x16, fflags, x0
fdiv.s f17, f17, f17, rup
csrrs x19, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 14(x10)
csrrs x15, fflags, x0
fnmadd.s f17, f19, f14, f17, dyn
csrrs x20, fflags, x0
fcvt.s.l f18, x14, rne
csrrs x13, fflags, x0
fsqrt.s f17, f13, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x19, x14, x15
fmadd.d f18, f13, f15, f18, rdn
csrrs x20, fflags, x0
c.or x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
mulh x16, x17, x15
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x15
li x12, 2415919054
c.sd x13, 8(x12)
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, rdn
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x16
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 14(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x19, 16
c.li x13, 9
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1149170165 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1345040114 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fadd.s f14, f18, f18, rtz
csrrs x16, fflags, x0
fdiv.d f18, f19, f13, rmm
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x18, x15
fli.s f15, 256.0
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -28
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 5(x11)
c.add x16, x14
addi x17, x15, 263
li x20, 1107374040
csrrw x19, dcsr, x20
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 7(x10)
csrrwi x20, dscratch1, 15
remuw x13, x13, x13
fsub.d f14, f20, f16, rtz
csrrs x17, fflags, x0
fence.i
fsgnjn.s f18, f20, f16
csrrs x17, fflags, x0
csrrwi x17, instret, 26
csrrci x18, mtval, 22
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x19, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x14, x15, 1692
fnmsub.d f17, f18, f18, f18, dyn
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, rmm
csrrs x19, fflags, x0
fcvt.wu.d x16, f16, rne
csrrs x13, fflags, x0
li x2, 2415919036
c.swsp x13, 0(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x15, fflags, x0
li x9, 2415919047
c.ld x15, 8(x9)
fence.i
fli.s f14, 0x1.0p-8
csrrs x15, fflags, x0
fleq.d x19, f16, f20
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x16, x20, x16
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x19, x20
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x14, x13
fminm.s f19, f15, f20
csrrs x13, fflags, x0
remu x16, x16, x17
rem x16, x15, x18
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 13(x10)
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x16
li x10, 2415919063
fld f19, 9(x10)
csrrs x17, fflags, x0
mulhsu x14, x19, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x17, x13, x16
fence.i
li x13, 2268409303873779059
csrrw x14, dscratch0, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x2, 2415919045
c.swsp x18, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x16, x14
fence.i
fleq.d x15, f15, f15
csrrs x20, fflags, x0
fcvt.s.d f20, f18, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.l.s x16, f17, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
feq.s x15, f13, f19
csrrs x19, fflags, x0
add x15, x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
xori x18, x17, 1895
c.nop
fence.i
fence.i
fnmsub.s f16, f16, f18, f17, rdn
csrrs x20, fflags, x0
li x8, 2415919052
ld x13, 5(x8)
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x19
mulw x17, x18, x17
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
fcvt.l.d x20, f14, rmm
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x15, x20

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