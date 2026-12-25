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
li x13, 0x5c7c03070fa9ed1b
li x14, 0x33c3e88ebed3d9ee
li x15, 0x819b8f4f17221bb0
li x16, 0x9dd472bfdda41c7b
li x17, 0xc9c38767388d7219
li x18, 0x4bd459dfd6f294e7
li x19, 0xd81336503f0498e
li x20, 0x8b54de3caf72a414
li x8, 0x6ac2321cbc148a8d
fmv.d.x f13, x8
li x8, 0x3414da9eca4c1c23
fmv.d.x f14, x8
li x8, 0xb90f46a968769574
fmv.d.x f15, x8
li x8, 0x33ae9625482c0262
fmv.d.x f16, x8
li x8, 0xe51ef3cdafb89dcf
fmv.d.x f17, x8
li x8, 0xa1bbe083e20e7753
fmv.d.x f18, x8
li x8, 0xa0203a0178f4fa3f
fmv.d.x f19, x8
li x8, 0x9d5d0539639abc6f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdcc842542044a421
sd x10, 0(x9)
li x10, 0x66095e2a0ef31fb9
sd x10, 8(x9)
li x10, 0x2cf48e6f785c8195
sd x10, 16(x9)
li x10, 0xc28dee08c6085f6d
sd x10, 24(x9)
li x10, 0x1a79dfc7f507d712
sd x10, 32(x9)
li x10, 0x42e84bbe056c394e
sd x10, 40(x9)
li x10, 0xf36a72ed98be2179
sd x10, 48(x9)
li x10, 0xc8e1a137bfc4917a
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
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.s x13, f15, dyn
csrrs x14, fflags, x0
fence.i
fence.i
fsgnjn.d f20, f18, f18
csrrs x17, fflags, x0
fmv.x.w x13, f18
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x19, f14, f13
csrrs x20, fflags, x0
c.subw x13, x14
fmul.d f14, f16, f16, rtz
csrrs x15, fflags, x0
divu x16, x19, x17
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x20
fence.i
xori x20, x19, 54
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x15, -443
fmin.s f16, f20, f14
csrrs x18, fflags, x0
slliw x19, x16, 7
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x12)
c.and x14, x14
c.addiw x19, -21
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x15, f13, f13
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x20, fflags, x0
c.xor x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x14, 7
c.li x17, -26
fmadd.s f16, f13, f13, f20, rdn
csrrs x17, fflags, x0
fcvt.s.d f17, f17, rmm
csrrs x18, fflags, x0
fence.i
li x2, 2415919062
c.sdsp x13, 8(sp)
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
feq.d x20, f14, f14
csrrs x19, fflags, x0
slli x18, x19, 55
fnmsub.s f17, f19, f17, f13, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4797747497860929396 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4220944934903254698 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919042
c.sd x13, 16(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
fround.s f13, f17, dyn
csrrs x18, fflags, x0
li x12, 2415919054
flw f13, 14(x12)
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x19
fleq.d x13, f14, f16
csrrs x13, fflags, x0
srli x17, x16, 19
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x16
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 12(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x19, dyn
csrrs x15, fflags, x0
fsgnjx.d f13, f18, f19
csrrs x19, fflags, x0
li x12, 2415919032
lbu x20, 2(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x13, x20
mulhsu x16, x14, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x19
csrrs x17, fflags, x0
srl x14, x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f13, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x18, x14
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 4(x12)
csrrs x20, fflags, x0
fmin.d f20, f14, f13
csrrs x17, fflags, x0
fmaxm.d f20, f14, f14
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x17, x18, x20
li x8, 2415919066
flw f19, 4(x8)
csrrs x20, fflags, x0
c.lui x20, 0x1c
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f15, f13, f16
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x17
fcvt.s.lu f13, x13, rdn
csrrs x19, fflags, x0
fmadd.d f16, f14, f20, f13, rtz
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
and x19, x13, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x15
fmv.x.w x20, f13
csrrs x17, fflags, x0
feq.s x15, f17, f19
csrrs x16, fflags, x0
csrrwi x20, dscratch0, 23
li x11, 2415919056
sh x15, 8(x11)
divw x19, x17, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x17, x17
c.subw x14, x15
li x9, 2415919041
c.lw x14, 8(x9)
sltiu x17, x14, -61
fence.i
csrrci x19, dscratch1, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x14, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x18, -9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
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