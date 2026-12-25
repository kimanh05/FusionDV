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
li x13, 0x6727e56cc4551ac6
li x14, 0xd57cb92971cd3636
li x15, 0x4d05bd041f324b39
li x16, 0x6972033829acca46
li x17, 0x3fe78c3a17a69da9
li x18, 0x97510bd36bf750e2
li x19, 0xdd3d3a0726832c74
li x20, 0x7adb33ee8ad442f9
li x8, 0xaeb55c504481657
fmv.d.x f13, x8
li x8, 0x2231e6ca0951b045
fmv.d.x f14, x8
li x8, 0xe073aa93aaa38477
fmv.d.x f15, x8
li x8, 0x130d73394d731ccf
fmv.d.x f16, x8
li x8, 0xc54dd4ab06ea5d68
fmv.d.x f17, x8
li x8, 0xbe6f4a1f48c8501f
fmv.d.x f18, x8
li x8, 0xe059f7e9bd77ea8f
fmv.d.x f19, x8
li x8, 0x4d1d6ed6af7d311c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x961b3ac386f3afa
sd x10, 0(x9)
li x10, 0xcd6719bf30d28e77
sd x10, 8(x9)
li x10, 0xe2c32e85f7c61a11
sd x10, 16(x9)
li x10, 0xf8a874b18c436172
sd x10, 24(x9)
li x10, 0xf4ae01ca7e3afb4a
sd x10, 32(x9)
li x10, 0x135d0ff0daa1ed84
sd x10, 40(x9)
li x10, 0xb2436d045e44abca
sd x10, 48(x9)
li x10, 0x21a4204f1856ee8f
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
srlw x20, x20, x16
lui x18, 864256
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x12)
fsub.s f14, f16, f13, dyn
csrrs x13, fflags, x0
c.lui x15, 0x6
li x19, -4573800595157999088
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x19
fcvt.d.s f20, f19
csrrs x20, fflags, x0
li x2, 2415919049
c.ldsp x18, 8(sp)
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x13
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 10(x9)
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fltq.d x16, f20, f17
csrrs x15, fflags, x0
divu x20, x20, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x13, fflags, x0
fminm.d f19, f15, f14
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x13
fence.i
csrrsi x13, mtval2, 29
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x18, x19
fnmadd.s f18, f14, f19, f13, rmm
csrrs x20, fflags, x0
lui x13, 700416
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 10(x11)
li x9, 2415919063
fld f14, 0(x9)
csrrs x17, fflags, x0
fcvt.w.s x17, f16, rtz
csrrs x15, fflags, x0
fleq.d x14, f14, f14
csrrs x15, fflags, x0
lui x19, 462848
fli.d f20, 0.75
csrrs x16, fflags, x0
srliw x13, x18, 26
fround.s f19, f18, rtz
csrrs x15, fflags, x0
mulh x17, x13, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x13
fmaxm.s f16, f19, f14
csrrs x16, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x15
divuw x18, x19, x17
fnmadd.s f13, f18, f13, f13, rmm
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addw x15, x15
subw x16, x16, x16
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 1
fence.i
li x18, -3096905277344019298
csrrw x13, mtval, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919048
c.swsp x13, 16(sp)
fcvt.l.d x18, f18, dyn
csrrs x16, fflags, x0
divw x17, x19, x19
fle.d x15, f20, f19
csrrs x17, fflags, x0
fence.i
fence.i
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fsgnjn.d f13, f16, f17
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x17, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x15
fcvt.w.d x20, f17, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.lu.s x13, f15, rup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rdn
csrrs x16, fflags, x0
fence.i
fnmsub.s f17, f16, f19, f19, dyn
csrrs x16, fflags, x0
li x9, 2415919054
fsd f16, 12(x9)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.s.wu f14, x17, dyn
csrrs x14, fflags, x0
fsqrt.s f17, f20, rne
csrrs x13, fflags, x0
c.addi x19, -30
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 3(x10)
li x2, 2415919071
c.swsp x19, 4(sp)
csrrwi x14, mscratch, 19
li x8, 2415919068
lw x14, 3(x8)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x8)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrci x17, mcause, 8
c.li x17, 4
c.or x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmadd.d f16, f13, f20, f20, rdn
csrrs x18, fflags, x0
fleq.s x18, f16, f20
csrrs x13, fflags, x0
fsgnj.s f15, f19, f19
csrrs x13, fflags, x0
flt.d x15, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
sltu x17, x18, x14
fence.i
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 5(x8)
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x20, x18, x14
c.lui x17, 0x7
c.lui x14, 0x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup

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