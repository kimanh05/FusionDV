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
li x13, 0xde692df7c3429729
li x14, 0x3cd1d8ae10410239
li x15, 0x12d4717d3fe11372
li x16, 0x6954d638d71a021f
li x17, 0x83735fadce3bb6b0
li x18, 0x976f6aeaca071a6
li x19, 0xdf782222f5ba106d
li x20, 0xb6e8d929724d2714
li x8, 0x63f20d59ca4409de
fmv.d.x f13, x8
li x8, 0xecf8ea1626e862b5
fmv.d.x f14, x8
li x8, 0x3e144b869945b2f1
fmv.d.x f15, x8
li x8, 0x7113eca6fd5822c7
fmv.d.x f16, x8
li x8, 0x6e5547783f989bb1
fmv.d.x f17, x8
li x8, 0x75bfba8ad480cd0a
fmv.d.x f18, x8
li x8, 0x6fe4261376130351
fmv.d.x f19, x8
li x8, 0x42a0d5e3fe56fdf3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd39ca19094ef1f2b
sd x10, 0(x9)
li x10, 0x5ede047f456362d5
sd x10, 8(x9)
li x10, 0x41884cd3a8594f35
sd x10, 16(x9)
li x10, 0x50d73ec24f5a8f57
sd x10, 24(x9)
li x10, 0x727317a1a63b017
sd x10, 32(x9)
li x10, 0x6a55948f8a0eaf5b
sd x10, 40(x9)
li x10, 0x643ae7c8a64ed326
sd x10, 48(x9)
li x10, 0x63fa47cf7d91840e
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
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmaxm.d f18, f17, f16
csrrs x13, fflags, x0
fli.d f14, min
csrrs x20, fflags, x0
remw x16, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x9, 2415919059
sb x14, 4(x9)
fmin.d f16, f15, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 5(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, dyn
csrrs x20, fflags, x0
fmv.x.d x15, f17
csrrs x20, fflags, x0
or x19, x17, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x19, 7
li x10, 2415919041
c.sw x15, 8(x10)
fround.s f18, f15, rne
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x18, x20
fclass.s x20, f19
csrrs x19, fflags, x0
c.xor x15, x13
fsub.s f20, f14, f19, rmm
csrrs x17, fflags, x0
mulh x14, x13, x15
fcvt.lu.d x19, f14, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x19, x13
fcvt.wu.s x17, f17, rne
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9099131966382546319 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 7359238594016544921 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.xor x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f16, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 16(sp)
fnmsub.d f19, f13, f13, f16, rne
csrrs x20, fflags, x0
fmsub.s f13, f20, f14, f14, rdn
csrrs x19, fflags, x0
fli.d f19, 128.0
csrrs x17, fflags, x0
fence.i
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919062
sd x15, 2(x8)
fli.d f16, 1.25
csrrs x16, fflags, x0
li x13, -7895352617858599436
csrrs x13, mtval2, x13
c.srli x14, 37
fli.s f18, 0x1.0p-8
csrrs x17, fflags, x0
fcvt.d.wu f14, x19
csrrs x15, fflags, x0
sllw x16, x20, x18
fence.i
fleq.d x15, f17, f16
csrrs x16, fflags, x0
li x2, 2415919068
c.ldsp x20, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 806711063 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3816063260 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.s x19, f19, rup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 11
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x15
mulhu x19, x16, x19
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 1(x10)
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x19
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 20
fadd.s f18, f19, f18, dyn
csrrs x17, fflags, x0
fltq.d x16, f18, f14
csrrs x16, fflags, x0
fle.s x17, f17, f19
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x17, x14
c.slli x18, 25
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x14, 21
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x15, x18
c.and x15, x13
fence.i
csrrwi x16, mscratch, 26
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x16, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 25
slti x19, x16, 410
fsgnjx.d f20, f14, f13
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x18
froundnx.d f19, f15, rup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x18, 49
addw x17, x20, x19
remu x14, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup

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