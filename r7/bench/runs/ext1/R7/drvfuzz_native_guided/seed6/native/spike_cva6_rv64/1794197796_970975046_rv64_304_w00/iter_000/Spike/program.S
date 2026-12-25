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
li x13, 0xadf3a382d8803878
li x14, 0xd507c8381337a3dc
li x15, 0x4eb0c6ab4b6eb55b
li x16, 0x47c5bfac80746ca
li x17, 0x211c888ef3332f76
li x18, 0x91896078ccbdd735
li x19, 0x367d80e34c14eaf5
li x20, 0x44f4b267fbe5df0f
li x8, 0xb08764c2a2e0ec87
fmv.d.x f13, x8
li x8, 0xe7dbff594f9c2831
fmv.d.x f14, x8
li x8, 0x190f58a98eb8ea01
fmv.d.x f15, x8
li x8, 0x2fe9c659535c3e1c
fmv.d.x f16, x8
li x8, 0x6b5c867083e65172
fmv.d.x f17, x8
li x8, 0x2662a79645141b7c
fmv.d.x f18, x8
li x8, 0xaa0e3fba52e0a759
fmv.d.x f19, x8
li x8, 0x4109d9a1908c6594
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc4145229550554fd
sd x10, 0(x9)
li x10, 0x4ade958b00893de9
sd x10, 8(x9)
li x10, 0xbd00ab03377d22bc
sd x10, 16(x9)
li x10, 0x26d0f7cc381d2a32
sd x10, 24(x9)
li x10, 0xe10d15288bccf5e9
sd x10, 32(x9)
li x10, 0x486d04442d86c640
sd x10, 40(x9)
li x10, 0x756de1ce6d920e50
sd x10, 48(x9)
li x10, 0xc8a550e55519cc4f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
fmaxm.s f16, f14, f15
csrrs x13, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f16, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 55
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x16, 15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9134653669463985448 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8706041443322609252 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f14, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulh x15, x18, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence w, iw
fence.i
li x19, -5730673953803619097
csrrw x14, cycle, x19
rem x14, x20, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, rtz
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x20
fsub.d f14, f19, f19, dyn
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x14, -1369
fcvt.w.s x16, f15, rtz
csrrs x17, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x15, x20, x17
fmaxm.d f18, f17, f18
csrrs x18, fflags, x0
c.add x16, x13
remw x16, x19, x20
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 2(x10)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x18, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 5(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x13, x18, x18
fmin.s f13, f20, f16
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f15, f17, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919039
ld x18, 10(x10)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 7(x12)
csrrs x15, fflags, x0
mulh x20, x18, x15
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x15
fsub.s f16, f20, f13, dyn
csrrs x18, fflags, x0
c.addw x15, x14
fmaxm.d f15, f13, f19
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2873153552 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1744485399 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1878506131 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2180593333 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f18, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x14, f18, f19
csrrs x20, fflags, x0
flt.d x17, f20, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f15, f17, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 16
c.mv x15, x19
fmadd.s f18, f18, f20, f16, rne
csrrs x13, fflags, x0
fmv.w.x f20, x19
csrrs x19, fflags, x0
li x12, 2415919065
c.lw x14, 12(x12)
mulhu x18, x18, x19
sllw x13, x17, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x13, x16, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srli x14, 20
fmadd.d f15, f13, f13, f17, rne
csrrs x17, fflags, x0
c.nop
li x17, 86
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x17
li x14, -987845970325493070
csrrs x13, mtval, x14
fcvt.d.s f19, f14
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, -17
li x19, 0 # SDModel boundary_value: integer boundary operand
or x13, x19, x14
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x18
fsgnjx.s f17, f16, f16
csrrs x13, fflags, x0
fround.d f18, f17, rne
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x20, x13, 7
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
fmv.d.x f18, x15
csrrs x20, fflags, x0
fence.i
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x13, x15
li x2, 2415919032
c.lwsp x20, 4(sp)
lui x20, 884736
li x12, 2415919055
sh x13, 0(x12)
fle.d x18, f18, f14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x16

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