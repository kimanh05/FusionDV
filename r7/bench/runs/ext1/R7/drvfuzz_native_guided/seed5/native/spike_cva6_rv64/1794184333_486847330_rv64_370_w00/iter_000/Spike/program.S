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
li x13, 0x12a63c7919b2ff91
li x14, 0x51935c64c67c3a46
li x15, 0x1b7475791341f41e
li x16, 0xdb77b3bf32e42217
li x17, 0x25aad734d10819f7
li x18, 0x5b4e9e33ea4621dc
li x19, 0x34ec5e70974e3a4d
li x20, 0xc8509fdc43379af0
li x8, 0xa3d9c217555ec205
fmv.d.x f13, x8
li x8, 0x481b358e8f2c9405
fmv.d.x f14, x8
li x8, 0x960cefbbfdacf4b8
fmv.d.x f15, x8
li x8, 0xb43646a426b570d4
fmv.d.x f16, x8
li x8, 0x8c2f27127bdf02a2
fmv.d.x f17, x8
li x8, 0xb5908dc540c198e4
fmv.d.x f18, x8
li x8, 0xce2a44ff642bcc7
fmv.d.x f19, x8
li x8, 0x9fd0f5b2546edda2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb25a6bae447b4722
sd x10, 0(x9)
li x10, 0x7b0fc222ae4e1766
sd x10, 8(x9)
li x10, 0xbc11dbb4a1972f85
sd x10, 16(x9)
li x10, 0x35a20a94555fe98b
sd x10, 24(x9)
li x10, 0x553138c2970c55ff
sd x10, 32(x9)
li x10, 0x10cdfdab6d2cb5a8
sd x10, 40(x9)
li x10, 0x82a4666f71f786e2
sd x10, 48(x9)
li x10, 0x1b77592d8ccd8880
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
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x20, x16, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.s x14, f14, f14
csrrs x13, fflags, x0
fadd.s f14, f16, f13, rup
csrrs x18, fflags, x0
csrrci x15, mtval2, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f13, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919072
lh x17, 12(x8)
fence.i
divw x14, x16, x19
rem x18, x13, x14
fcvt.l.d x20, f15, dyn
csrrs x18, fflags, x0
fnmsub.d f20, f20, f20, f15, rup
csrrs x19, fflags, x0
csrrwi x18, dcsr, 4
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srai x18, x14, 63
slliw x16, x15, 0
li x9, 2415919038
c.sd x13, 8(x9)
fcvtmod.w.d x19, f20, rtz
csrrs x17, fflags, x0
fleq.s x13, f16, f17
csrrs x18, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 45
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 8(x9)
csrrs x14, fflags, x0
fleq.s x15, f15, f16
csrrs x14, fflags, x0
xor x13, x14, x16
li x17, 8716044293897770104
li x17, 1 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, -1388
fsgnj.s f13, f19, f17
csrrs x13, fflags, x0
fnmsub.d f13, f19, f17, f17, rup
csrrs x19, fflags, x0
fcvt.lu.d x20, f16, rdn
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.lui x20, 0xfffe9
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x16
fnmsub.d f17, f13, f15, f15, rne
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 885936748 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1351349789 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x20, x16, x15
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 7(x10)
li x10, 2415919062
c.sw x15, 4(x10)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 16(x10)
csrrs x18, fflags, x0
remuw x18, x13, x13
csrrsi x15, dpc, 26
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x19, x13
fcvtmod.w.d x17, f16, rtz
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x16, x13, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
divu x13, x18, x14
fmv.x.d x13, f18
csrrs x16, fflags, x0
divu x16, x18, x20
fence.i
fence.i
fmax.d f15, f16, f13
csrrs x20, fflags, x0
li x2, 2415919056
c.ldsp x20, 8(sp)
fence.i
fminm.d f19, f15, f19
csrrs x20, fflags, x0
rem x16, x19, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, dyn
csrrs x18, fflags, x0
sltiu x14, x18, -475
fmul.d f15, f20, f19, rne
csrrs x15, fflags, x0
fence r, irw
c.mv x16, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rtz
csrrs x19, fflags, x0
mul x14, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
fcvt.d.lu f18, x15, rdn
csrrs x19, fflags, x0
fli.d f14, 0.75
csrrs x17, fflags, x0
fcvt.s.l f14, x17, rdn
csrrs x14, fflags, x0
c.addw x13, x15
mulw x16, x18, x19
fence o, iow
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x15
fence.i
fence.i
fcvt.s.w f15, x18, rmm
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 49
lui x16, 368640
c.xor x15, x13
fli.s f13, 0.4375
csrrs x19, fflags, x0
c.add x13, x14
fcvt.wu.d x18, f13, dyn
csrrs x19, fflags, x0
c.lui x19, 0xffffd
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 2(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x16
fence.i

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