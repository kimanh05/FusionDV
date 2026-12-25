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
li x13, 0x58f1c1dfbb6bc9e5
li x14, 0x85062c6025fcb7f4
li x15, 0x5f1270cf7b288af5
li x16, 0x7d728a34730bc4f
li x17, 0xba285fd6ad3e615e
li x18, 0x83dcb1ded32a6fda
li x19, 0x1cce76bef9efa656
li x20, 0x569972e8f0718ac4
li x8, 0x6048386ca46be91d
fmv.d.x f13, x8
li x8, 0xccab3311259d1bce
fmv.d.x f14, x8
li x8, 0x16f2d6b4d4287977
fmv.d.x f15, x8
li x8, 0x35a5e92e95f6a00a
fmv.d.x f16, x8
li x8, 0x50f9f14761362bb3
fmv.d.x f17, x8
li x8, 0x14eebc9dcad99c18
fmv.d.x f18, x8
li x8, 0x49f068c484947c54
fmv.d.x f19, x8
li x8, 0xdb71244c66759244
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53b6e81b98bd6e0b
sd x10, 0(x9)
li x10, 0xc29b4f3457bfa270
sd x10, 8(x9)
li x10, 0x62f1f1d31346c4d3
sd x10, 16(x9)
li x10, 0x68932162cd268d12
sd x10, 24(x9)
li x10, 0x70541c8f0f9f2f7f
sd x10, 32(x9)
li x10, 0x89ed173b32b57695
sd x10, 40(x9)
li x10, 0x6af5a68f349be903
sd x10, 48(x9)
li x10, 0x790616bb9322212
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
fround.s f17, f18, rne
csrrs x15, fflags, x0
fsgnjx.s f16, f14, f15
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x19, x18, x16
fround.s f17, f13, dyn
csrrs x19, fflags, x0
fmin.d f13, f19, f14
csrrs x13, fflags, x0
fmul.d f15, f13, f17, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x16
c.srli x13, 1
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 16(x9)
fcvt.s.d f18, f15, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsqrt.s f15, f13, dyn
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x16
fence.i
fdiv.d f18, f15, f18, dyn
csrrs x14, fflags, x0
fli.d f17, 0.625
csrrs x17, fflags, x0
fleq.d x20, f13, f16
csrrs x18, fflags, x0
c.sub x15, x13
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x16, x20, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulhsu x13, x16, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x16
fmax.s f17, f13, f13
csrrs x19, fflags, x0
li x10, 2415919050
ld x18, 10(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x18, -30
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 822269333151327421 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 5816312032604721966 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x20, f18, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
feq.s x14, f16, f17
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fence.tso
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x11)
c.sub x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
sra x15, x14, x19
divu x15, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, dyn
csrrs x16, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x19, dyn
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x13
c.or x14, x13
csrrci x15, time, 23
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x14, 43
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x15
fmax.s f13, f17, f13
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x13, x19
c.nop
addiw x18, x14, -919
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x15, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x19, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x20, x13, 2
c.li x13, 29
fmadd.d f20, f14, f13, f20, dyn
csrrs x20, fflags, x0
fcvt.d.w f15, x17
csrrs x14, fflags, x0
fltq.d x18, f15, f17
csrrs x15, fflags, x0
li x15, 2
csrrs x14, frm, x15
fcvt.d.l f15, x15, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919043
c.ldsp x16, 0(sp)
fence.i
fence.i
c.lui x19, 0xffff3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x20, x18, x17
fence.i
sll x13, x19, x16
fle.d x20, f15, f16
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x18
fcvtmod.w.d x18, f18, rtz
csrrs x14, fflags, x0
li x14, -7400591247693005224
csrrw x18, time, x14
mulhsu x16, x13, x18
li x2, 2415919043
c.ldsp x14, 0(sp)
csrrsi x13, dcsr, 30
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x19
c.li x20, 11
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x13, fflags, x0
fcvt.w.s x13, f14, dyn
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 3(x10)
li x2, 2415919038
c.sdsp x14, 16(sp)
li x15, 4116380001753625992
csrrs x15, dpc, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x16, x15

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