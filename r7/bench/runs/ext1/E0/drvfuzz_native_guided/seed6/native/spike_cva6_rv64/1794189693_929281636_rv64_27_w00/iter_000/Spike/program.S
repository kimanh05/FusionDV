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
li x13, 0x6ac26346966961d4
li x14, 0x7094382c15d147c2
li x15, 0x36d0530c2479438c
li x16, 0x77f1dbfc4117fae4
li x17, 0x3ac0222070b5dcf7
li x18, 0x506cbe6a24a5ccee
li x19, 0x7faffcb5e05d5285
li x20, 0xd99e8c549ab41f9a
li x8, 0xb6bce411f6a1ee0
fmv.d.x f13, x8
li x8, 0x7af1ed6220bcf903
fmv.d.x f14, x8
li x8, 0x7f56a6dfdaa7ee68
fmv.d.x f15, x8
li x8, 0x24c70c82a7e15514
fmv.d.x f16, x8
li x8, 0x66c0fbe93d2a8ba1
fmv.d.x f17, x8
li x8, 0xa81fe97840e96770
fmv.d.x f18, x8
li x8, 0x8fc1a60156dcda68
fmv.d.x f19, x8
li x8, 0x88c09b8903c01255
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbc11453c6fba822
sd x10, 0(x9)
li x10, 0x96421281ef1fcac
sd x10, 8(x9)
li x10, 0x1a0e4af389cd48a4
sd x10, 16(x9)
li x10, 0xc1345852bc274dd0
sd x10, 24(x9)
li x10, 0xac8d4b32e95d174f
sd x10, 32(x9)
li x10, 0x15ad2748d30b0e64
sd x10, 40(x9)
li x10, 0x5d2293bd8587d7e2
sd x10, 48(x9)
li x10, 0xe9b5c964be137cfd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fsub.s f13, f18, f17, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f18, f15, rne
csrrs x13, fflags, x0
fround.d f13, f20, dyn
csrrs x16, fflags, x0
fcvt.s.lu f20, x18, dyn
csrrs x19, fflags, x0
fence.i
li x15, -1282459023839064076
csrrc x17, dpc, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
add x19, x13, x16
fminm.s f17, f19, f19
csrrs x16, fflags, x0
c.ebreak
li x12, 2415919050
flw f16, 11(x12)
csrrs x14, fflags, x0
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.or x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2532265942807427816
csrrw x20, mtval, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
subw x14, x19, x17
fsgnjx.d f20, f15, f16
csrrs x16, fflags, x0
mulw x16, x16, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, -5
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x15, x16, 59
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f20, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.d x18, f19, rup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x19, x17
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x18
div x20, x20, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x9)
fmul.d f18, f20, f14, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2693151740 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1877644638 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f17, f17, f16, rup
csrrs x19, fflags, x0
srlw x17, x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 8
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
rem x20, x16, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x14, dyn
csrrs x15, fflags, x0
li x10, 2415919036
sb x14, 15(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f16, f13, f15, dyn
csrrs x20, fflags, x0
li x12, 2415919060
c.lw x14, 4(x12)
c.nop
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x15
csrrci x14, dscratch1, 24
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919049
c.swsp x17, 12(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x17, x17
c.slli x17, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x18, x13, 20
fmsub.s f16, f13, f14, f17, rne
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f13, f13
csrrs x13, fflags, x0
rem x17, x15, x19
c.xor x14, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x19, 1
lui x17, 98304
fmv.x.d x15, f16
csrrs x15, fflags, x0
li x9, 2415919063
fld f17, 5(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f14, f13, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 13(x12)
divw x18, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence iow, orw
xori x20, x15, 612
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x15, x13
fence.i
fence.i
fle.d x13, f17, f17
csrrs x15, fflags, x0
rem x17, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x14, 56
fmul.d f14, f18, f18, rup
csrrs x19, fflags, x0
fmv.x.w x16, f20
csrrs x16, fflags, x0
fmadd.d f14, f14, f17, f19, dyn
csrrs x19, fflags, x0
rem x13, x16, x19
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x13, dyn
csrrs x16, fflags, x0
fli.s f15, 1.25
csrrs x14, fflags, x0
c.srli x13, 30
fli.s f17, min
csrrs x19, fflags, x0
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x20
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x13, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 937046998 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1553514565 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f15, f14, f15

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