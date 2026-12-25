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
li x13, 0x8e8c5262dbcd2f3a
li x14, 0xa9bea11a7f4bceec
li x15, 0x7a7399c1593732d8
li x16, 0x958aa2e0e7a0d2be
li x17, 0xa5bec325ceec2b99
li x18, 0xe621774e26989de6
li x19, 0x154a0db3c8e2a8f3
li x20, 0xc479405fee87dd35
li x8, 0x229f2695d54a081a
fmv.d.x f13, x8
li x8, 0xfe7bf489179690e5
fmv.d.x f14, x8
li x8, 0xc3bb013dcd5b3cc0
fmv.d.x f15, x8
li x8, 0xf3027e435a7490f9
fmv.d.x f16, x8
li x8, 0xa7b24294265fa93f
fmv.d.x f17, x8
li x8, 0x17a50f99d893b5f8
fmv.d.x f18, x8
li x8, 0xc76ccebfd681671b
fmv.d.x f19, x8
li x8, 0x621e778b719385bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1acf2c7091a25a1
sd x10, 0(x9)
li x10, 0x8c6fbcddbf56d998
sd x10, 8(x9)
li x10, 0x391417f8aac5745a
sd x10, 16(x9)
li x10, 0xa3355f26d6a46348
sd x10, 24(x9)
li x10, 0xf39779ca5fc725de
sd x10, 32(x9)
li x10, 0xbc892e61e8d118f
sd x10, 40(x9)
li x10, 0x2836b1838736bd1e
sd x10, 48(x9)
li x10, 0xe6f53a28cf49cd49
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
fadd.s f18, f15, f15, dyn
csrrs x15, fflags, x0
rem x19, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
slt x15, x17, x19
fence.i
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 11(x10)
csrrs x14, fflags, x0
csrrci x17, dcsr, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x15, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.i
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -2834848274805484793 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5582230752665552615 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919046
sb x15, 4(x9)
li x19, -5327934792959257508
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x17, cycle, x19
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x17, dyn
csrrs x19, fflags, x0
c.addi x13, -24
li x12, 2415919044
fsd f18, 11(x12)
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fcvt.l.s x15, f18, rmm
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x14, x14
fcvt.s.d f16, f19, rup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, -10
subw x13, x18, x13
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x16
c.slli x13, 48
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, 27
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x13, x13
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x16
c.addi16sp sp, 16
fclass.s x19, f17
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x19
li x2, 2415919067
c.swsp x20, 4(sp)
sub x13, x20, x14
fdiv.s f16, f19, f20, rne
csrrs x15, fflags, x0
mulw x13, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x15, f20, f18
csrrs x14, fflags, x0
fminm.d f15, f13, f14
csrrs x13, fflags, x0
fmv.w.x f15, x18
csrrs x20, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x15
csrrs x15, fflags, x0
fli.s f14, 128.0
csrrs x14, fflags, x0
add x18, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f18, f19, f15
csrrs x20, fflags, x0
c.nop
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x14
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x18, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x18, fflags, x0
fcvt.d.s f13, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -5857981184198422945
csrrw x17, time, x20
fmaxm.s f16, f19, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.d x17, f13, rup
csrrs x13, fflags, x0
fsub.s f17, f20, f19, rup
csrrs x15, fflags, x0
fli.s f20, 65536.0
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mul x15, x16, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x15, 19
remuw x19, x20, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -839
fence.tso
fadd.s f17, f16, f17, rdn
csrrs x20, fflags, x0
fence.i
fnmadd.s f14, f17, f15, f17, rne
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 0(x12)
addiw x14, x16, 119
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x13
fround.s f15, f16, rup
csrrs x13, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x19, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 26
fence.i
fcvtmod.w.d x18, f14, rtz
csrrs x16, fflags, x0
li x20, -3123691675950271390
csrrw x19, mscratch, x20
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 1(x12)
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x18, x15
li x20, 1
csrrs x14, frm, x20
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 9(x9)
csrrs x18, fflags, x0
c.or x13, x13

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