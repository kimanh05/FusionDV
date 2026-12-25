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
li x13, 0x8053299cc605f344
li x14, 0x8963a5e6e40bbc73
li x15, 0x87af55837d18465b
li x16, 0x22ee6735a82fdd5d
li x17, 0x73e9b8b7e46e430b
li x18, 0x2c2b5dfbdbe4ae66
li x19, 0xb8d398bda35dde87
li x20, 0xe8cf95a414723f90
li x8, 0x491814f6b15e7b70
fmv.d.x f13, x8
li x8, 0x36da97ab92fcc089
fmv.d.x f14, x8
li x8, 0x385aaeb1736838fa
fmv.d.x f15, x8
li x8, 0x5647861aea0d9d0b
fmv.d.x f16, x8
li x8, 0xe8ba97217f44088f
fmv.d.x f17, x8
li x8, 0x9aabf663ec99fbd6
fmv.d.x f18, x8
li x8, 0x272900ceb57ac6ec
fmv.d.x f19, x8
li x8, 0x43587d7f939e767b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3f31cf84fb3d52d5
sd x10, 0(x9)
li x10, 0x8738bb85cc1ae7cf
sd x10, 8(x9)
li x10, 0xf2bea2b958c8b085
sd x10, 16(x9)
li x10, 0x969ca668806a55fd
sd x10, 24(x9)
li x10, 0x98b87494076c58fd
sd x10, 32(x9)
li x10, 0xa3be750c64ffe10e
sd x10, 40(x9)
li x10, 0xe8c9a41b9b685647
sd x10, 48(x9)
li x10, 0x58b0d436dd55853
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
fmsub.s f20, f17, f19, f17, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x20, 707
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 0(x9)
csrrs x16, fflags, x0
slliw x16, x20, 13
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x15, fflags, x0
div x20, x15, x20
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x15
li x2, 2415919034
c.lwsp x18, 8(sp)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x17, -772
fsub.d f13, f18, f13, dyn
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x13
fcvt.d.s f16, f14
csrrs x19, fflags, x0
fminm.s f17, f13, f19
csrrs x15, fflags, x0
fclass.d x15, f16
csrrs x13, fflags, x0
sltiu x20, x19, 587
fminm.s f20, f14, f14
csrrs x13, fflags, x0
c.subw x15, x15
fsqrt.d f15, f20, rmm
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x14, fflags, x0
c.nop
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x15, rtz
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
and x20, x15, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x18, 0
c.addi x18, 1
fli.s f16, 0.4375
csrrs x20, fflags, x0
rem x14, x19, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f16, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 6(x11)
c.slli x13, 23
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x20, x17
fle.d x14, f13, f13
csrrs x14, fflags, x0
li x2, 2415919042
c.swsp x16, 12(sp)
fle.d x15, f15, f13
csrrs x15, fflags, x0
csrrci x16, dscratch1, 7
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x16, x20, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x17, x14, 48
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775802
csrrs x18, mcause, x18
fence.i
divu x19, x15, x20
fmin.d f18, f14, f18
csrrs x19, fflags, x0
fsgnj.s f19, f13, f20
csrrs x18, fflags, x0
li x11, 2415919065
sw x20, 15(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x16
c.add x17, x13
fcvt.d.l f18, x18, dyn
csrrs x16, fflags, x0
fleq.s x20, f19, f18
csrrs x15, fflags, x0
c.li x20, -2
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, 12
fli.d f16, 16.0
csrrs x20, fflags, x0
fence.i
fmax.s f19, f15, f20
csrrs x15, fflags, x0
fence.i
c.andi x14, 10
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x20, x19, -1350
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 2(x11)
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x17, fflags, x0
fmsub.d f13, f13, f13, f19, dyn
csrrs x19, fflags, x0
csrrsi x20, mcause, 22
fle.d x18, f20, f17
csrrs x15, fflags, x0
fmin.s f19, f20, f20
csrrs x17, fflags, x0
c.mv x15, x14
fcvt.l.s x13, f20, dyn
csrrs x17, fflags, x0
fence.i
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x17
li x13, -4921201831794619976
csrrs x14, dpc, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, dyn
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 185
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f16, f19, f18
csrrs x13, fflags, x0
fence.i
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 16(x9)
csrrs x17, fflags, x0
fdiv.d f14, f19, f13, rdn
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 9(x9)
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand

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