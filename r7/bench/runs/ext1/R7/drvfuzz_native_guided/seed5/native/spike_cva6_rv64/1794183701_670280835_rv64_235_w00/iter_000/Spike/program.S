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
li x13, 0xb2795834ec59b2d6
li x14, 0xffea3ae2521b0713
li x15, 0x323bc06d6c8db9cd
li x16, 0xb45bf9a29e022671
li x17, 0xd7118635ec1de794
li x18, 0x47a626170c818af2
li x19, 0x73d8752e84034c4e
li x20, 0x3d3bc23135397b84
li x8, 0x2f1c3c156e902b9e
fmv.d.x f13, x8
li x8, 0x5db7a6354e46273b
fmv.d.x f14, x8
li x8, 0xfd6aa60bc1612125
fmv.d.x f15, x8
li x8, 0x9ee9536335117bd0
fmv.d.x f16, x8
li x8, 0xb2c1d3564ff89516
fmv.d.x f17, x8
li x8, 0x132b1a2f20a88816
fmv.d.x f18, x8
li x8, 0x39ffcdd16690fb8f
fmv.d.x f19, x8
li x8, 0x30c0b0f1a84f64ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x467cc2ef1766ef03
sd x10, 0(x9)
li x10, 0x4ab98684ac6b348f
sd x10, 8(x9)
li x10, 0xe374a7f601d20c73
sd x10, 16(x9)
li x10, 0x329a39b96bd8d698
sd x10, 24(x9)
li x10, 0x2fafab6483308624
sd x10, 32(x9)
li x10, 0xfa6fe47eb8d60657
sd x10, 40(x9)
li x10, 0x3f2b203b32ba62c
sd x10, 48(x9)
li x10, 0x94d25e12e4bc58eb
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
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, rdn
csrrs x16, fflags, x0
fcvt.d.w f15, x13
csrrs x13, fflags, x0
mulw x15, x14, x16
fence.i
fli.s f17, 0.4375
csrrs x13, fflags, x0
fmin.d f14, f17, f17
csrrs x14, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x14, x18
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x17
li x2, 2415919032
c.sdsp x19, 16(sp)
fence.i
feq.d x20, f17, f15
csrrs x13, fflags, x0
feq.s x17, f19, f20
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f16, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.w.x f18, x13
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x17, x20, x16
li x8, 2415919063
fsw f14, 1(x8)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f18, f19, f13
csrrs x18, fflags, x0
sraiw x16, x18, 7
li x12, 2415919065
lw x19, 15(x12)
fmaxm.d f15, f17, f17
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x19, x14
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, rmm
csrrs x20, fflags, x0
fmax.s f16, f18, f18
csrrs x14, fflags, x0
c.lui x15, 0xfffe5
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 9(x11)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, dyn
csrrs x17, fflags, x0
fdiv.d f19, f16, f14, rdn
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 13(x8)
li x12, 2415919035
c.sd x14, 8(x12)
c.andi x15, -32
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x16, x20, x15
li x2, 2415919063
c.lwsp x20, 12(sp)
fdiv.s f15, f16, f17, dyn
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x13
divu x17, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x18
li x19, -7985059302513503391
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x15, time, x19
remuw x17, x17, x20
c.li x18, 17
c.nop
fmax.d f14, f15, f19
csrrs x13, fflags, x0
fli.d f14, 32768.0
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x18, -2336161900407253037
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, mscratch, x18
c.li x17, 24
li x10, 2415919038
lhu x15, 5(x10)
fmin.d f13, f19, f19
csrrs x14, fflags, x0
c.nop
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x18, x13, -569
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x16, dscratch1, 23
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
or x18, x19, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.wu.d x19, f13, dyn
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x10)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x19
div x19, x14, x14
fmv.x.w x18, f15
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x14, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fence ow, o
fadd.s f14, f16, f17, dyn
csrrs x14, fflags, x0
li x13, -9223372036854775802
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, mcause, x13
c.mv x16, x17
fmin.s f20, f18, f13
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, 17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, 20
c.andi x15, -29
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 8(x12)
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x17
fmv.x.d x17, f17
csrrs x14, fflags, x0
csrrci x15, time, 18
lui x14, 528384
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3969018313 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.d x16, f15, rup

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