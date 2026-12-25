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
li x13, 0xc8626027bcdd1095
li x14, 0xa4976b220c14aba8
li x15, 0x57e5e4a123e37ff9
li x16, 0x5efa488979d3032c
li x17, 0xbed911749ac6b4b3
li x18, 0xe550d4d4620c86af
li x19, 0xe0a8cd717a1b5bdf
li x20, 0xe5d5751dd839861b
li x8, 0x36083cd5ea0e679a
fmv.d.x f13, x8
li x8, 0xd39059d25c2b0122
fmv.d.x f14, x8
li x8, 0x7a986d92a06d035d
fmv.d.x f15, x8
li x8, 0x9768764e5fbce81d
fmv.d.x f16, x8
li x8, 0xb2cb861645d77ee7
fmv.d.x f17, x8
li x8, 0x7c64d7860bda28c3
fmv.d.x f18, x8
li x8, 0xcc4e2aff40cea3d9
fmv.d.x f19, x8
li x8, 0x6cb76ea8c884d199
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7cb223bc52c1a6de
sd x10, 0(x9)
li x10, 0xaadb267c2e441d97
sd x10, 8(x9)
li x10, 0x8e6a0f4c5af71364
sd x10, 16(x9)
li x10, 0x3c108e0aa5288b70
sd x10, 24(x9)
li x10, 0x7ea7b284c12cdf17
sd x10, 32(x9)
li x10, 0x9460f7dab0c90aa
sd x10, 40(x9)
li x10, 0x6dc70b2144a10d85
sd x10, 48(x9)
li x10, 0x2d29f76123e26ed1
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
li x9, 2415919056
c.lw x13, 0(x9)
c.addi16sp sp, 16
fsgnjn.d f19, f14, f17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x10, 2415919049
lhu x14, 2(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.s f18, f15, f15
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 0(x9)
fmadd.d f16, f14, f15, f15, rdn
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fcvt.w.d x18, f17, rup
csrrs x17, fflags, x0
rem x16, x14, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x20, x19
fmul.d f17, f16, f14, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x16, x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x13
c.ebreak
remuw x16, x15, x15
li x19, 4
csrrs x16, frm, x19
fmv.x.w x19, f14
csrrs x17, fflags, x0
fence.i
fadd.s f13, f18, f16, rne
csrrs x13, fflags, x0
fnmadd.d f20, f20, f15, f15, rmm
csrrs x16, fflags, x0
fmsub.d f20, f19, f18, f17, rdn
csrrs x13, fflags, x0
c.lui x15, 0x1f
c.ebreak
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rne
csrrs x13, fflags, x0
li x17, 525779539537188835
csrrs x14, cycle, x17
slti x19, x13, 562
mulh x19, x19, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rdn
csrrs x14, fflags, x0
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x16, x14
fadd.s f15, f17, f16, rne
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x17
fence.i
li x20, 6479647443486062407
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval, x20
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x14, x17, 804
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f16, f19, f18, f18, rmm
csrrs x20, fflags, x0
c.addi x18, -24
fcvt.w.d x20, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919033
flw f13, 16(x9)
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x17, x15, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x17, -1837
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x10, 2415919065
c.sw x13, 12(x10)
fcvt.w.s x15, f18, rne
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x14, x15, -1531
fmul.s f14, f18, f20, rne
csrrs x13, fflags, x0
fsgnj.s f13, f14, f17
csrrs x13, fflags, x0
c.andi x13, 29
li x8, 2415919068
lwu x16, 8(x8)
mulw x17, x19, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x19
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x18, x18, x13
fence.i
flt.d x15, f17, f13
csrrs x18, fflags, x0
fence.i
fround.d f13, f15, rtz
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 16(x10)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x16, 43
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
fence.i
fminm.s f17, f14, f13
csrrs x14, fflags, x0
c.slli x19, 1
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x15
c.nop
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x19
c.srli x13, 3
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3236951114 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2397156481 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
srl x15, x16, x15
sltu x17, x15, x19
c.li x17, -4
li x15, 101
csrrs x13, fcsr, x15
fleq.d x17, f14, f20
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup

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