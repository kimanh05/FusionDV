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
li x13, 0xe5270a1da4686e56
li x14, 0x377ab3118d89cc8e
li x15, 0x4d85163e1cc49226
li x16, 0x8450330323106fdf
li x17, 0x4f7c3c18c5dbbf5e
li x18, 0xcba593c85dd57ca4
li x19, 0x2a086794d472bdaf
li x20, 0xabaaf3c80026d9d9
li x8, 0x3bc1f4a70bffbc7b
fmv.d.x f13, x8
li x8, 0x3f6c0d12460c9531
fmv.d.x f14, x8
li x8, 0xfbda34a0ffe4980a
fmv.d.x f15, x8
li x8, 0x6f347b4a649c2cf1
fmv.d.x f16, x8
li x8, 0x13d8a1b7563c5bc6
fmv.d.x f17, x8
li x8, 0x6b43fc173c3429a9
fmv.d.x f18, x8
li x8, 0x4a8bfb03f5d7666e
fmv.d.x f19, x8
li x8, 0xe2c658d8ba694232
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b7c334fbee58907
sd x10, 0(x9)
li x10, 0x18edef5ede5d3a11
sd x10, 8(x9)
li x10, 0x63867f4479d0b238
sd x10, 16(x9)
li x10, 0x1b0c1ce378d3c272
sd x10, 24(x9)
li x10, 0x1350bd0b356e4cc3
sd x10, 32(x9)
li x10, 0x79496a5dd6d4b5be
sd x10, 40(x9)
li x10, 0x3216cc24b17300d9
sd x10, 48(x9)
li x10, 0x57171f7c9df2a2c1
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
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f18, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
c.lui x18, 0x1a
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x14, -683
fcvt.s.wu f20, x18, rne
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x20, x15, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x14, x15, x19
fence.i
mul x20, x14, x15
fnmsub.s f16, f19, f13, f20, rne
csrrs x19, fflags, x0
fle.s x17, f15, f19
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2415919062
fsd f15, 7(x8)
csrrs x13, fflags, x0
fmv.x.d x15, f13
csrrs x20, fflags, x0
li x11, 2415919068
lb x20, 8(x11)
c.li x15, -10
fence.i
feq.d x16, f19, f19
csrrs x17, fflags, x0
csrrsi x20, instret, 31
srli x19, x20, 3
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x20, f20, f15
csrrs x17, fflags, x0
c.addiw x17, 15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, -25
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x15
fmax.d f13, f17, f18
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 4(sp)
csrrsi x20, mcause, 11
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x13, x15
fdiv.s f14, f18, f13, dyn
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, -25
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x20
fence.i
feq.d x18, f19, f19
csrrs x15, fflags, x0
mul x13, x17, x13
fcvt.d.w f19, x19
csrrs x18, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 3(x9)
fclass.s x15, f16
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919062
c.lwsp x13, 8(sp)
li x18, 57
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, fcsr, x18
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 5(x8)
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x17, x18
rem x19, x19, x14
fcvt.wu.s x17, f18, dyn
csrrs x15, fflags, x0
fcvt.lu.s x18, f15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x14
fmaxm.d f17, f15, f20
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x16
fleq.s x20, f17, f18
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f19, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x20, x19, -814
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919042
c.sdsp x15, 0(sp)
fnmadd.d f13, f16, f20, f14, rmm
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, rmm
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x18, 30
mulw x20, x20, x14
li x17, 6925439022504494024
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch0, x17
li x10, 2415919051
fsw f16, 15(x10)
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x19, fflags, x0
fcvtmod.w.d x14, f18, rtz
csrrs x20, fflags, x0
li x2, 2415919070
c.lwsp x19, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup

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