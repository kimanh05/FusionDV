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
li x13, 0xe3f061eff26c0447
li x14, 0xa0ce6b4e7543ccdd
li x15, 0xee6ce703afd7c0bb
li x16, 0x209d1029a2672544
li x17, 0xa3a0b7c9f4cd9da7
li x18, 0xcc80d9ceb22e9da9
li x19, 0x4cb8f9405b9380eb
li x20, 0x141be2adc40ced70
li x8, 0x77ae6db1fc02f041
fmv.d.x f13, x8
li x8, 0x2e484c6ad057c5c0
fmv.d.x f14, x8
li x8, 0xb74f51f7729c66cf
fmv.d.x f15, x8
li x8, 0xa5ce3f8db0719a58
fmv.d.x f16, x8
li x8, 0x4d88efd06d81019f
fmv.d.x f17, x8
li x8, 0x97a464c69be28cc3
fmv.d.x f18, x8
li x8, 0x9905ea34993b0082
fmv.d.x f19, x8
li x8, 0x57e37009201e90c8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x77d92ce58ae2ba45
sd x10, 0(x9)
li x10, 0xd1c218ec1a5776aa
sd x10, 8(x9)
li x10, 0xbb3b7d69e3ba545a
sd x10, 16(x9)
li x10, 0x9f32952710c010eb
sd x10, 24(x9)
li x10, 0x6a9204fe96e6ffa5
sd x10, 32(x9)
li x10, 0x729008276e234921
sd x10, 40(x9)
li x10, 0x8c5a66799f353564
sd x10, 48(x9)
li x10, 0xd69ef6ea79b2cfe3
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
sllw x16, x20, x13
li x8, 2415919068
fsd f16, 6(x8)
csrrs x18, fflags, x0
li x10, 2415919060
sd x14, 10(x10)
csrrci x18, mtval, 3
fmul.s f13, f15, f18, rtz
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f17, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi16sp sp, 16
fmadd.s f20, f19, f18, f13, rmm
csrrs x19, fflags, x0
remw x18, x19, x17
li x12, 2415919042
sb x18, 0(x12)
li x12, 2415919056
sd x13, 0(x12)
li x2, 2415919033
c.sdsp x14, 16(sp)
fleq.d x13, f19, f16
csrrs x20, fflags, x0
fence.i
csrrci x14, dscratch0, 6
fcvt.d.wu f18, x18
csrrs x17, fflags, x0
srliw x16, x17, 16
remw x14, x14, x17
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x13
fmax.d f13, f17, f19
csrrs x13, fflags, x0
c.andi x13, 27
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f18, f20, f14, f14, rmm
csrrs x14, fflags, x0
fence.i
fminm.s f14, f20, f20
csrrs x18, fflags, x0
remuw x19, x17, x20
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x8)
fleq.s x17, f15, f16
csrrs x16, fflags, x0
fmv.x.w x14, f13
csrrs x15, fflags, x0
fmv.x.w x18, f17
csrrs x17, fflags, x0
remw x15, x15, x20
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x15
fcvt.d.l f18, x17, rne
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1107309844
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x17, dcsr, x15
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x16
csrrs x20, fflags, x0
slliw x19, x19, 5
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f16, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x16, x19, x15
c.ebreak
fnmsub.d f18, f16, f14, f19, rmm
csrrs x15, fflags, x0
addi x13, x18, 1174
c.ebreak
csrrsi x15, cycle, 22
lui x14, 241664
li x11, 2415919052
c.lw x14, 12(x11)
srliw x18, x20, 8
srai x13, x16, 5
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 15(x11)
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, -21
fence.i
fli.s f16, 0.5
csrrs x15, fflags, x0
c.lui x15, 0x1c
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 23
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x14, rdn
csrrs x20, fflags, x0
c.addi x19, 31
fdiv.s f16, f18, f20, rup
csrrs x19, fflags, x0
c.ebreak
div x16, x20, x20
fltq.d x16, f13, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919054
lh x17, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x14, x13
fmin.s f13, f19, f18
csrrs x13, fflags, x0
remuw x18, x13, x17
mulhu x19, x17, x19
fround.d f15, f13, dyn
csrrs x13, fflags, x0
fltq.d x15, f16, f15
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x10)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 30
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.s x15, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x13, x15
c.addi x14, -28
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x16
fence.i
fence.i
fsgnj.s f16, f18, f16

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