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
li x13, 0x468f0f8c78b94320
li x14, 0xafcb8b564e68eecd
li x15, 0xd7d2587e0f5bbfdf
li x16, 0xef01e98b406eee9a
li x17, 0x1f8f75e788c3a653
li x18, 0x330be05e3be5f721
li x19, 0x23433f8d56138ad6
li x20, 0xf2d186193ba54e63
li x8, 0xb29f8d0b4699715c
fmv.d.x f13, x8
li x8, 0x3004d44131890a3f
fmv.d.x f14, x8
li x8, 0x55df971872ca2c84
fmv.d.x f15, x8
li x8, 0x28fb377ce8ba6179
fmv.d.x f16, x8
li x8, 0xad2dab952b8ab5c7
fmv.d.x f17, x8
li x8, 0x1f061507c26267e4
fmv.d.x f18, x8
li x8, 0x3fe9e71339d115dc
fmv.d.x f19, x8
li x8, 0xa8304ccb893183f3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfcbdf2dfa55d9dab
sd x10, 0(x9)
li x10, 0x982c92c972f8376
sd x10, 8(x9)
li x10, 0x57662bd55e077320
sd x10, 16(x9)
li x10, 0xc9a2ff316382283e
sd x10, 24(x9)
li x10, 0xa919deacb6d8c835
sd x10, 32(x9)
li x10, 0x26c785be54398f68
sd x10, 40(x9)
li x10, 0xdbc31cfedff993a6
sd x10, 48(x9)
li x10, 0x4aa021b76d4a43b5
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
li x2, 2415919047
c.sdsp x14, 8(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x13, x19, 409
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 0(x12)
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f19, f13, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x9, 2415919056
c.lw x13, 16(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x14, rne
csrrs x15, fflags, x0
fminm.s f17, f13, f16
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.w f15, x16, dyn
csrrs x13, fflags, x0
fence.i
mulw x17, x18, x15
li x14, -2297379984555278510
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x20, cycle, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.d f17, f15, f17
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 9(x8)
divu x14, x13, x13
fence ior, ir
fmaxm.s f14, f20, f19
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x17
add x18, x13, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x20, 1739
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x13, x16
c.add x19, x19
fadd.s f15, f13, f14, rdn
csrrs x16, fflags, x0
li x2, 2415919054
c.sdsp x13, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x13, 36
fence.i
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 4(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x19, x20, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
csrrci x18, mtval, 2
fmadd.s f18, f16, f18, f19, rup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f20, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
rem x17, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3164469017366832565 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2592789941091019086 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.srli x13, 62
divuw x20, x19, x19
c.addi x20, 12
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x17, x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x16, 169
remw x13, x20, x14
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
li x11, 2415919053
sd x19, 3(x11)
fence.i
add x19, x14, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x18, f14, dyn
csrrs x18, fflags, x0
fence.i
fmin.s f15, f15, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.wu f14, x19
csrrs x18, fflags, x0
remu x13, x17, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x16
fltq.s x19, f19, f17
csrrs x18, fflags, x0
fence.i
fcvt.s.lu f17, x14, rmm
csrrs x13, fflags, x0
mul x14, x20, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919056
c.swsp x16, 4(sp)
divuw x17, x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x15, x20
srliw x14, x14, 9
ori x19, x20, 118
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919041
flw f19, 11(x11)
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x15
froundnx.d f17, f13, dyn
csrrs x17, fflags, x0
fmin.d f15, f20, f18
csrrs x15, fflags, x0
fmul.s f15, f13, f13, dyn
csrrs x13, fflags, x0
fsgnjn.d f18, f13, f20
csrrs x19, fflags, x0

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