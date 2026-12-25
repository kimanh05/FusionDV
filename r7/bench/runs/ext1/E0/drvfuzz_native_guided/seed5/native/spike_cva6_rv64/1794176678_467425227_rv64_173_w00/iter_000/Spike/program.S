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
li x13, 0xcfc13bc79b91620d
li x14, 0x972a345460d1d8e
li x15, 0x780eadae24d5bc2b
li x16, 0x8e9ea7465da8c46e
li x17, 0x239dfb88ddb475a3
li x18, 0xc25a707fc651ff26
li x19, 0x519f5c36560dd280
li x20, 0xcda5e2d34a6f7945
li x8, 0x6c761e5cf76594c5
fmv.d.x f13, x8
li x8, 0x366a2602b7170e06
fmv.d.x f14, x8
li x8, 0x2f31c4a14d2fdf1c
fmv.d.x f15, x8
li x8, 0x3b0998cfb496eac5
fmv.d.x f16, x8
li x8, 0x5f3086e832235d15
fmv.d.x f17, x8
li x8, 0xdba027b80dcf122b
fmv.d.x f18, x8
li x8, 0x8f626c86a2c083a8
fmv.d.x f19, x8
li x8, 0x4d2581e6ef9a0144
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x29776fd255e1b380
sd x10, 0(x9)
li x10, 0xb69bf9eed3f0bfe4
sd x10, 8(x9)
li x10, 0xb77a9bbf2d5b8efe
sd x10, 16(x9)
li x10, 0xc0b11570e0453c12
sd x10, 24(x9)
li x10, 0x54048bf5f460b911
sd x10, 32(x9)
li x10, 0xd08a86cfbe8fb0f4
sd x10, 40(x9)
li x10, 0xfc09dbdfa628664e
sd x10, 48(x9)
li x10, 0x5cf81cafb6ba47d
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
fnmadd.d f19, f14, f13, f19, dyn
csrrs x17, fflags, x0
c.nop
fence.i
c.srai x14, 48
fcvt.s.d f13, f18, rtz
csrrs x18, fflags, x0
fcvt.d.l f14, x19, rmm
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fclass.s x15, f14
csrrs x13, fflags, x0
fdiv.d f18, f17, f17, rne
csrrs x17, fflags, x0
mul x18, x16, x17
li x10, 2415919038
c.ld x13, 8(x10)
fli.s f13, 1.25
csrrs x17, fflags, x0
c.li x14, 14
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x15, x16, 275
fence.i
fence.i
c.srli x13, 56
li x12, 2415919045
lh x18, 3(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919057
sb x16, 12(x9)
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x14
fcvt.w.d x13, f20, rdn
csrrs x14, fflags, x0
fmax.s f19, f15, f17
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x14
slliw x20, x14, 10
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x14
li x8, 2415919061
lbu x19, 8(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x19, x15, x15
remw x19, x13, x17
csrrci x20, frm, 29
c.li x17, -30
fcvt.d.wu f18, x19
csrrs x16, fflags, x0
c.lui x16, 0xfffe1
fence r, io
li x9, 2415919036
fld f17, 16(x9)
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 9(x12)
c.sub x13, x13
fminm.s f19, f14, f16
csrrs x20, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x18, x15
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x13, x18
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 10(x10)
remu x19, x15, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x18
csrrwi x17, cycle, 12
c.subw x13, x13
fcvt.s.d f14, f18, dyn
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x13, fflags, x0
fence.i
fmul.s f19, f13, f20, dyn
csrrs x19, fflags, x0
fence.i
c.addw x14, x14
fltq.s x18, f17, f15
csrrs x15, fflags, x0
fmax.d f13, f15, f19
csrrs x14, fflags, x0
fence.i
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 7(x10)
csrrs x15, fflags, x0
fence.i
fence.tso
fltq.d x13, f13, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f18, f14, f20, f14, dyn
csrrs x16, fflags, x0
fsqrt.s f17, f16, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2347055145 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1863376147 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919037
sw x16, 1(x11)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x16
fsgnj.s f16, f17, f14
csrrs x18, fflags, x0
fcvt.lu.s x13, f16, rtz
csrrs x19, fflags, x0
feq.s x16, f18, f20
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x8)
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919054
lw x20, 13(x11)
fmadd.d f17, f20, f14, f14, dyn
csrrs x17, fflags, x0
fle.d x16, f15, f15
csrrs x15, fflags, x0
fmv.x.d x17, f18
csrrs x18, fflags, x0
divuw x16, x17, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x15, x13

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