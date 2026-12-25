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
li x13, 0xbf609e7dd32a8a0d
li x14, 0xbbf93debf6385c9e
li x15, 0x1a86a793470824e5
li x16, 0x886faaa9c9601def
li x17, 0x5a2718293bfb3dac
li x18, 0xf7d6bf7d303f9c28
li x19, 0x763cfc2fa0a35d66
li x20, 0xaa8e070b0b486e38
li x8, 0x5e68c950123443ad
fmv.d.x f13, x8
li x8, 0x16630aed7aa498b
fmv.d.x f14, x8
li x8, 0xfa22b04ef606f728
fmv.d.x f15, x8
li x8, 0x8b62024d1544e74a
fmv.d.x f16, x8
li x8, 0x56a683dae7715de5
fmv.d.x f17, x8
li x8, 0x2467061c505f5b76
fmv.d.x f18, x8
li x8, 0x2c1732a56257b609
fmv.d.x f19, x8
li x8, 0xbe7806da066c4a52
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf32a2ca470bc05de
sd x10, 0(x9)
li x10, 0x19be6e016a5b9c06
sd x10, 8(x9)
li x10, 0xf1260e3004822d2f
sd x10, 16(x9)
li x10, 0xee17af20f1c7691d
sd x10, 24(x9)
li x10, 0xf1717bc893fbb011
sd x10, 32(x9)
li x10, 0x954d1b89f2179a0d
sd x10, 40(x9)
li x10, 0x2fb4d7b69a9003d4
sd x10, 48(x9)
li x10, 0xf2ec22fad80834df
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
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 24
li x2, 2415919068
c.ldsp x16, 8(sp)
fadd.d f13, f14, f15, rdn
csrrs x19, fflags, x0
fence.i
c.mv x20, x15
fli.d f16, 0.25
csrrs x19, fflags, x0
fence.i
fcvt.d.l f14, x18, rup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x14
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
lui x16, 491520
srliw x14, x18, 16
xor x20, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrci x17, mscratch, 3
sra x16, x17, x15
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x18, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x18
divu x16, x20, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x19
li x2, 2415919061
c.lwsp x14, 4(sp)
flt.s x14, f14, f14
csrrs x17, fflags, x0
mulhu x15, x15, x18
fence.i
fleq.d x18, f15, f14
csrrs x16, fflags, x0
fence rw, ow
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x13, x14
fence.i
fcvt.s.l f14, x13, dyn
csrrs x14, fflags, x0
li x2, 2415919057
c.swsp x16, 4(sp)
fcvt.s.wu f15, x15, dyn
csrrs x17, fflags, x0
li x9, 2415919071
c.lw x13, 4(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f18, f15, f15
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x13
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x14
li x9, 2415919062
c.ld x13, 8(x9)
sll x13, x13, x19
flt.d x15, f17, f15
csrrs x13, fflags, x0
fround.s f15, f14, dyn
csrrs x18, fflags, x0
flt.d x17, f15, f16
csrrs x19, fflags, x0
feq.d x16, f19, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
add x14, x18, x13
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 4(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2282461367 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2315409105 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x12)
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rmm
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rdn
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.s f19, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919051
lh x19, 8(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f15, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
fcvt.d.w f16, x20
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x18, x19, x14
fsqrt.s f16, f16, dyn
csrrs x16, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 6(x10)
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x16, fflags, x0
fleq.d x19, f16, f14
csrrs x18, fflags, x0
li x11, 2415919037
c.lw x15, 16(x11)
fence.i
csrrwi x15, fcsr, 4
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x19, x14, -1855
flt.s x13, f15, f13
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 7578810678577335385 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -7791224719418514186 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 44
divuw x13, x20, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x18, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f19, f18, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f16, f14, f18
csrrs x16, fflags, x0
divu x16, x15, x15
fence.i
fence.i
c.addiw x20, 0
fli.d f17, 1.5
csrrs x14, fflags, x0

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