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
li x13, 0xdfdfe021d5c303c6
li x14, 0x80ea73653fff123
li x15, 0x104b71a40cd68281
li x16, 0x5934890857caf3cf
li x17, 0x2591a33c2440b681
li x18, 0x90461025d077b225
li x19, 0x5ef129a2fce2a219
li x20, 0x36b0543b576f8f5d
li x8, 0x2f58a5337f909e80
fmv.d.x f13, x8
li x8, 0x440554924163d8ce
fmv.d.x f14, x8
li x8, 0x19ad216bb7f81be4
fmv.d.x f15, x8
li x8, 0x8ffd78d2264c87ba
fmv.d.x f16, x8
li x8, 0x2cfc4341b7b20d4c
fmv.d.x f17, x8
li x8, 0x10b6a19494bceae7
fmv.d.x f18, x8
li x8, 0x303942e0adb5eca7
fmv.d.x f19, x8
li x8, 0x289ebd3fa34aac7e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5614b8cd44a07a97
sd x10, 0(x9)
li x10, 0x1c96f11a1b6dbbe9
sd x10, 8(x9)
li x10, 0x65f708ac7ca20549
sd x10, 16(x9)
li x10, 0x3f6c233f8a430023
sd x10, 24(x9)
li x10, 0x6a356452f8ede2f0
sd x10, 32(x9)
li x10, 0x6fe6434a7bdf458a
sd x10, 40(x9)
li x10, 0xfc2fa85e0e587ca3
sd x10, 48(x9)
li x10, 0xceae68f984949a6f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
froundnx.s f17, f13, rdn
csrrs x20, fflags, x0
fadd.d f16, f16, f19, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
sub x15, x18, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rne
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -2618813650591637116 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -1693410118795452063 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x15, x18
fle.d x15, f13, f13
csrrs x17, fflags, x0
fcvt.s.wu f16, x14, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x16
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x15, x13
fence.i
srai x17, x16, 11
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x14, 2042
fmv.x.d x19, f15
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f15, x16, rtz
csrrs x19, fflags, x0
li x11, 2415919064
ld x17, 13(x11)
li x18, -7331824984039700052
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, dpc, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
addi x14, x17, -79
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1734642170 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4125889911 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fleq.s x17, f18, f20
csrrs x13, fflags, x0
li x8, 2415919040
fsd f14, 16(x8)
csrrs x15, fflags, x0
sraiw x14, x17, 18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fence.i
fence r, i
c.ebreak
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x16, x13
c.li x13, 30
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sra x14, x20, x16
fsgnj.s f13, f19, f18
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x19
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 12(x8)
fcvt.wu.d x15, f18, dyn
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x18, x16, x20
fsqrt.s f19, f20, rmm
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x16, 0xffff9
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulh x15, x15, x20
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addiw x18, 10
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
fltq.d x18, f18, f20
csrrs x14, fflags, x0
li x8, 2415919035
fld f20, 3(x8)
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x20
fence.i
fmul.d f18, f19, f13, dyn
csrrs x16, fflags, x0
fmsub.d f15, f19, f16, f19, dyn
csrrs x17, fflags, x0
fence.i
remuw x13, x20, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
c.li x16, -7
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 11(x9)
li x12, 2415919072
fld f18, 6(x12)
csrrs x19, fflags, x0
fnmadd.d f17, f18, f15, f15, rne
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 15(x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x18, -469
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x18, x17, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f13, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x18, mtval2, 1
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, dyn
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x13, x20, x15
fcvt.s.w f20, x17, rdn
csrrs x17, fflags, x0
divuw x15, x19, x20
slti x19, x15, -1362
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x14, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x13, 998
fcvt.d.w f17, x19
csrrs x13, fflags, x0
fcvt.s.lu f19, x15, rup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x18, f20, f19
csrrs x15, fflags, x0
fli.d f20, 4.0
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, -32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f13, f17, f16
csrrs x20, fflags, x0
c.nop
li x2, 2415919072
c.swsp x20, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f18, f16, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
c.and x15, x13
remw x13, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rmm # Post data-sensitive cleanup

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