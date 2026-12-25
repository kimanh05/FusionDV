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
li x13, 0x6ad49db6f42825d8
li x14, 0x1e05eb7b3391c26d
li x15, 0xbbceb5c745d7f043
li x16, 0x1b00a067d8756b28
li x17, 0x238ce0bbd87beba4
li x18, 0xe19abc7000c33342
li x19, 0x987555d16233cd6f
li x20, 0x2a442588f1fddbd3
li x8, 0xab028b6f4abc3fc8
fmv.d.x f13, x8
li x8, 0x854f5731ac6cf4ae
fmv.d.x f14, x8
li x8, 0x18c107ffaca0f091
fmv.d.x f15, x8
li x8, 0x8c3d9bcf7797ddce
fmv.d.x f16, x8
li x8, 0x7c709b5f3666e276
fmv.d.x f17, x8
li x8, 0x611e345f792c8fea
fmv.d.x f18, x8
li x8, 0x853ca09b9e97c6d9
fmv.d.x f19, x8
li x8, 0x86f70635c94e4d65
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa568729e452c299e
sd x10, 0(x9)
li x10, 0xc9efaa9675be5abc
sd x10, 8(x9)
li x10, 0xe4276b976093971c
sd x10, 16(x9)
li x10, 0xe322c2413a09f526
sd x10, 24(x9)
li x10, 0x6c5b505bd2ff77aa
sd x10, 32(x9)
li x10, 0xd28d42017d5547c5
sd x10, 40(x9)
li x10, 0xe7afadf907b5aec5
sd x10, 48(x9)
li x10, 0xf852bdc9437403d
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
remu x20, x17, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
slt x15, x14, x15
li x8, 2415919063
lb x17, 9(x8)
li x2, 2415919057
c.ldsp x14, 8(sp)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x20, x18, x14
fcvt.l.d x20, f17, rdn
csrrs x17, fflags, x0
fmin.s f20, f16, f18
csrrs x16, fflags, x0
fence.i
c.li x15, -13
remu x20, x13, x14
li x2, 2415919072
c.lwsp x16, 4(sp)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 4(x8)
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 0(sp)
fsgnjn.s f17, f20, f18
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x13
sraiw x13, x20, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f18, f16, f14
csrrs x17, fflags, x0
li x8, 2415919055
sh x18, 11(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x14, fflags, x0
remuw x20, x14, x18
fsqrt.d f19, f16, dyn
csrrs x18, fflags, x0
fmaxm.s f13, f14, f13
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f17, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srli x13, 54
flt.s x17, f19, f20
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rdn
csrrs x14, fflags, x0
feq.s x16, f15, f14
csrrs x17, fflags, x0
csrrci x17, fcsr, 10
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.d f13, f14, f13, rdn
csrrs x16, fflags, x0
li x16, -7035128692158276727
csrrs x19, mtval, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1293209239 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 887126813 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x13
fcvt.s.lu f19, x18, rup
csrrs x17, fflags, x0
fmaxm.d f14, f16, f15
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x20, 0x11
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x16
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 3(x11)
csrrs x13, fflags, x0
fsgnjn.s f17, f14, f16
csrrs x18, fflags, x0
fsqrt.s f18, f13, rtz
csrrs x18, fflags, x0
mulw x17, x19, x16
fence.tso
c.slli x15, 34
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x20, x14, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x14
fence.i
slliw x19, x13, 11
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x18, mtval2, 26
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x13, f14, f20
csrrs x16, fflags, x0
c.xor x13, x14
fadd.d f20, f16, f18, rdn
csrrs x16, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x18, 30
fence.i
li x12, 2415919061
fsd f18, 9(x12)
csrrs x15, fflags, x0
fmaxm.s f15, f14, f18
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x13, x18
csrrsi x15, time, 23
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919045
lhu x14, 11(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x18
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 16(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x15, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 22
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 6(x11)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f19, f16, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.wu f16, x14, dyn
csrrs x18, fflags, x0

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