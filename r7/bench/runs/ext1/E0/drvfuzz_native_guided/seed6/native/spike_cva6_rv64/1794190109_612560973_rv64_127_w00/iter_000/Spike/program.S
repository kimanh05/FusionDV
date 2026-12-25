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
li x13, 0xd8949cf29d95e90e
li x14, 0xaab27d666f3d6733
li x15, 0xd883ef29544870d3
li x16, 0xfc4bcbd231ddbb92
li x17, 0xf7f9ead7d22608fc
li x18, 0xa5cb377d1708dc47
li x19, 0xdbafdc0a9c93e78f
li x20, 0xca3d97f968d102c4
li x8, 0x43d109cb531c8e7b
fmv.d.x f13, x8
li x8, 0xd6c93d97ddec83b6
fmv.d.x f14, x8
li x8, 0xd96b53be223e5933
fmv.d.x f15, x8
li x8, 0x8cc08dd93eff74a4
fmv.d.x f16, x8
li x8, 0x3fb0967fee38e81e
fmv.d.x f17, x8
li x8, 0xdcad7d564301d53a
fmv.d.x f18, x8
li x8, 0xce07148a9feaa619
fmv.d.x f19, x8
li x8, 0x1d2e27aacc839300
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x475f639896f978c0
sd x10, 0(x9)
li x10, 0x78d252242c818e60
sd x10, 8(x9)
li x10, 0x8bb135f5feeab863
sd x10, 16(x9)
li x10, 0x676a7328668db2ae
sd x10, 24(x9)
li x10, 0x6116639c2ebae5ad
sd x10, 32(x9)
li x10, 0x4cc093adadd8de38
sd x10, 40(x9)
li x10, 0xefcea00701f65a18
sd x10, 48(x9)
li x10, 0xabad1af7cbfc7603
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
fence.i
fence.i
fmv.w.x f20, x16
csrrs x20, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 5(x11)
fle.d x16, f19, f16
csrrs x17, fflags, x0
fsgnj.d f16, f20, f17
csrrs x15, fflags, x0
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x16, x14, 1350
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919064
c.sw x13, 16(x8)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x17, x19
fsgnj.s f19, f13, f13
csrrs x16, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x15, x17
remu x18, x15, x13
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x17, x17
li x17, 8845977453636400145
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x16, dscratch0, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, -18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f16, f18, f20, f13, dyn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, dyn
csrrs x13, fflags, x0
li x12, 2415919072
c.sw x15, 16(x12)
fmaxm.s f15, f20, f14
csrrs x17, fflags, x0
fsub.s f15, f14, f18, dyn
csrrs x20, fflags, x0
c.add x17, x15
divw x14, x13, x13
divuw x20, x19, x18
li x10, 2415919053
lwu x14, 7(x10)
slli x16, x15, 16
mul x13, x14, x13
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x16
li x2, 2415919048
c.sdsp x16, 16(sp)
mulhu x15, x13, x13
fence.i
froundnx.s f18, f18, rne
csrrs x18, fflags, x0
fsqrt.s f20, f19, rup
csrrs x14, fflags, x0
fence.i
fence.i
xori x15, x19, -66
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x18, x18, 1926
fnmsub.d f14, f20, f16, f17, rtz
csrrs x18, fflags, x0
fltq.s x20, f20, f15
csrrs x18, fflags, x0
fli.s f14, 0.625
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x14, f18, rdn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fmul.d f19, f20, f18, rtz
csrrs x14, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 14(x9)
addw x14, x16, x13
fsgnj.d f14, f13, f15
csrrs x14, fflags, x0
fence.i
c.addw x14, x14
fround.d f20, f17, rmm
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 32
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x18, x20, 17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x20, x20
fcvt.s.lu f19, x13, rup
csrrs x16, fflags, x0
fsub.s f14, f17, f16, dyn
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x14, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sraw x15, x15, x14
fmv.x.d x16, f15
csrrs x19, fflags, x0
fround.d f20, f19, dyn
csrrs x14, fflags, x0
c.and x15, x13
fence.i
fcvt.w.d x14, f18, dyn
csrrs x15, fflags, x0
fcvt.l.s x19, f19, rdn
csrrs x14, fflags, x0
csrrsi x19, dscratch1, 28
fcvt.d.l f20, x18, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 12
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x13, x20
fsgnj.d f13, f16, f16
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 56
fcvt.l.d x17, f13, dyn
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x20, 42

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