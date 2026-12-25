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
li x13, 0x51738c6ee5e1727d
li x14, 0x60edb89a8f0aa96e
li x15, 0xe259d22840e44a06
li x16, 0xaa12af4a9683de54
li x17, 0x37d85fc155ed3b38
li x18, 0x12bf760ade244326
li x19, 0xe813d0fd3bc3528c
li x20, 0xe798b25ed6bb9c3
li x8, 0xadb9cec5a449816
fmv.d.x f13, x8
li x8, 0xc4258184ca1c5654
fmv.d.x f14, x8
li x8, 0xd7a5a03861d17a1e
fmv.d.x f15, x8
li x8, 0x163ec93b4604c397
fmv.d.x f16, x8
li x8, 0x5b097534a008c514
fmv.d.x f17, x8
li x8, 0xdb21700d9a2c3869
fmv.d.x f18, x8
li x8, 0x6e6862e03d62571d
fmv.d.x f19, x8
li x8, 0x802bd8bf7cdcee8f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x54fcbf2111a4f307
sd x10, 0(x9)
li x10, 0xb31c356ee250a752
sd x10, 8(x9)
li x10, 0x3631054f44954250
sd x10, 16(x9)
li x10, 0x2aae403a8edb12ca
sd x10, 24(x9)
li x10, 0xc4aa0402a34ed802
sd x10, 32(x9)
li x10, 0xd4d0ff55c1e53aed
sd x10, 40(x9)
li x10, 0x29ddcee4c5d96430
sd x10, 48(x9)
li x10, 0xf9d16061cc3c0cb3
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
fltq.d x18, f17, f17
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x17, x16
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 12(x11)
fence.i
fclass.d x15, f20
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3664992781 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1061854177 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fnmsub.d f15, f16, f14, f17, dyn
csrrs x18, fflags, x0
fleq.d x15, f20, f14
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x11)
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 14(x9)
fnmsub.s f18, f18, f17, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f17, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x14
csrrs x20, fflags, x0
remuw x14, x14, x14
fence.i
fround.s f17, f14, rne
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
remuw x15, x18, x13
fminm.d f18, f13, f13
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 45
sub x16, x17, x17
fence iow, w
fadd.s f18, f18, f13, rtz
csrrs x14, fflags, x0
li x2, 2415919053
c.lwsp x20, 8(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x19, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, rmm
csrrs x20, fflags, x0
c.nop
csrrci x13, fcsr, 25
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x16
remw x13, x20, x15
li x11, 2415919041
c.sw x14, 16(x11)
li x17, 1107865224
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, dcsr, x17
c.add x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2220254042 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1142133895 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x19, x18, x18
fcvt.wu.d x19, f17, rne
csrrs x15, fflags, x0
remuw x13, x15, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919045
c.lw x14, 4(x9)
fcvt.s.l f16, x18, dyn
csrrs x19, fflags, x0
li x8, 2415919070
fsw f18, 15(x8)
csrrs x16, fflags, x0
c.srli x13, 11
li x10, 2415919063
c.sd x14, 8(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fence.i
fnmadd.s f18, f17, f19, f15, rne
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 8(x12)
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slt x14, x18, x13
fmadd.d f15, f15, f18, f14, rmm
csrrs x17, fflags, x0
fence.i
li x12, 2415919037
fld f16, 6(x12)
csrrs x17, fflags, x0
froundnx.d f14, f16, rup
csrrs x14, fflags, x0
c.srai x15, 53
fround.s f13, f13, rtz
csrrs x17, fflags, x0
slti x19, x17, 724
c.subw x13, x13
fsgnjn.d f17, f18, f13
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x14, x20, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -5
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 18
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x15, x16
fli.d f20, 1.25
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x20
ori x19, x17, 1194
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
sllw x17, x14, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x17, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, 297
fltq.s x19, f19, f18
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 34
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x14
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)
fcvt.wu.d x16, f18, rtz
csrrs x14, fflags, x0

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