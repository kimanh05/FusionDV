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
li x13, 0x7a172afa58410ada
li x14, 0x4cccfb12d710fd20
li x15, 0x38f3d69a58e7b25
li x16, 0x65d4d47983f988ee
li x17, 0x4c059e2a41971f8d
li x18, 0x6cf605cce3a702ee
li x19, 0x36aa5b2a4b1f185
li x20, 0xfd498ab040b0012d
li x8, 0x8d1e90baeb7f7ca3
fmv.d.x f13, x8
li x8, 0x1bb32aeae643abf3
fmv.d.x f14, x8
li x8, 0x99d8bad5d623f3cf
fmv.d.x f15, x8
li x8, 0x57142e7fa3495acd
fmv.d.x f16, x8
li x8, 0x505d55a9fa8fed62
fmv.d.x f17, x8
li x8, 0x63a6d6ae2580b7a3
fmv.d.x f18, x8
li x8, 0xab3229230f869c99
fmv.d.x f19, x8
li x8, 0x2e11f8195e84bdcd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7b0f6759a1678872
sd x10, 0(x9)
li x10, 0x99be47afb63c82f0
sd x10, 8(x9)
li x10, 0xc4fd3e194d954689
sd x10, 16(x9)
li x10, 0xec7cb769593b0f10
sd x10, 24(x9)
li x10, 0x9a51494cfb257cc3
sd x10, 32(x9)
li x10, 0xdcae716a93613b3f
sd x10, 40(x9)
li x10, 0x48dcbe57f26a89d7
sd x10, 48(x9)
li x10, 0x7738e327fcec7534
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
fmax.s f17, f18, f13
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x19, x13
c.nop
fence.i
rem x13, x17, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x20, 149
fence.i
c.srli x15, 5
srlw x19, x13, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x20
fence.i
li x11, 2415919058
flw f18, 8(x11)
csrrs x13, fflags, x0
li x2, 2415919037
c.ldsp x19, 8(sp)
li x8, 2415919065
sb x17, 0(x8)
fmv.x.w x20, f19
csrrs x19, fflags, x0
csrrci x20, time, 18
fence.i
fsqrt.s f20, f18, rup
csrrs x18, fflags, x0
li x8, 2415919050
sh x15, 14(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x19
mulh x16, x16, x17
fclass.d x16, f19
csrrs x15, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x13, x20, x19
fmsub.s f20, f16, f20, f17, dyn
csrrs x13, fflags, x0
csrrwi x16, frm, 8
fmul.s f18, f14, f14, dyn
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
sraw x14, x13, x16
fsub.d f18, f17, f15, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x11)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x13
fcvt.d.l f15, x18, dyn
csrrs x20, fflags, x0
li x9, 2415919033
fld f17, 16(x9)
csrrs x14, fflags, x0
fence.i
fmv.w.x f19, x18
csrrs x13, fflags, x0
fmax.s f19, f14, f14
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
c.srai x15, 23
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x19, x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x14
sraw x16, x20, x16
feq.d x19, f19, f15
csrrs x15, fflags, x0
fmv.w.x f14, x14
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, rtz
csrrs x17, fflags, x0
fence.i
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
mulhu x16, x20, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x19, x18
fcvt.wu.s x19, f19, dyn
csrrs x19, fflags, x0
flt.s x13, f18, f17
csrrs x18, fflags, x0
fsgnjn.d f13, f14, f14
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x13, -16
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
fadd.s f17, f16, f19, rmm
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, dyn
csrrs x20, fflags, x0
fmv.x.w x19, f20
csrrs x13, fflags, x0
feq.d x17, f16, f17
csrrs x20, fflags, x0
addiw x18, x20, -1980
li x19, -9223372036854775801
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x18, mcause, x19
feq.s x20, f20, f15
csrrs x13, fflags, x0
sub x18, x17, x17
subw x19, x16, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.s f15, f20, f19, rmm
csrrs x16, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 15(x10)
fltq.d x13, f18, f16
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x14
srli x18, x16, 30
ori x14, x17, 218
csrrwi x15, dcsr, 1
remuw x13, x15, x15
c.lui x13, 0xfffe7
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x17
fdiv.d f17, f20, f18, rtz
csrrs x16, fflags, x0
c.nop
li x8, 2415919035
fld f14, 15(x8)
csrrs x19, fflags, x0
fcvt.d.s f20, f14
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x17
fnmadd.s f15, f20, f18, f14, rdn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
fli.d f20, 1.5
csrrs x20, fflags, x0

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