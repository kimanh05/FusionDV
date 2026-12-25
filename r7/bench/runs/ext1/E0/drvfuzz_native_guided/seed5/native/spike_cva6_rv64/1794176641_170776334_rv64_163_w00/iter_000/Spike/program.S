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
li x13, 0x3747b2096b80f1f0
li x14, 0x7dd478fd243ede07
li x15, 0x5a3f45f1b6c6f896
li x16, 0x825eab0fc6f7e643
li x17, 0xcacb2be22773f5f4
li x18, 0x3b180d47ff3bad16
li x19, 0xe9e6126c2c0ad8bd
li x20, 0xa4894f834d7640de
li x8, 0x993c3dd4fe77836a
fmv.d.x f13, x8
li x8, 0x239e3ef758a1cbd0
fmv.d.x f14, x8
li x8, 0x5e3119b087363f5
fmv.d.x f15, x8
li x8, 0x22ff3dc7b74adf99
fmv.d.x f16, x8
li x8, 0xd35063636846e81b
fmv.d.x f17, x8
li x8, 0x31b2c33de36f4bb0
fmv.d.x f18, x8
li x8, 0x283a107e7b2c3cb1
fmv.d.x f19, x8
li x8, 0x6204ce75c0cc2079
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa1e52928a989f7d2
sd x10, 0(x9)
li x10, 0x3458ddc274decd8a
sd x10, 8(x9)
li x10, 0xde2d0a88daf1e0ae
sd x10, 16(x9)
li x10, 0x8c7fb3e4f95db547
sd x10, 24(x9)
li x10, 0xa27716690f915862
sd x10, 32(x9)
li x10, 0x74a44c099a46ba2c
sd x10, 40(x9)
li x10, 0xf1547f2af4ad028f
sd x10, 48(x9)
li x10, 0x5b2bfe1e3bb81d47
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
csrrci x19, dscratch1, 18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
li x11, 2415919034
fsd f15, 7(x11)
csrrs x19, fflags, x0
div x20, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addi x16, -5
fmul.d f17, f13, f17, dyn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -31
c.srli x15, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addi x14, -29
fclass.s x16, f13
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, 11
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fmul.d f13, f15, f14, dyn
csrrs x20, fflags, x0
remw x13, x18, x18
fmax.s f15, f18, f13
csrrs x13, fflags, x0
froundnx.s f18, f15, rne
csrrs x13, fflags, x0
mulhsu x19, x18, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x19
fsgnjn.s f14, f15, f19
csrrs x16, fflags, x0
sub x16, x17, x16
flt.s x19, f19, f20
csrrs x18, fflags, x0
fence.i
fmv.x.w x17, f14
csrrs x14, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x18, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x15, x13, -1153
fcvt.s.l f13, x19, rup
csrrs x18, fflags, x0
fsgnjn.s f20, f13, f14
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x16, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f13, f20, rne
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x2, 2415919055
c.ldsp x16, 0(sp)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 2(x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x18, x20, x19
fence.i
fminm.d f17, f19, f19
csrrs x20, fflags, x0
mulw x18, x20, x19
li x8, 2415919057
sh x16, 6(x8)
csrrsi x13, dcsr, 24
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
subw x19, x16, x17
li x8, 2415919032
fld f15, 4(x8)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
fli.d f14, 2.5
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f20, f17, f20
csrrs x14, fflags, x0
c.li x18, 13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, -954
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4535178224420573768 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 6964203990480905565 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f16, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
srl x17, x18, x19
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x11)
fence.i
csrrci x16, mcause, 18
divuw x14, x16, x13
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x11)
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, dyn
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 0(sp)
fence.i
fcvtmod.w.d x20, f16, rtz
csrrs x18, fflags, x0
flt.s x17, f14, f13
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x19, x16
srl x15, x14, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x20
rem x20, x14, x18
fmin.s f13, f17, f18
csrrs x20, fflags, x0
fle.d x14, f15, f14
csrrs x13, fflags, x0
fence.i
fle.s x16, f18, f20
csrrs x20, fflags, x0
fli.d f18, 0x1.0p-4
csrrs x16, fflags, x0
divu x20, x20, x13
csrrwi x16, fflags, 5
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x17, -1202
fminm.s f19, f15, f15
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x19, x14, x18
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x16, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x13, fflags, x0
c.addiw x18, 1
fence.i
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 11(x8)
csrrs x15, fflags, x0
li x20, -161270450196463737
csrrw x14, time, x20
fmsub.d f20, f16, f15, f13, rne
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand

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