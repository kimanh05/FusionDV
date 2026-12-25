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
li x13, 0x467ab617adc6f28c
li x14, 0x383eb35b27d19331
li x15, 0x9401820d07c4c527
li x16, 0x71d0a7162e45358b
li x17, 0x4bd3594068e4ec23
li x18, 0x581907768f85c7b3
li x19, 0x29da0de87a3b8bd9
li x20, 0xd448593d44a19955
li x8, 0xffdb1cbc9645b4a5
fmv.d.x f13, x8
li x8, 0x90edd89878d8e3c9
fmv.d.x f14, x8
li x8, 0x28eb2def2123850b
fmv.d.x f15, x8
li x8, 0x599004e7f3189b9a
fmv.d.x f16, x8
li x8, 0xa437dbbcf0fcc4d1
fmv.d.x f17, x8
li x8, 0x6a7d798d60a630c7
fmv.d.x f18, x8
li x8, 0x8da0044890bd7db8
fmv.d.x f19, x8
li x8, 0x58deec44808220c5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x18ddc33fe3226f45
sd x10, 0(x9)
li x10, 0x1c1a934f0a5f695b
sd x10, 8(x9)
li x10, 0xe2e7e9ed108a3273
sd x10, 16(x9)
li x10, 0x6fae915aef8bee66
sd x10, 24(x9)
li x10, 0x9e2e27a66c7a8f84
sd x10, 32(x9)
li x10, 0x7de3c862d66640d1
sd x10, 40(x9)
li x10, 0x2f8973be75539007
sd x10, 48(x9)
li x10, 0x5da54317e2e55575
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
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, dyn
csrrs x16, fflags, x0
fmv.d.x f17, x19
csrrs x18, fflags, x0
fli.s f15, 2.0
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x20
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x20, x20
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x19, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x20, x17, 28
fmaxm.s f19, f20, f17
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
fdiv.s f16, f17, f16, dyn
csrrs x14, fflags, x0
fcvt.lu.d x13, f19, dyn
csrrs x14, fflags, x0
fence.i
fcvt.d.wu f20, x18
csrrs x15, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2441933720 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1845383694 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x20, x14, x15
divuw x19, x19, x13
fence.i
fcvt.l.s x16, f13, rmm
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.w.x f18, x15
csrrs x19, fflags, x0
sub x14, x13, x16
c.and x14, x15
fmadd.d f20, f19, f17, f14, dyn
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x19, x19, x17
fltq.d x17, f17, f15
csrrs x16, fflags, x0
c.li x13, 1
fcvt.s.d f14, f14, dyn
csrrs x14, fflags, x0
c.xor x14, x15
csrrsi x14, time, 31
csrrwi x19, mtval, 16
fcvt.s.l f17, x16, rmm
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, -4
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x19, x16, x20
fence.i
fmax.s f19, f17, f14
csrrs x17, fflags, x0
csrrwi x19, dcsr, 7
mul x19, x17, x14
li x2, 2415919069
c.lwsp x19, 16(sp)
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 11(x8)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f14, f18, f15
csrrs x19, fflags, x0
add x18, x17, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
fmaxm.s f16, f15, f20
csrrs x16, fflags, x0
fsub.d f16, f18, f20, dyn
csrrs x16, fflags, x0
remu x15, x20, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x15, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f18, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 16
li x12, 2415919050
lbu x16, 11(x12)
c.srai x14, 6
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rne
csrrs x14, fflags, x0
fmv.d.x f20, x15
csrrs x16, fflags, x0
fnmsub.s f18, f20, f14, f20, rne
csrrs x13, fflags, x0
divuw x15, x13, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x13
flt.d x19, f13, f14
csrrs x20, fflags, x0
li x8, 2415919044
lw x19, 11(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f14, f13, f18, dyn
csrrs x18, fflags, x0
csrrsi x14, cycle, 20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x19, x14
fence.i
div x15, x20, x18
fcvt.d.lu f19, x18, dyn
csrrs x14, fflags, x0
fence.i
fence.tso
c.addi16sp sp, 16
fmaxm.d f18, f19, f14
csrrs x18, fflags, x0
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 18
fmaxm.d f18, f17, f15
csrrs x15, fflags, x0
c.li x14, -25
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919036
c.sw x13, 16(x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access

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