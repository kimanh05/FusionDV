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
li x13, 0xea3a8da1411a54a0
li x14, 0x5f2cf2fac30e20f
li x15, 0x6316e8ac8d8a223f
li x16, 0x10f2a8ebe78450ad
li x17, 0xccb33dda996c577
li x18, 0x8b2cdf170eaf85c8
li x19, 0x655be2ab682c9a39
li x20, 0xd876ce701caacaa8
li x8, 0xd7b60ff64bae17cc
fmv.d.x f13, x8
li x8, 0x587412a8df9305b3
fmv.d.x f14, x8
li x8, 0x835cbb035706c4c2
fmv.d.x f15, x8
li x8, 0x637d65a28b193f24
fmv.d.x f16, x8
li x8, 0x350f8c53c25b40c7
fmv.d.x f17, x8
li x8, 0x95ed9676249c019a
fmv.d.x f18, x8
li x8, 0x6273e3ed8f85427c
fmv.d.x f19, x8
li x8, 0xdba763bc48c1a105
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb0a467a5794cafa
sd x10, 0(x9)
li x10, 0xe51611bf12ae5323
sd x10, 8(x9)
li x10, 0x8e4d262bad0262a5
sd x10, 16(x9)
li x10, 0xf0b375e15df533e5
sd x10, 24(x9)
li x10, 0x4f11982f841904f0
sd x10, 32(x9)
li x10, 0x376b3e57ded54a8a
sd x10, 40(x9)
li x10, 0x5652ad452530c429
sd x10, 48(x9)
li x10, 0x78723343554927f5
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
fsgnj.d f18, f13, f20
csrrs x20, fflags, x0
addw x17, x13, x20
c.li x15, 22
add x18, x19, x15
fli.s f19, 0.3125
csrrs x18, fflags, x0
fcvt.w.s x18, f19, rup
csrrs x17, fflags, x0
divuw x18, x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
divuw x18, x17, x13
fmax.s f19, f18, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919058
lhu x17, 3(x8)
c.li x20, -29
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x18, x15
remw x19, x14, x14
sub x18, x19, x20
csrrwi x16, mtval2, 3
fminm.d f19, f14, f18
csrrs x13, fflags, x0
li x9, 2415919070
lbu x17, 4(x9)
fcvt.s.wu f16, x18, rmm
csrrs x20, fflags, x0
fsgnjx.s f14, f18, f18
csrrs x15, fflags, x0
fcvt.d.lu f15, x14, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x15, x16, x13
li x9, 2415919040
fsw f19, 7(x9)
csrrs x19, fflags, x0
slli x16, x15, 46
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x18, x19, x16
fleq.s x15, f14, f19
csrrs x19, fflags, x0
c.add x15, x13
div x14, x19, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x17
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 16(x12)
fle.s x14, f17, f17
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x16, x18, x15
fmv.w.x f20, x18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x17, x20
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rup
csrrs x17, fflags, x0
fence.i
fclass.d x16, f14
csrrs x14, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.nop
csrrsi x20, fflags, 12
fleq.s x20, f13, f16
csrrs x18, fflags, x0
fcvt.s.wu f16, x20, dyn
csrrs x13, fflags, x0
remu x18, x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, dyn
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 6
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x12)
li x12, 2415919043
lbu x19, 3(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 1
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.d f18, f16, f15
csrrs x16, fflags, x0
divuw x15, x20, x20
fltq.s x15, f14, f19
csrrs x20, fflags, x0
fence.i
c.add x17, x14
li x10, 2415919045
fsd f19, 9(x10)
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
fsub.d f14, f20, f17, dyn
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x19
fmadd.d f17, f19, f14, f15, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.s f17, f17, f17, f19, rup
csrrs x20, fflags, x0
fcvt.wu.s x18, f16, dyn
csrrs x16, fflags, x0
c.srli x13, 19
divu x17, x17, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x20, x19, x13
fence.i
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x15
fence.i
li x2, 2415919060
c.swsp x18, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x20, f18, rne
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x20, 1999
fmax.d f15, f18, f18
csrrs x13, fflags, x0
fence.i
mulhsu x15, x15, x19
subw x13, x17, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x14, -828
li x17, -1770629938841121654
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, time, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access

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