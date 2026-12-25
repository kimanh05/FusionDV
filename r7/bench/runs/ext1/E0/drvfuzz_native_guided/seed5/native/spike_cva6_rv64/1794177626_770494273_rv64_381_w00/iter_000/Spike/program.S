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
li x13, 0x469aa0ab8c00cdf3
li x14, 0xced5f738cb976f9f
li x15, 0x71d6fb563e66c833
li x16, 0x312987fc0834c00a
li x17, 0x29121ac0e560a849
li x18, 0x62a30b4750d25511
li x19, 0xbd04af26e0c24aa7
li x20, 0xfc520b780912790f
li x8, 0x5aed427520e61529
fmv.d.x f13, x8
li x8, 0xc93f91cd4734ba9c
fmv.d.x f14, x8
li x8, 0x369ca761aef2c6c5
fmv.d.x f15, x8
li x8, 0x2f90a08208e2fbc7
fmv.d.x f16, x8
li x8, 0x70de7cb6803a0e5b
fmv.d.x f17, x8
li x8, 0x1d4b420edfe0a83e
fmv.d.x f18, x8
li x8, 0xfcd37e6b3c78e357
fmv.d.x f19, x8
li x8, 0x9f1362be55e9d47a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xabd71f0b45f604ca
sd x10, 0(x9)
li x10, 0xe6a17ef064837149
sd x10, 8(x9)
li x10, 0xe660031878a371f5
sd x10, 16(x9)
li x10, 0x354514728f0f46d3
sd x10, 24(x9)
li x10, 0x1f71727f4c78903f
sd x10, 32(x9)
li x10, 0xbdf452733138d2c5
sd x10, 40(x9)
li x10, 0x51a9f95b6b2a8f26
sd x10, 48(x9)
li x10, 0x1e0609f22614d1fb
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
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x14, x18, x20
li x9, 2415919040
sb x19, 3(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x15, x17
c.xor x14, x14
mulw x16, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4151219927 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3180155807 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x15, 24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f19, f16
csrrs x18, fflags, x0
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
fsub.d f13, f20, f18, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmaxm.s f19, f18, f19
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 8(sp)
fli.s f17, 0.3125
csrrs x20, fflags, x0
and x13, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fadd.s f17, f14, f14, rmm
csrrs x14, fflags, x0
add x18, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919059
fsw f15, 2(x10)
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x14, x15, x18
fcvt.lu.d x19, f19, rne
csrrs x20, fflags, x0
fence.i
csrrsi x14, mtval, 7
fence.i
fence.i
fcvt.w.s x15, f13, rup
csrrs x14, fflags, x0
flt.s x13, f17, f20
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x19
li x9, 2415919042
ld x16, 13(x9)
mulw x18, x13, x15
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 0(sp)
fsgnjx.d f15, f16, f19
csrrs x13, fflags, x0
fle.s x14, f19, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x14, f17, rne
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x20
csrrs x19, fflags, x0
fsgnjn.d f13, f18, f18
csrrs x17, fflags, x0
fence.i
c.and x13, x15
mulw x19, x19, x15
fence.i
fence.i
fence.i
remw x15, x18, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x16, x13
fmadd.s f17, f16, f14, f15, dyn
csrrs x15, fflags, x0
remu x14, x15, x17
c.srli x13, 26
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f19, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.l.s x14, f18, rmm
csrrs x16, fflags, x0
sltiu x15, x20, 1219
fcvt.wu.d x14, f15, rmm
csrrs x18, fflags, x0
li x2, 2415919045
c.sdsp x15, 8(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2392532894027016640
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, dpc, x16
c.slli x13, 62
fcvt.w.d x16, f13, rup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 10
fsgnj.d f13, f20, f17
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
fminm.d f13, f18, f19
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 12(x9)
remuw x16, x14, x17
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f19, x17, dyn
csrrs x19, fflags, x0
c.addi x14, 15
fcvt.w.s x15, f20, rne
csrrs x17, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x15, x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence o, ow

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