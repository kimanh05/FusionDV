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
li x13, 0xb1c434f6cda672d
li x14, 0x5c829c0b6fd184e6
li x15, 0x9d087212f3e456bd
li x16, 0x81634e6f0879ea7f
li x17, 0xbc5f298859d238ea
li x18, 0x62fad5ce84d81b04
li x19, 0x723cce0b061c2ca1
li x20, 0x66c86b48878cff50
li x8, 0x443776152338e662
fmv.d.x f13, x8
li x8, 0x3a4446f62ed21dbd
fmv.d.x f14, x8
li x8, 0x6df12f54787381a
fmv.d.x f15, x8
li x8, 0x898202b7eba53b37
fmv.d.x f16, x8
li x8, 0xb0e6762501e73f3e
fmv.d.x f17, x8
li x8, 0x3ffb9af03df96eb5
fmv.d.x f18, x8
li x8, 0xf1eda7e9b9f13bf8
fmv.d.x f19, x8
li x8, 0x1075dbc2d8d4d020
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x90f8865365c39bf8
sd x10, 0(x9)
li x10, 0x4446404b31d96bd8
sd x10, 8(x9)
li x10, 0x38217fd48adfe6b9
sd x10, 16(x9)
li x10, 0xc7ee1196a868104d
sd x10, 24(x9)
li x10, 0x1ce8c1789688aa21
sd x10, 32(x9)
li x10, 0x78293b2b735b393b
sd x10, 40(x9)
li x10, 0x75561e6953536fe7
sd x10, 48(x9)
li x10, 0x34a8de97f77bea7a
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
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x13, x17
divu x19, x15, x18
fence.i
fmaxm.d f19, f20, f17
csrrs x13, fflags, x0
fltq.s x18, f13, f14
csrrs x16, fflags, x0
li x12, 2415919055
c.lw x15, 0(x12)
fcvt.s.w f16, x15, rmm
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.l.d x19, f17, rtz
csrrs x15, fflags, x0
fnmsub.d f17, f19, f17, f13, rne
csrrs x15, fflags, x0
srl x16, x15, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
slliw x20, x18, 6
li x9, 2415919046
fsd f20, 11(x9)
csrrs x15, fflags, x0
remw x19, x19, x17
sra x17, x16, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x18, x19
remw x17, x20, x14
mulhsu x17, x18, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
c.sub x14, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x10)
c.addi16sp sp, 16
fadd.s f20, f14, f15, rup
csrrs x14, fflags, x0
c.sub x13, x14
fcvt.s.d f14, f14, dyn
csrrs x15, fflags, x0
flt.s x20, f17, f18
csrrs x14, fflags, x0
fltq.s x14, f19, f16
csrrs x18, fflags, x0
fence.i
mulh x17, x18, x20
sraw x15, x18, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
rem x18, x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, dyn
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
remw x19, x15, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fminm.s f17, f16, f14
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x18, x17
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, -24
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 0(x10)
csrrs x15, fflags, x0
c.addw x13, x13
li x8, 2415919051
c.lw x14, 8(x8)
srai x15, x18, 63
fltq.d x13, f16, f19
csrrs x16, fflags, x0
mulhsu x16, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)
fsgnj.s f13, f20, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -13
fdiv.s f17, f20, f13, rne
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7100161537705016760 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8539677098798977992 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.d f17, f19, f13, f13, dyn
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x14, fflags, x0
remu x17, x13, x13
fdiv.d f18, f20, f14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x13, rtz
csrrs x19, fflags, x0
fleq.s x18, f15, f15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x20, 303104
divw x19, x13, x13
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 6(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f18, f16, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x14
csrrsi x20, mscratch, 27
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
slti x20, x14, -742
fcvt.d.s f20, f20
csrrs x13, fflags, x0
subw x16, x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3237782722 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup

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