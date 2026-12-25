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
li x13, 0x168e1fa68ddfd5c4
li x14, 0x40d81ce09090ac25
li x15, 0xc1ca05c4ded38b69
li x16, 0x87d2bde5bed8717b
li x17, 0xb8942fde316a7716
li x18, 0xd06b21c0cb5e546a
li x19, 0xb807f6d35272b764
li x20, 0x419d8fd1915ead33
li x8, 0xfad66cae7be98bea
fmv.d.x f13, x8
li x8, 0xb7040afd3c67779b
fmv.d.x f14, x8
li x8, 0xdef2367ee618445c
fmv.d.x f15, x8
li x8, 0xbb7ce7f6f1a2ded7
fmv.d.x f16, x8
li x8, 0x88f0a007e8bc926b
fmv.d.x f17, x8
li x8, 0xf8b952008ce43c97
fmv.d.x f18, x8
li x8, 0x63481aeef9aff69
fmv.d.x f19, x8
li x8, 0x1ee67ee637585e53
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x50a09b68738c89db
sd x10, 0(x9)
li x10, 0xc373ee78b91da0c9
sd x10, 8(x9)
li x10, 0xe9e9e09b57bcd757
sd x10, 16(x9)
li x10, 0x5046aa3e2f9290c7
sd x10, 24(x9)
li x10, 0x99d6cd43c349783
sd x10, 32(x9)
li x10, 0xbc74ec694854f4e6
sd x10, 40(x9)
li x10, 0x30f3cbedc6702314
sd x10, 48(x9)
li x10, 0x1411c0a4d02301c0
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
mulw x18, x18, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 12
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x20, 43
addw x16, x14, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x19, fflags, x0
csrrwi x17, dscratch0, 22
fcvt.l.d x13, f13, rtz
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x14
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 6(x11)
li x11, 2415919048
c.sw x15, 12(x11)
fsub.d f19, f16, f17, rmm
csrrs x13, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
sraw x15, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, rne
csrrs x19, fflags, x0
fence.i
fleq.s x18, f20, f14
csrrs x14, fflags, x0
li x15, 522184566613332205
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x13, mscratch, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x20, x14, 25
mulh x16, x13, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x18
fle.s x15, f17, f17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -1440
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 14(x10)
c.addiw x17, 12
fence.i
li x15, -8150406538011798028
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval, x15
flt.s x15, f13, f18
csrrs x16, fflags, x0
fsub.d f18, f20, f20, dyn
csrrs x14, fflags, x0
fdiv.d f19, f19, f18, rdn
csrrs x19, fflags, x0
fence.i
c.addw x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fcvtmod.w.d x19, f16, rtz
csrrs x19, fflags, x0
fcvt.d.s f20, f20
csrrs x16, fflags, x0
mul x20, x14, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x16, x13, x19
li x8, 2415919069
lw x16, 8(x8)
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
fsgnjx.d f19, f20, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f17, f13, f18
csrrs x17, fflags, x0
mul x13, x17, x18
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
fcvt.s.l f15, x17, rdn
csrrs x20, fflags, x0
fence.i
mul x17, x19, x20
c.li x19, 28
mulh x16, x15, x14
slliw x15, x19, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 1
fltq.s x17, f14, f17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f19, f13, f14
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x15, x17
mulhu x13, x13, x16
li x2, 2415919072
c.ldsp x20, 0(sp)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rne
csrrs x19, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 13(x8)
fle.d x20, f19, f15
csrrs x13, fflags, x0
remw x17, x13, x17
fmaxm.d f17, f13, f15
csrrs x16, fflags, x0
fence.i
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x14, x17, x15
li x10, 2415919047
c.ld x14, 16(x10)
c.lui x16, 0xffffc
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x20, dpc, 21
fmadd.d f17, f15, f17, f15, rtz
csrrs x14, fflags, x0
fleq.s x20, f16, f15
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x15, x15, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3196082602 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4012945574 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
fsub.d f20, f13, f13, dyn
csrrs x20, fflags, x0
li x12, 2415919040
c.ld x15, 8(x12)
fmul.s f14, f16, f15, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjx.d f15, f13, f13
csrrs x18, fflags, x0
fcvt.s.l f17, x19, rmm
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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