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
li x13, 0xfda05afab0df0429
li x14, 0x4d94b942912453d
li x15, 0x238574d1ff62a0ed
li x16, 0x46efae8d4543a321
li x17, 0xc402b7a315733b37
li x18, 0x6d16cbb5a3599da2
li x19, 0xa0ba1b851edb9f87
li x20, 0x602775bb77e966ee
li x8, 0x2e9c6b115039336a
fmv.d.x f13, x8
li x8, 0x12c6b9b6e0de5c2b
fmv.d.x f14, x8
li x8, 0x840705a4a68ac7ec
fmv.d.x f15, x8
li x8, 0x2a5c90eaec185c5b
fmv.d.x f16, x8
li x8, 0xc647607abcbca5b1
fmv.d.x f17, x8
li x8, 0x24ab03be07066fe0
fmv.d.x f18, x8
li x8, 0xb1a650776653bc6b
fmv.d.x f19, x8
li x8, 0x2c7236e9fe0abe4f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4d9bc04904eed9f7
sd x10, 0(x9)
li x10, 0x371dc618f2b44675
sd x10, 8(x9)
li x10, 0xef489905cce9cf29
sd x10, 16(x9)
li x10, 0xd746c180ac83cffd
sd x10, 24(x9)
li x10, 0x387704a22b80b435
sd x10, 32(x9)
li x10, 0xc6b81707eb503393
sd x10, 40(x9)
li x10, 0xf55a327368f683a6
sd x10, 48(x9)
li x10, 0xc08189d9912f1783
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
c.lui x18, 0xffff5
mulw x13, x18, x15
c.addiw x18, 19
li x8, 2415919034
lbu x15, 14(x8)
ori x17, x17, -665
fli.d f19, 0.375
csrrs x15, fflags, x0
fcvt.s.wu f19, x15, rne
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 26
c.or x13, x15
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 29
fence.i
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x19, x14
csrrsi x16, cycle, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x13, x18
fmin.s f14, f16, f14
csrrs x14, fflags, x0
fence.i
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
fcvt.w.s x16, f13, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x20
fcvt.lu.s x20, f18, rne
csrrs x14, fflags, x0
slt x19, x16, x13
remu x19, x15, x19
c.srai x14, 63
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
fence.i
fmv.x.d x16, f14
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f20, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x16, fflags, x0
fcvt.wu.s x13, f19, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f19, 0.875
csrrs x20, fflags, x0
fsub.d f18, f17, f19, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence iw, irw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x12, 2415919060
lbu x19, 13(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 782261964 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x15, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fcvt.d.l f16, x15, rdn
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -1271
fmv.w.x f13, x13
csrrs x16, fflags, x0
c.sub x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 15(x11)
c.nop
srai x17, x14, 51
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, dyn
csrrs x20, fflags, x0
remu x17, x19, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x15
fmin.s f16, f14, f20
csrrs x14, fflags, x0
mulhsu x16, x20, x16
li x2, 2415919036
c.lwsp x16, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -485888924249599088 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulw x16, x17, x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f15, f18, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
remuw x20, x20, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x15
froundnx.s f13, f18, dyn
csrrs x13, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x19, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
and x15, x14, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 2
srl x20, x14, x14
c.srai x15, 51
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x17, x13
fleq.d x18, f14, f18
csrrs x14, fflags, x0
li x2, 2415919060
c.lwsp x17, 8(sp)
c.srli x14, 40
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmax.d f18, f15, f17
csrrs x16, fflags, x0
fmaxm.d f19, f13, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 662535676 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.d x13, f17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup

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