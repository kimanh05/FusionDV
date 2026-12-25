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
li x13, 0xa36fc5a042432fa8
li x14, 0xad7d2c3f676ee607
li x15, 0xdfca36c2e2bc5e2f
li x16, 0xc6ab5dc9e365be81
li x17, 0x8b40754b7c69d934
li x18, 0xa293ef22633d446c
li x19, 0x93acd0882b5c887a
li x20, 0xd0340f209f333649
li x8, 0x73fe09b0a82d4031
fmv.d.x f13, x8
li x8, 0x67b364ae00a28d81
fmv.d.x f14, x8
li x8, 0xe021d24b6881d004
fmv.d.x f15, x8
li x8, 0x865612383a171c55
fmv.d.x f16, x8
li x8, 0x7a77a5e4b76305aa
fmv.d.x f17, x8
li x8, 0x9b507854acca56cc
fmv.d.x f18, x8
li x8, 0xdf1e6ad9091200a2
fmv.d.x f19, x8
li x8, 0xc50a0213427a7b04
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf109162eb4df549
sd x10, 0(x9)
li x10, 0x52cb30bbb240dbdd
sd x10, 8(x9)
li x10, 0xf92aed45a05c3654
sd x10, 16(x9)
li x10, 0xd3916b63d702ec67
sd x10, 24(x9)
li x10, 0x65b37f789d9734e6
sd x10, 32(x9)
li x10, 0xbc0f5a716dc2c469
sd x10, 40(x9)
li x10, 0xb069bf33eaa45437
sd x10, 48(x9)
li x10, 0x617153ce7b8a0b4b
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
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addi x18, -22
fsub.d f13, f17, f17, rdn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x19, x20
froundnx.d f20, f18, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919047
sb x13, 6(x10)
fltq.s x15, f16, f17
csrrs x19, fflags, x0
c.li x18, -26
fmul.d f16, f20, f19, dyn
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x20, x19
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 3(x10)
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f16, f14, f17, f15, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f16, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.wu f14, x17
csrrs x17, fflags, x0
c.subw x13, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
divuw x16, x17, x18
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x19
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 9(x10)
fltq.d x15, f19, f16
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 15
fence.i
fence.i
fdiv.d f19, f18, f14, rtz
csrrs x20, fflags, x0
fadd.d f15, f16, f20, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence iw, iorw
fmul.s f15, f16, f20, dyn
csrrs x14, fflags, x0
mulhu x14, x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x16, x13
c.sub x13, x13
mul x13, x19, x14
li x2, 2415919033
c.ldsp x17, 16(sp)
fence.i
fmv.x.d x20, f17
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f17, f13, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x13, x13, x16
c.subw x14, x13
li x8, 2415919039
c.sd x13, 0(x8)
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
remuw x17, x20, x18
csrrsi x14, fcsr, 26
fcvt.l.s x20, f14, rtz
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x16, x20
csrrsi x16, instret, 24
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 6
mulhu x14, x17, x13
fence.i
fdiv.s f14, f20, f15, rmm
csrrs x14, fflags, x0
fmsub.s f14, f17, f13, f19, rne
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 4(x9)
remu x18, x16, x17
c.sub x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x17, x19, x14
fence.i
li x14, 4560237750374302314
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval2, x14
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x19, dscratch0, 11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1911146531 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4284224360 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919050
c.sw x14, 12(x12)
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032
sd x20, 2(x11)
c.srli x14, 8
li x11, 2415919038
fsd f18, 1(x11)
csrrs x20, fflags, x0
c.nop
c.li x14, -28
fmaxm.s f17, f13, f20
csrrs x15, fflags, x0
fdiv.s f13, f14, f17, rdn
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 15(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
and x20, x20, x14
fmin.d f14, f13, f13
csrrs x16, fflags, x0
fround.s f20, f18, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f15, f14, f13
csrrs x19, fflags, x0
mulh x18, x18, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 8
slli x13, x14, 36
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x18, x20, 674
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f14, f16, f16
csrrs x19, fflags, x0
sltu x15, x16, x16
fsqrt.d f13, f13, dyn
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x15
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 15(x10)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup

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