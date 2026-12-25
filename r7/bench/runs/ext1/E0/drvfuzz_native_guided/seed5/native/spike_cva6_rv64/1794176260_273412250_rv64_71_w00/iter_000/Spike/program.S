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
li x13, 0x78aec3dbffae81a8
li x14, 0xb1fbf1f0b872dd35
li x15, 0x85eec2695b68e5f4
li x16, 0x9dbf560c8a3f57bd
li x17, 0x12c7dc0f481a1e40
li x18, 0x94d7765cf6bc569e
li x19, 0x951610e1ab31ec54
li x20, 0x66e68b40b685bf9b
li x8, 0xda3cdaa12900f677
fmv.d.x f13, x8
li x8, 0x7b0d03c1fc60a0a3
fmv.d.x f14, x8
li x8, 0x35d460f11e98edf9
fmv.d.x f15, x8
li x8, 0x6a5afdc525c35902
fmv.d.x f16, x8
li x8, 0x5eaf81ec27f68d77
fmv.d.x f17, x8
li x8, 0x984172bda0c2299b
fmv.d.x f18, x8
li x8, 0xd9e42eaee07cbf72
fmv.d.x f19, x8
li x8, 0x834754c9209c4024
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x953097cdad71432f
sd x10, 0(x9)
li x10, 0x6302ccb37b97cf42
sd x10, 8(x9)
li x10, 0x39ab829ac13c349d
sd x10, 16(x9)
li x10, 0x2798a7914891bbda
sd x10, 24(x9)
li x10, 0x6266e00e164349be
sd x10, 32(x9)
li x10, 0x3513295b9f4e99dc
sd x10, 40(x9)
li x10, 0xd5fd013a6ee0ed97
sd x10, 48(x9)
li x10, 0x7b171ac1022db173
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
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x18
fsgnjn.s f16, f17, f17
csrrs x15, fflags, x0
c.srai x15, 12
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 12
feq.d x19, f14, f15
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rtz
csrrs x13, fflags, x0
fence.i
fmin.d f18, f17, f19
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x16, x16, -1849
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 2(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmsub.s f19, f18, f20, f18, dyn
csrrs x19, fflags, x0
fence.i
c.lui x20, 0x2
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919035
c.sw x14, 8(x10)
mulhsu x15, x18, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, rne
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x19, x16, 54
fsgnjn.s f18, f19, f17
csrrs x14, fflags, x0
fminm.s f15, f19, f16
csrrs x15, fflags, x0
fmv.x.w x19, f18
csrrs x16, fflags, x0
c.addi16sp sp, 16
or x15, x17, x20
fli.d f14, -1.0
csrrs x13, fflags, x0
fence.i
fcvt.d.wu f19, x17
csrrs x19, fflags, x0
divuw x16, x14, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
mulhu x17, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x17, f19, f17
csrrs x19, fflags, x0
div x17, x18, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x17, x15
fmax.s f13, f17, f17
csrrs x19, fflags, x0
fcvt.d.w f15, x13
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 42
c.li x13, 29
mulhsu x13, x16, x18
fcvt.s.l f14, x18, rtz
csrrs x13, fflags, x0
fcvt.d.s f15, f17
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919062
flw f20, 14(x8)
csrrs x18, fflags, x0
li x8, 2415919041
c.ld x13, 16(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, rtz
csrrs x17, fflags, x0
fdiv.s f15, f18, f16, dyn
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x17
fli.s f19, 0.625
csrrs x17, fflags, x0
li x12, 2415919071
lhu x20, 15(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
fsub.d f14, f17, f19, dyn
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x18, x15, x16
fnmsub.s f15, f20, f14, f14, rtz
csrrs x15, fflags, x0
fence.i
fclass.d x14, f17
csrrs x19, fflags, x0
fsgnjn.s f14, f18, f17
csrrs x14, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, rmm
csrrs x15, fflags, x0
fence.i
fmsub.d f20, f17, f13, f18, dyn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rdn
csrrs x15, fflags, x0
fsgnjn.d f18, f17, f17
csrrs x18, fflags, x0
divw x14, x16, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x20, x20, -1263
li x11, 2415919057
c.sd x15, 8(x11)
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919061
sb x13, 12(x12)
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 6(x8)
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup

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