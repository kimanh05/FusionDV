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
li x13, 0xc41cd945cb76490a
li x14, 0x30b1352ce3d9a88e
li x15, 0xe02d76fe8678ae5a
li x16, 0x218eeb5b0d3cce3e
li x17, 0xb1c2e9917cee90
li x18, 0x7c481e33fcd65a3c
li x19, 0x92e3e0e0c4382ca
li x20, 0xe811f52adf075410
li x8, 0x18d6f89e2ce618db
fmv.d.x f13, x8
li x8, 0x4bf876eb7a50df26
fmv.d.x f14, x8
li x8, 0xfdd22e87e16da264
fmv.d.x f15, x8
li x8, 0x2a48e1865c29ebd4
fmv.d.x f16, x8
li x8, 0xec10f64b8b37d4fd
fmv.d.x f17, x8
li x8, 0xa4af34368e38b400
fmv.d.x f18, x8
li x8, 0x69a66479e6d0bfc3
fmv.d.x f19, x8
li x8, 0xb6580384aeb5618a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbb8079478c2cd236
sd x10, 0(x9)
li x10, 0x1d8a0d058af6793
sd x10, 8(x9)
li x10, 0x1426980684b77705
sd x10, 16(x9)
li x10, 0xec73f5d0d972383f
sd x10, 24(x9)
li x10, 0x515d4cd19edd2d7d
sd x10, 32(x9)
li x10, 0x50e7390097fd1535
sd x10, 40(x9)
li x10, 0x2bccff9c392c4775
sd x10, 48(x9)
li x10, 0x800d3d2f57b4e0b1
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
fleq.d x13, f17, f14
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rdn
csrrs x18, fflags, x0
fdiv.d f18, f19, f19, dyn
csrrs x17, fflags, x0
fleq.s x18, f14, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 0(x12)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.s f13, f18, f14
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x13, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x20, x20
add x17, x19, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x14, x17
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
divw x17, x17, x16
mulhu x19, x15, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x20, x17
c.or x14, x13
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 9(x12)
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x19
sraiw x20, x16, 13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x2, 2415919065
c.ldsp x15, 16(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 0(x10)
mulh x19, x15, x19
fltq.d x14, f15, f13
csrrs x16, fflags, x0
fmv.w.x f13, x14
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.xor x15, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x17, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x19, x13, x15
li x20, -2073323296832981800
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x16, dpc, x20
fsgnj.s f13, f19, f18
csrrs x13, fflags, x0
c.xor x15, x14
feq.s x17, f16, f20
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x16
divw x13, x14, x14
fminm.d f14, f19, f19
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x15, x19, x13
fence.i
fcvt.s.l f14, x18, rne
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f19, f18, f19, dyn
csrrs x14, fflags, x0
fmadd.s f15, f19, f17, f19, rup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x19
fmin.d f20, f19, f18
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x14, x13, x13
fence iw, r
li x8, 2415919054
c.sw x13, 16(x8)
feq.s x20, f18, f15
csrrs x18, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, rtz
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
srlw x20, x13, x20
sltiu x13, x20, -1969
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f15, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x14, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fli.d f18, 1.5
csrrs x17, fflags, x0
sraiw x16, x19, 3
fnmsub.d f20, f19, f19, f17, rup
csrrs x20, fflags, x0
csrrsi x16, mcause, 13
sltu x17, x13, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 3
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x13, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rtz
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.d f16, f14, f15
csrrs x15, fflags, x0
srai x15, x17, 2
c.subw x15, x13
fnmadd.d f19, f17, f14, f15, dyn
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrsi x14, cycle, 17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x17
fcvt.w.s x17, f17, rup
csrrs x19, fflags, x0
li x15, 21
csrrs x20, fflags, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0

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