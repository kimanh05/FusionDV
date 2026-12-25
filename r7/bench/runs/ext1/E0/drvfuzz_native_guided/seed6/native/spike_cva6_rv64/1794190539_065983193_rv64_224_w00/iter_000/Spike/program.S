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
li x13, 0x473dbdfd10456855
li x14, 0x8c41a3b57c0a3842
li x15, 0xb0e338c3d18e348b
li x16, 0x797fea32a4b0070a
li x17, 0xec7a1a96dfd3baf4
li x18, 0xea55992ec0ddc793
li x19, 0xe2204b26580fc987
li x20, 0xa67709dae655a275
li x8, 0xff553259a0ab4ff8
fmv.d.x f13, x8
li x8, 0x38f52206cf9a20af
fmv.d.x f14, x8
li x8, 0xee3b005f11a2a31e
fmv.d.x f15, x8
li x8, 0xb391b5d57939ad70
fmv.d.x f16, x8
li x8, 0xc6416e570494a423
fmv.d.x f17, x8
li x8, 0x88aa3986c833c8b1
fmv.d.x f18, x8
li x8, 0x7346cc7404eb21f0
fmv.d.x f19, x8
li x8, 0x8b5118c0dad766f7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5d3a2dbb1ab0013
sd x10, 0(x9)
li x10, 0xdba16105592ccbb9
sd x10, 8(x9)
li x10, 0x46143a534c80f409
sd x10, 16(x9)
li x10, 0xfc23a6e5bbb4be03
sd x10, 24(x9)
li x10, 0xd9f6f8b73e71c524
sd x10, 32(x9)
li x10, 0x50f77d8cf13ba5a
sd x10, 40(x9)
li x10, 0x6cd56e1e641c6703
sd x10, 48(x9)
li x10, 0x46e09d09f6f8a337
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.and x13, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rup
csrrs x17, fflags, x0
fmaxm.d f17, f20, f14
csrrs x14, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 7(x10)
c.and x15, x14
fcvt.s.wu f15, x16, dyn
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x20
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 1(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrwi x14, mtval, 24
remw x19, x19, x19
li x9, 2415919043
lh x19, 6(x9)
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x20
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919065
c.lwsp x17, 12(sp)
froundnx.s f18, f20, rtz
csrrs x18, fflags, x0
csrrci x20, instret, 13
fcvt.w.d x19, f19, dyn
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sll x13, x20, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x20, x14, -229
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x16, x20, 1731
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x17, x15
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x13
fmadd.s f13, f13, f14, f14, rmm
csrrs x13, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 2(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1925270386 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 765776911 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.s f13, f16, f16, dyn
csrrs x16, fflags, x0
li x10, 2415919038
lwu x17, 13(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x15
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x13, x13
fcvt.s.wu f16, x16, rup
csrrs x19, fflags, x0
lui x14, 204800
fcvt.lu.d x18, f15, dyn
csrrs x17, fflags, x0
fence.i
c.li x13, -15
c.ebreak
c.lui x15, 0x16
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 5(x8)
mul x14, x18, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 0(x11)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x14, x20, x15
li x11, 2415919066
fld f14, 16(x11)
csrrs x17, fflags, x0
rem x13, x17, x19
fmv.w.x f17, x14
csrrs x20, fflags, x0
fadd.d f19, f19, f19, rne
csrrs x15, fflags, x0
and x15, x19, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sll x20, x14, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x17, x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f14, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f16, 16.0
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x20, x20
csrrwi x18, dscratch1, 28
fence.i
fmadd.d f19, f13, f20, f18, dyn
csrrs x13, fflags, x0
fence.i
c.addi x19, -27
c.lui x14, 0x1b
li x9, 2415919070
lw x15, 14(x9)
c.srai x15, 48
slli x20, x18, 30
li x8, 2415919059
sb x19, 13(x8)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x13, f18, f18
csrrs x17, fflags, x0
fadd.d f15, f18, f17, dyn
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x17, x16
fmsub.d f20, f20, f18, f19, rne
csrrs x18, fflags, x0
fmin.s f20, f16, f16
csrrs x19, fflags, x0
li x2, 2415919062
c.ldsp x19, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x17
li x11, 2415919058
c.lw x14, 4(x11)
c.and x14, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f18, x19
csrrs x17, fflags, x0
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
flt.d x17, f16, f13
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 15(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup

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