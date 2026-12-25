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
li x13, 0x96b495c3c29a1345
li x14, 0x6f5d57b1c0f34a80
li x15, 0x8bfd2afb080b9965
li x16, 0x5aded866740b2703
li x17, 0xd05b4b6058323abf
li x18, 0x5cf997ded042348b
li x19, 0xb44a8e9017a8f612
li x20, 0xf0a4d7f03f3f9ab3
li x8, 0xdc1c57c571eac02e
fmv.d.x f13, x8
li x8, 0x980e4085d25f85bc
fmv.d.x f14, x8
li x8, 0x3edcea48f4a68676
fmv.d.x f15, x8
li x8, 0xedf1176e5f21cf55
fmv.d.x f16, x8
li x8, 0x2d2c85521d2b7b55
fmv.d.x f17, x8
li x8, 0xf293b32b89add340
fmv.d.x f18, x8
li x8, 0x26ba4272695d622e
fmv.d.x f19, x8
li x8, 0x52eb93b69b7058b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcb33d1ca1f85993e
sd x10, 0(x9)
li x10, 0x29461ad9285e4e57
sd x10, 8(x9)
li x10, 0xd18db4a153d41f6c
sd x10, 16(x9)
li x10, 0x7242f3e678282c58
sd x10, 24(x9)
li x10, 0x22e61fd17119c411
sd x10, 32(x9)
li x10, 0x38d526ec767eb651
sd x10, 40(x9)
li x10, 0x178a344162d310d8
sd x10, 48(x9)
li x10, 0x28d6be38e57ba5ef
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
fence.i
and x16, x16, x19
fence.i
sraiw x14, x14, 12
addw x19, x18, x16
fence.i
c.add x13, x19
divuw x20, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
fli.s f19, 0.875
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 16(sp)
sraw x17, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f19, f15, f15, f19, rup
csrrs x14, fflags, x0
csrrwi x20, dscratch0, 2
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fround.d f16, f18, rup
csrrs x15, fflags, x0
fle.s x15, f17, f18
csrrs x19, fflags, x0
sub x15, x16, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x18, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 26
c.add x16, x14
li x10, 2415919046
sw x17, 11(x10)
c.li x15, 21
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x15, x14, x19
li x9, 2415919043
lhu x16, 16(x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x14, x16
fleq.d x13, f20, f20
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -7
fmax.s f19, f16, f19
csrrs x16, fflags, x0
li x2, 2415919054
c.sdsp x18, 8(sp)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x17, x19
fence.i
fcvt.w.s x19, f13, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.d x20, f14, f18
csrrs x20, fflags, x0
fmsub.d f19, f15, f18, f15, rup
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remu x19, x17, x15
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x20
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 5(x12)
fnmadd.d f17, f16, f16, f14, rup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x20, x18, -60
fence.i
c.or x15, x15
c.lui x19, 0xffffa
remw x14, x13, x19
li x11, 2415919054
lh x19, 6(x11)
li x17, -6768863768115244577
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, mscratch, x17
fcvt.d.s f14, f14
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x18
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 7(x10)
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f17, f18, f17
csrrs x17, fflags, x0
mulhsu x13, x15, x19
c.srai x14, 36
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
froundnx.s f19, f14, rdn
csrrs x18, fflags, x0
fli.d f19, 32768.0
csrrs x18, fflags, x0
fmadd.s f17, f20, f19, f20, dyn
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 16(sp)
fsgnjx.s f20, f19, f16
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
remuw x14, x14, x13
fcvt.wu.d x18, f17, dyn
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x14, x15, x15
sltu x17, x17, x15
fleq.d x17, f14, f15
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f19, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.w.s x14, f15, rdn
csrrs x15, fflags, x0
froundnx.d f16, f14, rdn
csrrs x15, fflags, x0
li x10, 2415919042
fld f13, 7(x10)
csrrs x13, fflags, x0
mulh x13, x16, x17
feq.d x19, f19, f13
csrrs x20, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x19, x20
li x18, 22
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x20, fflags, x18
add x15, x13, x20
li x9, 2415919050
fsw f14, 3(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f17, f18, rne # Post data-sensitive cleanup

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