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
li x13, 0x7fd0eba121209663
li x14, 0xa8f44a6b08f8100
li x15, 0xf935195dc2f62a20
li x16, 0x763283214316fd3d
li x17, 0xfb5c7c71dfe85ce8
li x18, 0x97df1259668aba99
li x19, 0xf0573aaa726cc82e
li x20, 0x61ec6492cd2f57d7
li x8, 0x5e4e643a4acabc18
fmv.d.x f13, x8
li x8, 0xf970ca6d5ed17e42
fmv.d.x f14, x8
li x8, 0x95c8fe6f472c5c06
fmv.d.x f15, x8
li x8, 0xed80ef39a8a59f63
fmv.d.x f16, x8
li x8, 0x8caac6f526cf3e8c
fmv.d.x f17, x8
li x8, 0x603d8c1cf7f2e882
fmv.d.x f18, x8
li x8, 0x643f750153fcc090
fmv.d.x f19, x8
li x8, 0x80453f4f9a70e5c2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe7ff62d8ce3bde5a
sd x10, 0(x9)
li x10, 0xfd1dcce11e802c9f
sd x10, 8(x9)
li x10, 0x548ddd6d0cd1a9e1
sd x10, 16(x9)
li x10, 0x6937ef44fdca9bce
sd x10, 24(x9)
li x10, 0x232285267b4bba97
sd x10, 32(x9)
li x10, 0x17010c47514935b4
sd x10, 40(x9)
li x10, 0x5ea2cbc011c67d25
sd x10, 48(x9)
li x10, 0x1d64406c9bb7103b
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
li x8, 2415919056
c.sw x15, 4(x8)
mulhu x18, x15, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
fcvt.s.lu f16, x14, rtz
csrrs x20, fflags, x0
fadd.s f20, f16, f14, dyn
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x17, x13
mul x20, x19, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rdn
csrrs x19, fflags, x0
remuw x19, x19, x20
fmin.s f15, f16, f14
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
fsub.s f19, f20, f14, rdn
csrrs x13, fflags, x0
fence.i
mulw x13, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x17, f19, f16
csrrs x20, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 48
addw x15, x19, x13
li x11, 2415919039
lwu x15, 10(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x15, 35
lui x18, 663552
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
and x19, x13, x17
or x17, x13, x16
fmsub.d f16, f16, f17, f20, dyn
csrrs x16, fflags, x0
slt x18, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x16
flt.s x14, f15, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919036
c.lw x14, 16(x9)
li x20, 4311051361527621960
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch0, x20
fence.i
fmul.d f20, f17, f15, rne
csrrs x16, fflags, x0
fcvt.d.wu f16, x18
csrrs x14, fflags, x0
fcvt.s.l f20, x14, dyn
csrrs x15, fflags, x0
fcvt.s.l f14, x18, rmm
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f13, 0x1.0p-3
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x20, x16, x16
fence.i
fcvt.s.d f13, f20, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
subw x18, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x18, x20
remu x14, x20, x15
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x16
li x12, 2415919043
sb x13, 15(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f17, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 2(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2121226981190446757 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5612175613079112049 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.s f15, f15, f16, f16, dyn
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x13, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 12
fence.i
fleq.d x20, f15, f18
csrrs x13, fflags, x0
fmin.d f16, f16, f19
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 15(x9)
csrrs x14, fflags, x0
fmv.w.x f14, x16
csrrs x16, fflags, x0
li x10, 2415919053
c.sd x15, 16(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x13, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
c.addi16sp sp, 16
fadd.s f16, f16, f17, rdn
csrrs x13, fflags, x0
divw x17, x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x16, x19, -164
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulw x13, x19, x16
mulh x17, x17, x13
c.andi x15, -15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x16, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fcvt.l.d x18, f16, rtz
csrrs x14, fflags, x0
xor x15, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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