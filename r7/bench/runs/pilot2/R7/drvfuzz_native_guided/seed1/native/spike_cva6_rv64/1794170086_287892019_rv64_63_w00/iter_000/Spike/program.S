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
li x13, 0x89a4b68a3457705f
li x14, 0xc79f4d3bc93bac94
li x15, 0x85b69aaffc6fc483
li x16, 0x26b2e523f7b3c19f
li x17, 0x4d80f95d7ee5d411
li x18, 0xb1ba73e3402da380
li x19, 0xd3b28a13d26fb2c0
li x20, 0x7b62cfc37acb8554
li x8, 0x8906ce1d014dd125
fmv.d.x f13, x8
li x8, 0xe2f401795590d08a
fmv.d.x f14, x8
li x8, 0x4123de95a833f2c3
fmv.d.x f15, x8
li x8, 0x1ef53f73f264de8b
fmv.d.x f16, x8
li x8, 0x9ff2b1acdfeaaf8b
fmv.d.x f17, x8
li x8, 0x5d84313ed1b43f2a
fmv.d.x f18, x8
li x8, 0xfa67f48995bd9bbb
fmv.d.x f19, x8
li x8, 0x53b41139044154ee
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3511e4a0ba604d67
sd x10, 0(x9)
li x10, 0x578f82da81c8cb97
sd x10, 8(x9)
li x10, 0x9b0d87a183e50461
sd x10, 16(x9)
li x10, 0xa4f8e38ac8ea11b6
sd x10, 24(x9)
li x10, 0x998262e025639c7b
sd x10, 32(x9)
li x10, 0x4beebe8ffe5f6d2c
sd x10, 40(x9)
li x10, 0x85b0e136f8778131
sd x10, 48(x9)
li x10, 0x4047ceca2b1411fe
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.li x15, 1
li x12, 2415919053
sd x16, 11(x12)
rem x14, x19, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x18
remuw x19, x17, x13
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x18, fflags, x0
fadd.d f15, f16, f16, rne
csrrs x16, fflags, x0
fmadd.s f13, f17, f15, f15, dyn
csrrs x19, fflags, x0
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 10(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x15, f15, f14
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x15
fle.d x13, f14, f18
csrrs x20, fflags, x0
c.mv x18, x13
feq.s x13, f13, f14
csrrs x18, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 11(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x14
fli.d f20, 0.625
csrrs x14, fflags, x0
fround.s f17, f17, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 423416714 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 691737893 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x15, x15, x16
li x10, 2415919037
c.ld x15, 16(x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x2, 2415919064
c.swsp x14, 12(sp)
li x10, 2415919041
sh x20, 16(x10)
fence.i
fcvt.s.wu f14, x14, rne
csrrs x18, fflags, x0
fcvt.s.d f20, f15, dyn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x20, x20
fence.i
fleq.s x19, f13, f20
csrrs x14, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 16(x10)
csrrs x19, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x15, x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x13
sltu x18, x20, x19
fence.i
fcvt.lu.d x14, f14, dyn
csrrs x14, fflags, x0
c.or x15, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
fsub.d f19, f14, f20, dyn
csrrs x17, fflags, x0
fcvt.d.lu f13, x16, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6021203537323802405
csrrs x15, dscratch1, x15
fcvt.d.s f13, f17
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 5(x12)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 2(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, dyn
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x20, x18, 1682
fli.d f20, 32768.0
csrrs x16, fflags, x0
c.xor x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x13, -377
li x14, -7839833962370739234
csrrs x15, mtval, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.d f14, f18, f18
csrrs x13, fflags, x0
li x12, 2415919044
c.lw x15, 12(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3033402972 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
sraw x18, x19, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, dyn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x15, x20, x16
ori x14, x13, 1479
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rmm
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
srlw x13, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0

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