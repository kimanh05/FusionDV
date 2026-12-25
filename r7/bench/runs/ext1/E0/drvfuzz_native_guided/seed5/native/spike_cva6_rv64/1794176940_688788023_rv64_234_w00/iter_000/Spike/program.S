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
li x13, 0xa95107465154e74
li x14, 0x8e75ddfcaf2ae6b
li x15, 0x37436b56896c4f17
li x16, 0x39c3a7b0872bbd60
li x17, 0xe14f2b2187c80899
li x18, 0x9fcd3e6999d6c963
li x19, 0xa8f2dbdd0f5f98ce
li x20, 0xc15c039e4dce646a
li x8, 0xd4a549b2ff9211e9
fmv.d.x f13, x8
li x8, 0xbcbd00e2a31a8dea
fmv.d.x f14, x8
li x8, 0x83c485b48da0b115
fmv.d.x f15, x8
li x8, 0x7ef7e19d28705838
fmv.d.x f16, x8
li x8, 0xb57184150844ce40
fmv.d.x f17, x8
li x8, 0x854faba5887f0667
fmv.d.x f18, x8
li x8, 0x881a42ac8207fb52
fmv.d.x f19, x8
li x8, 0x78de0d0933e9253c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9427479568db4dd6
sd x10, 0(x9)
li x10, 0x28c68dcb1429799a
sd x10, 8(x9)
li x10, 0x87957e2708eaf875
sd x10, 16(x9)
li x10, 0x7bc5cd1d1f010cc3
sd x10, 24(x9)
li x10, 0xeaedb5b0ba79a0e4
sd x10, 32(x9)
li x10, 0xf513ae712573fedc
sd x10, 40(x9)
li x10, 0x5bd74d20eb718e2b
sd x10, 48(x9)
li x10, 0xc8c2e3beadb2c31b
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
c.ebreak
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 6(x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f17, f15, f20
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.l.d x19, f20, rup
csrrs x15, fflags, x0
srli x13, x17, 31
li x9, 2415919066
c.sw x15, 12(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, 493
fmsub.d f17, f15, f20, f17, rup
csrrs x19, fflags, x0
div x16, x20, x15
addw x13, x16, x14
feq.s x15, f14, f17
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x17
fleq.s x15, f18, f18
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 14(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x14, x14
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, -3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -7407793875856632256 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -6984744093413313080 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x16, x20
fence.i
fsgnj.d f18, f13, f19
csrrs x20, fflags, x0
fadd.s f15, f13, f14, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x14
fence.tso
li x2, 2415919059
c.swsp x15, 0(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x19, x17, x17
li x12, 2415919053
sd x15, 10(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
fence.i
slliw x13, x19, 3
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fmul.s f17, f19, f18, dyn
csrrs x14, fflags, x0
sll x17, x14, x19
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 13(x10)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919039
fsw f13, 5(x12)
csrrs x20, fflags, x0
li x9, 2415919045
flw f20, 8(x9)
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, dyn
csrrs x20, fflags, x0
mulh x16, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.srai x15, 54
fminm.d f13, f20, f18
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x13, x20
fcvt.wu.d x18, f16, rup
csrrs x14, fflags, x0
li x10, 2415919049
flw f20, 13(x10)
csrrs x17, fflags, x0
fltq.d x18, f17, f19
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x13, x15
c.sub x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fcvt.d.wu f16, x19
csrrs x18, fflags, x0
slt x17, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fence ir, io
divw x16, x20, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x16, x15, -1101
fmaxm.s f19, f14, f18
csrrs x19, fflags, x0
csrrsi x13, mtval2, 11
mulh x15, x13, x19
fmax.d f19, f18, f14
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x15, f20
csrrs x18, fflags, x0
mulw x17, x13, x15
fence.i
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
fence.i
mul x15, x17, x17
fence.i
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 16(x10)
c.addi x13, 4
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f20, f16, f14, f19, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x15, 0xffff8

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