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
li x13, 0xfe916154335aa520
li x14, 0x626affc378834ffe
li x15, 0x2ab56ae296f24a77
li x16, 0x2d8c6dfeca343b89
li x17, 0x263c7dcce1f23273
li x18, 0x1f20513332cce4c6
li x19, 0x5996c16fd619a1b7
li x20, 0x1729b800c4e9b081
li x8, 0xaff49c71f70f595
fmv.d.x f13, x8
li x8, 0x1b3593bafe956ca5
fmv.d.x f14, x8
li x8, 0x1eb8aa83ab5c6c9
fmv.d.x f15, x8
li x8, 0x3559744a3fac7897
fmv.d.x f16, x8
li x8, 0x1e29df97c009bd3c
fmv.d.x f17, x8
li x8, 0x134f822a097e63bc
fmv.d.x f18, x8
li x8, 0x4a9ac5b4d14fffaf
fmv.d.x f19, x8
li x8, 0xa376a9b3dc86fee1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x494992baae783482
sd x10, 0(x9)
li x10, 0x8ad45cfa2f7437a9
sd x10, 8(x9)
li x10, 0xe09c835892d14d4a
sd x10, 16(x9)
li x10, 0xde0275b8c0be3ebe
sd x10, 24(x9)
li x10, 0xc022856b1b696eae
sd x10, 32(x9)
li x10, 0xf5685a46e4dc7b6a
sd x10, 40(x9)
li x10, 0x55df922d6e0e4c17
sd x10, 48(x9)
li x10, 0x6975039f15f90232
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
c.slli x14, 11
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x17
li x9, 2415919070
c.lw x14, 0(x9)
fltq.s x15, f19, f16
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x14, x16, x13
fcvt.d.w f16, x13
csrrs x18, fflags, x0
c.slli x16, 40
slt x18, x13, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -7
c.ebreak
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x10)
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x20, x18
fence.i
fmv.w.x f15, x18
csrrs x14, fflags, x0
fence.i
fcvt.d.s f19, f18
csrrs x20, fflags, x0
c.nop
fminm.s f15, f15, f19
csrrs x19, fflags, x0
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x15, x16
li x10, 2415919068
flw f16, 10(x10)
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, -17
c.srli x14, 42
c.srai x15, 53
fmv.x.d x14, f19
csrrs x13, fflags, x0
fcvtmod.w.d x14, f14, rtz
csrrs x16, fflags, x0
fsgnj.s f14, f16, f13
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, dyn
csrrs x14, fflags, x0
fence.i
c.ebreak
fminm.s f17, f17, f14
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x17, x17, 712
lui x16, 1040384
sub x15, x17, x15
li x19, -7385000784820206885
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval2, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x13, f20, f14
csrrs x17, fflags, x0
fcvt.lu.d x19, f15, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919071
flw f14, 0(x9)
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x15
fdiv.s f18, f13, f14, rne
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x20
fmul.d f16, f13, f20, rup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x17, dyn
csrrs x14, fflags, x0
li x20, 5280258655392768048
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrw x17, dpc, x20
remw x17, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x20, x15, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x16, x20
fence.i
li x11, 2415919040
c.sd x15, 0(x11)
fmsub.s f16, f15, f15, f19, rtz
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x17, x16
fsgnj.s f17, f16, f17
csrrs x18, fflags, x0
fsgnjn.d f13, f20, f20
csrrs x17, fflags, x0
fsgnjn.d f15, f17, f20
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x18, 446464
addi x19, x17, -1951
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 336426062 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1917388178 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f14, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f19, f17, f16
csrrs x18, fflags, x0
fence.i
fsgnjn.s f18, f14, f17
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x15, -59
fence.tso
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x15, 180224
c.li x15, -8
li x11, 2415919057
c.ld x13, 0(x11)
mulhu x16, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x17, f14, f20
csrrs x17, fflags, x0
li x2, 2415919040
c.sdsp x14, 16(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x17, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 5(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x13, x17, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x20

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