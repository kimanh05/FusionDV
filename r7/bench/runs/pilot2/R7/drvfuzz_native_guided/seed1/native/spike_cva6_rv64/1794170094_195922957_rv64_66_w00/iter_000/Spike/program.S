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
li x13, 0x51e1efccb956dc73
li x14, 0x50babd3df841ac56
li x15, 0x64712eba6004a455
li x16, 0xc773546e99329e9f
li x17, 0x644f24f687177e98
li x18, 0x99dbb264eaf2d2b7
li x19, 0x7a187bf9d1782cb
li x20, 0x48488a88fb952e9c
li x8, 0xd99621af078ea2f9
fmv.d.x f13, x8
li x8, 0x83aa2ee9b21076fa
fmv.d.x f14, x8
li x8, 0x67ebfc3dd52bbba6
fmv.d.x f15, x8
li x8, 0x4b8836bc8244a594
fmv.d.x f16, x8
li x8, 0xeeded53786c06be3
fmv.d.x f17, x8
li x8, 0xe3b4a2a441578814
fmv.d.x f18, x8
li x8, 0xa6db70629f05c2d3
fmv.d.x f19, x8
li x8, 0xb908f1a8a8c452ce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2845fecb1a243993
sd x10, 0(x9)
li x10, 0xd0dbc9b5632d23dc
sd x10, 8(x9)
li x10, 0xa690ab6f83732ac0
sd x10, 16(x9)
li x10, 0xd7ce0f17bb8511ca
sd x10, 24(x9)
li x10, 0x515e928b25b2482d
sd x10, 32(x9)
li x10, 0x5282bdc3b6cee9c6
sd x10, 40(x9)
li x10, 0xe4adc6941da07293
sd x10, 48(x9)
li x10, 0x8ccf9507fe134336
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
fli.s f19, 0.875
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
c.add x20, x14
li x9, 2415919071
lwu x13, 3(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
and x19, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x20, f13, f19
csrrs x19, fflags, x0
fcvt.w.s x19, f18, dyn
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x20, 41
li x2, 2415919068
c.sdsp x15, 16(sp)
li x2, 2415919050
c.lwsp x14, 0(sp)
srliw x13, x16, 5
li x11, 2415919035
lw x18, 6(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f16, f13, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033
c.lwsp x15, 12(sp)
fcvt.w.d x17, f19, dyn
csrrs x19, fflags, x0
c.lui x14, 0x1
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x20, x19
divuw x19, x16, x14
fence.i
remu x15, x18, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x17
add x15, x18, x20
fcvt.d.lu f17, x20, rmm
csrrs x13, fflags, x0
fsub.d f13, f19, f14, rmm
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x20
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.d f17, f13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2935016040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1672079808 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x15, x20, x14
fminm.d f17, f18, f20
csrrs x15, fflags, x0
li x16, 4469673308332383253
csrrs x17, instret, x16
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 21
fence.i
fminm.s f13, f17, f13
csrrs x18, fflags, x0
slti x17, x19, 1481
mulhsu x14, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.s x18, f17, f19
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x11, 2415919059
fsd f19, 5(x11)
csrrs x17, fflags, x0
li x8, 2415919057
ld x13, 8(x8)
remu x19, x15, x15
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
fence.tso
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x9)
c.li x17, -6
mulh x16, x18, x16
fcvt.d.wu f18, x19
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x9)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
xor x13, x14, x13
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 1(x8)
csrrs x13, fflags, x0
csrrwi x13, dpc, 8
c.xor x13, x13
fence.i
li x11, 2415919044
lbu x18, 6(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
remu x14, x18, x20
fence.i
fcvt.s.l f15, x20, rup
csrrs x15, fflags, x0
fsub.d f17, f15, f15, dyn
csrrs x19, fflags, x0
mulh x20, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1299972528271792495
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval2, x14
fmv.w.x f20, x19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fcvt.s.lu f14, x16, dyn
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, rmm
csrrs x16, fflags, x0
c.addi x15, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x17, x18
c.addi16sp sp, 16
fsgnj.d f13, f17, f15
csrrs x15, fflags, x0
fli.s f17, 0.25
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 35
fence.i
fmadd.d f18, f13, f13, f14, rup
csrrs x13, fflags, x0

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