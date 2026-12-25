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
li x13, 0x8949576c2439826
li x14, 0x2344470c45fa8b87
li x15, 0x8c525bb0fc3348b8
li x16, 0xb6b5a72d0c0fda64
li x17, 0x52c97a1b48b56af5
li x18, 0x72cbe1fa37ddda54
li x19, 0x9a570a1354aaf2d2
li x20, 0xcd04e8537a56f64e
li x8, 0xd6a8bccf18426e08
fmv.d.x f13, x8
li x8, 0xea04bda5193e0a85
fmv.d.x f14, x8
li x8, 0x4fa0f650b33d32eb
fmv.d.x f15, x8
li x8, 0x3c6c2c79b7c7cd73
fmv.d.x f16, x8
li x8, 0xd32a48e79b495ce6
fmv.d.x f17, x8
li x8, 0x23efb93cfcbad37e
fmv.d.x f18, x8
li x8, 0x92df993ddd4159f0
fmv.d.x f19, x8
li x8, 0xcf2d2bfb9aae7ee7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1d9ed88416c36aa6
sd x10, 0(x9)
li x10, 0x7f8490953d397cb7
sd x10, 8(x9)
li x10, 0x5cb35118365af71
sd x10, 16(x9)
li x10, 0xfa134084700e5ecf
sd x10, 24(x9)
li x10, 0x7e12ec51ea58ede3
sd x10, 32(x9)
li x10, 0x959fc226e0c7a4bc
sd x10, 40(x9)
li x10, 0x5a77b8aee7d9419c
sd x10, 48(x9)
li x10, 0xf9569c69a97f35cf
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
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 11(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sltiu x15, x16, -493
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x20, f16, f13
csrrs x18, fflags, x0
and x19, x16, x17
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x13, x17
li x2, 2415919049
c.swsp x17, 0(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
andi x16, x18, 692
fltq.d x14, f13, f13
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x15, -1755
fltq.d x15, f17, f15
csrrs x14, fflags, x0
fltq.s x16, f13, f16
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 11(x10)
csrrs x19, fflags, x0
c.andi x15, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divu x17, x14, x13
fsub.d f20, f17, f16, rne
csrrs x14, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sub x13, x20, x17
li x11, 2415919061
c.lw x13, 12(x11)
li x20, 2
csrrw x17, frm, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fence.i
c.nop
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x13, x14
remuw x13, x13, x17
divw x19, x19, x16
fence.i
xori x20, x15, 341
flt.s x13, f20, f17
csrrs x17, fflags, x0
fcvt.d.l f13, x19, dyn
csrrs x16, fflags, x0
rem x15, x14, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x14, x20, x15
fence.i
fence.i
fcvt.s.wu f20, x20, rmm
csrrs x20, fflags, x0
srliw x16, x14, 7
csrrci x14, mtval2, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.lu f18, x20, dyn
csrrs x17, fflags, x0
fmaxm.d f14, f17, f14
csrrs x13, fflags, x0
srliw x15, x15, 8
c.xor x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919050
sd x14, 2(x11)
mulh x17, x19, x16
slti x13, x18, 634
fcvt.w.s x15, f13, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fence.i
fcvt.w.d x15, f13, rne
csrrs x19, fflags, x0
fsqrt.s f18, f13, rup
csrrs x15, fflags, x0
mul x18, x17, x20
fclass.s x17, f18
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 16(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
fleq.s x17, f19, f16
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x19, fflags, x0
subw x13, x16, x18
fsgnj.d f13, f16, f17
csrrs x16, fflags, x0
fcvt.l.d x16, f14, rtz
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x19, mcause, 8
fclass.s x20, f13
csrrs x19, fflags, x0
fence.i
li x18, 598522303521900539
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, mtval, x18
addw x13, x13, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
srai x13, x14, 36
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f15, f17, f19, f15, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x15, x14
fdiv.d f19, f15, f17, rne
csrrs x17, fflags, x0
fence.i
fleq.d x20, f14, f16
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x13, x15
fence.i
li x2, 2415919059
c.ldsp x16, 8(sp)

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