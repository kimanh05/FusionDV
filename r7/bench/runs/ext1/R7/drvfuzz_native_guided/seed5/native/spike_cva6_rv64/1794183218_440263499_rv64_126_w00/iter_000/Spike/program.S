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
li x13, 0xfb7d38307e6d7730
li x14, 0x3a76e799a6867e1a
li x15, 0xf7f258d96faf0698
li x16, 0xc03b003e119060e2
li x17, 0x9f585f2d913ec82e
li x18, 0xb597054e8ec03cd5
li x19, 0xb9d84e4e69c6e386
li x20, 0xd79c5c8a9b9bad2c
li x8, 0x50343fe392e7f321
fmv.d.x f13, x8
li x8, 0xc9357cef6779de65
fmv.d.x f14, x8
li x8, 0xd8cce0581d055acc
fmv.d.x f15, x8
li x8, 0xdddca61611d96bdc
fmv.d.x f16, x8
li x8, 0xf12490cd458d174c
fmv.d.x f17, x8
li x8, 0x59e4dc2932dd7d3
fmv.d.x f18, x8
li x8, 0xcc5432044f047178
fmv.d.x f19, x8
li x8, 0x98750f1ba990e32f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3fba848b2bc43ab6
sd x10, 0(x9)
li x10, 0x10a3e7df643b74b8
sd x10, 8(x9)
li x10, 0x7c23b89a8b570a32
sd x10, 16(x9)
li x10, 0xc19162a7b1afa8dc
sd x10, 24(x9)
li x10, 0x5b8bda06763c2d8a
sd x10, 32(x9)
li x10, 0x79bdad1cc2b68f3c
sd x10, 40(x9)
li x10, 0x64361a5fe635a90d
sd x10, 48(x9)
li x10, 0x7a82e1d9cdc5d5c9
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
slliw x19, x14, 7
fcvt.d.lu f18, x20, dyn
csrrs x13, fflags, x0
c.and x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x13, fflags, x0
fnmadd.s f20, f18, f16, f16, rmm
csrrs x17, fflags, x0
li x2, 2415919032
c.swsp x14, 12(sp)
fsub.s f16, f18, f16, dyn
csrrs x14, fflags, x0
fence.i
fsgnjn.s f14, f18, f18
csrrs x18, fflags, x0
fltq.d x17, f20, f15
csrrs x15, fflags, x0
remw x20, x14, x13
addi x15, x13, 1348
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f13, f17, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -1974014888739336666 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3811923418199608046 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3545757258888538549 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1969937104973557344 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.srai x15, 4
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
remuw x17, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x19, f15, f20
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 900033214 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1643595106 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srai x14, 35
li x9, 2415919071
c.lw x14, 12(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x18
li x8, 2415919061
c.sd x14, 8(x8)
li x2, 2415919061
c.ldsp x17, 0(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrwi x16, dscratch1, 31
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x14, f20, rup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x18, x14
fmaxm.s f19, f20, f17
csrrs x17, fflags, x0
fmax.d f15, f14, f19
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x16, x16
fcvt.d.w f13, x20
csrrs x17, fflags, x0
add x17, x19, x20
fence.i
fdiv.s f20, f16, f16, rtz
csrrs x19, fflags, x0
li x11, 2415919032
c.lw x14, 12(x11)
li x12, 2415919050
sd x18, 16(x12)
li x8, 2415919070
ld x13, 14(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 60
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rup
csrrs x14, fflags, x0
c.xor x15, x13
fcvt.l.d x20, f15, dyn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
mul x20, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x16
fence.i
fmin.s f17, f17, f14
csrrs x18, fflags, x0
li x12, 2415919065
fsw f15, 14(x12)
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x13
c.mv x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f14, f19, f15
csrrs x17, fflags, x0
mulhsu x16, x14, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x17, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
and x13, x13, x20
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mul x17, x15, x16
fle.s x13, f16, f14
csrrs x19, fflags, x0
fence.i
li x12, 2415919036
lw x17, 13(x12)
fround.s f19, f14, rdn
csrrs x19, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x15
fmadd.s f13, f20, f16, f14, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.w f19, x13, dyn
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.wu.s x19, f16, rne
csrrs x16, fflags, x0
fleq.d x17, f17, f20
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
remu x13, x18, x17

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