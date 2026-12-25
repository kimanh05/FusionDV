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
li x13, 0x62be4f4ece46d14c
li x14, 0x1fa5a23e2444f618
li x15, 0x2a50066dffdfc003
li x16, 0x772e11a66953dfa0
li x17, 0x552b3b02a4bcab68
li x18, 0x4a9eb60b175cf9c2
li x19, 0xce853247342604d6
li x20, 0xfb4a9cc15bf37314
li x8, 0xbd59c500c795beef
fmv.d.x f13, x8
li x8, 0xcf04b0f96749b972
fmv.d.x f14, x8
li x8, 0x7b49b73df9d9bd78
fmv.d.x f15, x8
li x8, 0x2927b8c0e8085c60
fmv.d.x f16, x8
li x8, 0xb136d25f43a7721f
fmv.d.x f17, x8
li x8, 0xbb9cf4c4c92abbc0
fmv.d.x f18, x8
li x8, 0xaca654141040713
fmv.d.x f19, x8
li x8, 0x7419d0bd4e0e44c7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xec112f0e451a919d
sd x10, 0(x9)
li x10, 0x6a7aebcba207e6b7
sd x10, 8(x9)
li x10, 0x7ba504353c19dff5
sd x10, 16(x9)
li x10, 0xc2c30d75e8e6f659
sd x10, 24(x9)
li x10, 0xbd7e8d588d4f600
sd x10, 32(x9)
li x10, 0xd4aa3931417ee0dd
sd x10, 40(x9)
li x10, 0x518148854ae567df
sd x10, 48(x9)
li x10, 0x7f348c3874fab661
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
fmaxm.d f19, f15, f20
csrrs x20, fflags, x0
fsqrt.d f16, f14, rup
csrrs x15, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 15(x10)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x9)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 5(x10)
csrrs x18, fflags, x0
slt x15, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mul x14, x16, x17
fsgnjn.d f20, f18, f18
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x14, rmm
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
c.lui x15, 0x10
fltq.d x20, f16, f15
csrrs x17, fflags, x0
xori x16, x19, 1903
li x9, 2415919045
lw x20, 13(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x19, x13
fence.i
mulw x19, x19, x19
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 8
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 4(x8)
csrrs x18, fflags, x0
fsub.s f19, f15, f13, rne
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.lu f14, x13, rup
csrrs x17, fflags, x0
subw x17, x15, x18
fence.i
divuw x18, x19, x14
fmul.s f13, f15, f15, rdn
csrrs x15, fflags, x0
rem x20, x19, x13
fminm.s f19, f17, f17
csrrs x17, fflags, x0
remuw x16, x17, x19
fsqrt.d f18, f20, rtz
csrrs x19, fflags, x0
fence.i
c.mv x18, x20
fcvt.s.d f16, f15, dyn
csrrs x20, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f14, f15, f18, f18, rtz
csrrs x17, fflags, x0
fence.i
li x12, 2415919048
c.ld x15, 16(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, rtz
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x14
fli.s f18, 2.0
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 56
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 10(x9)
mulh x15, x18, x20
fence.i
fltq.s x15, f18, f19
csrrs x19, fflags, x0
mulw x16, x15, x16
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x19
li x15, 1124664768
csrrw x19, dcsr, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
subw x16, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.xor x13, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x19
c.subw x14, x14
fsgnjn.d f20, f18, f15
csrrs x15, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.addiw x15, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fmin.d f17, f13, f13
csrrs x19, fflags, x0
fmadd.s f20, f13, f13, f13, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmv.x.w x15, f13
csrrs x15, fflags, x0
addw x15, x18, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x19
csrrs x17, fflags, x0
fsgnjn.s f16, f18, f18
csrrs x20, fflags, x0
srliw x16, x20, 25
c.subw x15, x14
fmaxm.s f18, f16, f17
csrrs x19, fflags, x0
add x19, x14, x14
c.srli x14, 43
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup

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