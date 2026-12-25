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
li x13, 0x7903e202d6f26a6a
li x14, 0x54e44894656f82f0
li x15, 0x8973b57d40710d13
li x16, 0x884f60d7e361aefb
li x17, 0x69a86f2d35065fd3
li x18, 0x4f437f2bd72b0af2
li x19, 0x7a2b6fef011c5a0a
li x20, 0x8a4dc28ca7e62cbe
li x8, 0x8875fd9a349cb5c5
fmv.d.x f13, x8
li x8, 0x2cbf259bb09a4289
fmv.d.x f14, x8
li x8, 0x45f596104b49aa97
fmv.d.x f15, x8
li x8, 0xbc1d50ca8e41e113
fmv.d.x f16, x8
li x8, 0x8d21dbdbdcc52f26
fmv.d.x f17, x8
li x8, 0xf1380596a4ed2dfd
fmv.d.x f18, x8
li x8, 0x51e4bc62450c0bed
fmv.d.x f19, x8
li x8, 0x96486a248f9ff143
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x997b93568a0a6916
sd x10, 0(x9)
li x10, 0xc8f1a030bdd79f43
sd x10, 8(x9)
li x10, 0xa47c502e6d55df71
sd x10, 16(x9)
li x10, 0x2804a6142cc7c04a
sd x10, 24(x9)
li x10, 0x88f5000620db89e5
sd x10, 32(x9)
li x10, 0xcdc0c5dcca6c7de
sd x10, 40(x9)
li x10, 0xd624ddc7ee7bab3
sd x10, 48(x9)
li x10, 0x4a58045ef04e9f03
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fcvt.s.l f20, x20, rne
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x13, x19, 12
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x16, x15
fence.i
divu x18, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2415919036
c.ldsp x13, 0(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 52
fcvt.d.wu f16, x18
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f13, f14, f17
csrrs x15, fflags, x0
fence.i
slt x19, x16, x19
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 16(x12)
feq.d x18, f17, f20
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x11, 2415919035
lbu x17, 14(x11)
remu x16, x15, x17
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 11(x12)
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x19, x18
c.addi16sp sp, 16
fcvt.d.lu f18, x13, rtz
csrrs x14, fflags, x0
li x2, 2415919071
c.ldsp x18, 16(sp)
c.srli x14, 26
flt.s x20, f15, f20
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x17, f19, f16
csrrs x19, fflags, x0
fence.i
csrrsi x17, dcsr, 20
c.slli x15, 49
slti x14, x14, 895
mul x18, x19, x20
li x9, 2415919069
ld x17, 14(x9)
fence.i
fmin.d f19, f16, f15
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f13, x15, rmm
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x14, x14, 628
fsqrt.d f18, f13, dyn
csrrs x14, fflags, x0
fence.i
divu x13, x20, x16
fcvt.l.d x18, f18, rdn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x17, mscratch, 18
fcvt.lu.s x17, f13, rup
csrrs x13, fflags, x0
c.mv x13, x18
fleq.s x20, f20, f18
csrrs x16, fflags, x0
fadd.d f16, f19, f16, rne
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x13, x15
fence.i
li x2, 2415919044
c.sdsp x19, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
rem x20, x19, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x13, fflags, x0
c.add x18, x16
fdiv.s f16, f17, f13, rdn
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x19, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x20, fflags, x0
mulh x19, x14, x18
srai x18, x18, 7
srli x16, x14, 8
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x14, x16
csrrwi x19, dscratch0, 23
remu x17, x20, x13
c.subw x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x13, f18, f14
csrrs x15, fflags, x0
fli.d f15, 0.625
csrrs x19, fflags, x0
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x19, 1
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x17, 3
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x17, frm, x17
slti x18, x16, 1242
fcvt.wu.s x17, f15, rne
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 11(x8)
feq.d x13, f19, f19
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x19, x14, x14
li x13, 0 # SDModel boundary_value: integer boundary operand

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