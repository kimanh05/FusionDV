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
li x13, 0x7a61677d378a63c4
li x14, 0xed9e487cbc44951d
li x15, 0x92fc7fadb010d777
li x16, 0x80e39bef8ae95e0
li x17, 0x2ec7df3642f01a0f
li x18, 0xa63b06548f2b2483
li x19, 0x64a00d86a1ff762
li x20, 0x53baaf3c7ad05a24
li x8, 0xf5ef968319472125
fmv.d.x f13, x8
li x8, 0x6e203665cda8a69e
fmv.d.x f14, x8
li x8, 0xfaf4f6da5218a456
fmv.d.x f15, x8
li x8, 0x152e3855f3f8a38c
fmv.d.x f16, x8
li x8, 0x391ec12df7d43a6f
fmv.d.x f17, x8
li x8, 0x810687990be13aca
fmv.d.x f18, x8
li x8, 0x138d6f25dc5525cb
fmv.d.x f19, x8
li x8, 0x91d30bdf91b3938e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1a5c24dae1da8f7d
sd x10, 0(x9)
li x10, 0x994111ed513b1de
sd x10, 8(x9)
li x10, 0x82debd17d33f4b91
sd x10, 16(x9)
li x10, 0x8e7f432fc19295dc
sd x10, 24(x9)
li x10, 0xc3f5f31605155659
sd x10, 32(x9)
li x10, 0x889a1d4a7ba0b961
sd x10, 40(x9)
li x10, 0x24537d509a0e1b45
sd x10, 48(x9)
li x10, 0xa62c615058082379
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fleq.s x19, f14, f14
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rdn
csrrs x13, fflags, x0
fdiv.s f16, f14, f20, rdn
csrrs x20, fflags, x0
fence.tso
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, -14
ori x13, x19, -999
fcvt.d.s f15, f17
csrrs x17, fflags, x0
fence.i
li x11, 2415919055
lbu x13, 7(x11)
csrrsi x14, cycle, 5
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, rup
csrrs x19, fflags, x0
fcvt.d.s f18, f19
csrrs x18, fflags, x0
andi x16, x17, -1762
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x13, x17
c.or x15, x15
mulw x15, x19, x14
li x11, 2415919038
ld x18, 7(x11)
li x8, 2415919039
lw x13, 0(x8)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x19, x13
csrrwi x18, cycle, 17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 10
li x10, 2415919051
sb x19, 10(x10)
fence.i
fle.s x14, f16, f19
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x17, x17
li x10, 2415919068
fsw f15, 3(x10)
csrrs x19, fflags, x0
divw x17, x18, x16
fcvt.l.d x15, f13, rdn
csrrs x18, fflags, x0
c.lui x18, 0x12
fence.i
fsgnj.d f17, f18, f19
csrrs x19, fflags, x0
fround.d f13, f16, rdn
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 2(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x17, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
divw x16, x13, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x19, x13
fcvt.d.wu f15, x16
csrrs x19, fflags, x0
rem x15, x16, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -7256114601070825167
li x15, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, instret, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x19, fflags, x0
sltiu x15, x13, 328
fcvt.wu.s x19, f20, rtz
csrrs x13, fflags, x0
fle.s x15, f13, f14
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x20
andi x20, x18, -1627
li x19, -5229941486874465248
csrrw x14, cycle, x19
fence.i
fmsub.d f17, f15, f19, f13, rup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x13, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 9
rem x19, x15, x15
fsub.d f16, f17, f20, dyn
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1410642066 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3055592044 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f18, f19, f17
csrrs x19, fflags, x0
fmadd.s f17, f16, f19, f17, dyn
csrrs x15, fflags, x0
fclass.d x17, f13
csrrs x18, fflags, x0
fmin.d f18, f18, f16
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x15, x15
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919061
c.sdsp x15, 16(sp)
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x12)
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x20, x18, -420
lui x16, 724992
fmaxm.d f17, f17, f15
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, -22
fli.s f14, 32768.0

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