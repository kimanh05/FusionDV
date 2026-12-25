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
li x13, 0xb426d66e1f7563e2
li x14, 0x20fb731b0b4e77d8
li x15, 0x2dbb22c077834a71
li x16, 0x7abdcc1dfdc37a9
li x17, 0x6574f2788c6a78e6
li x18, 0x632639f4eb713bb6
li x19, 0x3dfc06fb6698f569
li x20, 0x6d9f58f5b94b802e
li x8, 0x76c28e8fed16c4e5
fmv.d.x f13, x8
li x8, 0x672fb3fad4fe72f0
fmv.d.x f14, x8
li x8, 0x77dda666c1347a27
fmv.d.x f15, x8
li x8, 0xf10f227aa5af41b6
fmv.d.x f16, x8
li x8, 0xaaffd780ec34036c
fmv.d.x f17, x8
li x8, 0xb052eab7c2cfe051
fmv.d.x f18, x8
li x8, 0x5dc2dbadde1824b8
fmv.d.x f19, x8
li x8, 0xde4e02b414e462ab
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9217e0a0f1d4920
sd x10, 0(x9)
li x10, 0xb1b48f05420d19e0
sd x10, 8(x9)
li x10, 0x28b45f1c1da99fba
sd x10, 16(x9)
li x10, 0x74e71e29ca52c0a8
sd x10, 24(x9)
li x10, 0x11c63ce12f6f7349
sd x10, 32(x9)
li x10, 0xef1bc706439357d0
sd x10, 40(x9)
li x10, 0x15e1129bd0d733b8
sd x10, 48(x9)
li x10, 0xf224ebda0afc4841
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
fence.i
c.li x16, 23
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrci x15, fflags, 11
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, dyn
csrrs x17, fflags, x0
flt.s x15, f19, f16
csrrs x17, fflags, x0
fmaxm.s f19, f14, f14
csrrs x16, fflags, x0
fence.i
li x11, 2415919035
sb x13, 4(x11)
li x12, 2415919047
c.lw x15, 4(x12)
fsqrt.d f20, f19, rne
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
froundnx.d f19, f18, rup
csrrs x18, fflags, x0
fence.i
fcvt.s.lu f19, x15, rmm
csrrs x20, fflags, x0
fcvt.d.s f18, f17
csrrs x18, fflags, x0
fence.i
fsgnjn.s f19, f15, f20
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.d x14, f20, f13
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919056
sw x19, 15(x10)
li x11, 2415919045
lw x13, 4(x11)
divuw x18, x18, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 5
fence io, ior
c.xor x13, x13
c.addw x14, x14
fcvt.d.lu f18, x17, rdn
csrrs x19, fflags, x0
c.subw x13, x15
fence.i
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x15, x20
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x14, x13
mul x13, x16, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x17
c.subw x15, x13
fcvt.wu.s x14, f19, rmm
csrrs x13, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 12(x9)
fdiv.d f18, f15, f17, rdn
csrrs x13, fflags, x0
fltq.d x20, f17, f16
csrrs x18, fflags, x0
srliw x18, x19, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f15, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919061
lh x20, 6(x8)
li x12, 2415919044
lbu x20, 10(x12)
fdiv.d f20, f15, f15, rdn
csrrs x20, fflags, x0
fcvt.wu.d x19, f20, rmm
csrrs x18, fflags, x0
froundnx.s f16, f16, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919063
sh x13, 7(x9)
li x8, 2415919059
fld f18, 11(x8)
csrrs x15, fflags, x0
remu x16, x20, x19
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x20
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x17, x20
li x8, 2415919057
fld f17, 8(x8)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.l f19, x20, rne
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x11)
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x15
csrrwi x14, dpc, 16
flt.s x18, f16, f20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fclass.s x18, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x14, f17
csrrs x13, fflags, x0
csrrci x20, fcsr, 15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 22
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
subw x16, x19, x20
li x2, 2415919057
c.sdsp x15, 16(sp)
c.srai x14, 27
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x17, -1572
froundnx.d f20, f20, rmm
csrrs x19, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 14(x9)
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rdn
csrrs x14, fflags, x0
fleq.d x15, f19, f14
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fence.i
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 7
remw x20, x15, x17
mulhsu x13, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, rmm # Post data-sensitive cleanup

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