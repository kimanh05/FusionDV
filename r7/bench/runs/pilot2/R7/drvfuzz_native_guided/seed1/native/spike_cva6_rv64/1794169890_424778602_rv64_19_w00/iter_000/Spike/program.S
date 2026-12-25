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
li x13, 0x72be2094c52e7fd2
li x14, 0xd96f66a08562c7a6
li x15, 0x1f4766a7966513fd
li x16, 0x1562451157d48988
li x17, 0x8f3932f9a6951723
li x18, 0xd75f4b5b1d4b0eca
li x19, 0x68a99906fab70ed
li x20, 0xeb150f4cdeed49c
li x8, 0xa98c1965cd153d56
fmv.d.x f13, x8
li x8, 0x12c071746ebf62b3
fmv.d.x f14, x8
li x8, 0x79abccbb7425b253
fmv.d.x f15, x8
li x8, 0xa084af588b8c82bf
fmv.d.x f16, x8
li x8, 0xae26efe8a031f6a1
fmv.d.x f17, x8
li x8, 0x657d04b97f203ca4
fmv.d.x f18, x8
li x8, 0x796122b2d83c975d
fmv.d.x f19, x8
li x8, 0x1127f05d9afc05af
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcbbc451388320027
sd x10, 0(x9)
li x10, 0xc767c5d8cf9bce4c
sd x10, 8(x9)
li x10, 0x85db64a16038b046
sd x10, 16(x9)
li x10, 0xc5259702300da2e6
sd x10, 24(x9)
li x10, 0x65a5691cad9c348
sd x10, 32(x9)
li x10, 0x70e149ef855b0de5
sd x10, 40(x9)
li x10, 0xc5c5dc175db20003
sd x10, 48(x9)
li x10, 0xb2371d7c1e77d6b1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919044
lwu x19, 12(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 60
fmadd.d f17, f13, f16, f20, rmm
csrrs x20, fflags, x0
fsqrt.s f14, f15, rtz
csrrs x18, fflags, x0
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
divw x16, x16, x20
fcvt.lu.d x19, f18, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srliw x17, x16, 15
fence.i
fsqrt.s f13, f13, rne
csrrs x16, fflags, x0
li x2, 2415919041
c.sdsp x19, 8(sp)
li x9, 2415919047
fsw f18, 8(x9)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 1(x8)
csrrs x14, fflags, x0
sraw x14, x18, x20
fmin.d f13, f16, f16
csrrs x20, fflags, x0
addiw x19, x15, -2039
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fcvt.d.l f16, x13, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi16sp sp, 16
sra x18, x20, x16
c.addi x16, 31
c.add x13, x15
fli.d f14, 128.0
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x15, x18, x20
fmin.s f19, f19, f19
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 626354567084727631 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.d f15, f18, dyn
csrrs x13, fflags, x0
fence.i
feq.s x14, f17, f19
csrrs x15, fflags, x0
fdiv.d f15, f13, f20, dyn
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x20, x13, 153
li x11, 2415919070
c.sd x14, 0(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x13, x15
feq.s x19, f20, f15
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mul x13, x15, x17
csrrsi x17, instret, 29
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x16, x17, x17
slt x15, x19, x16
c.ebreak
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 20
c.srai x14, 33
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f17, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f17, 0x1.0p-3
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1737369085 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2789669859 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x13
rem x16, x14, x17
fence.i
xor x20, x18, x18
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7684649788585702723 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1516175894631564529 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
mulhu x13, x18, x14
fence.i
mulhu x20, x20, x18
li x8, 2415919070
fsd f13, 9(x8)
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7913446098702670050 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -870224094108880855 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 737221743137629616
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x16, mtval, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 36
remu x20, x15, x16
fence.i
fence.i
li x2, 2415919057
c.ldsp x14, 8(sp)
li x12, 2415919071
fsd f20, 2(x12)
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
fcvt.w.s x13, f14, rne
csrrs x19, fflags, x0
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x19
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919038
lw x13, 14(x12)
fdiv.s f16, f15, f15, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
slli x15, x16, 2
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 9(x8)
fcvt.w.d x16, f15, rtz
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