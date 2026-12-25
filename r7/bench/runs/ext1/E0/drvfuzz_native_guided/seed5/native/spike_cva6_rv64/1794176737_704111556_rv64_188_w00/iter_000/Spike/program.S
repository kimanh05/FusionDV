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
li x13, 0x86feef9ea8a87e57
li x14, 0xabd0ee2e61010a7
li x15, 0xb1fa2de261d42e0f
li x16, 0xbc93aa1c615b244e
li x17, 0xae24064aa16e1add
li x18, 0x345e5397fa44aaaf
li x19, 0xa880a0c10c738ef1
li x20, 0x1b3ed7c824e67da6
li x8, 0xe301a46d65199dcf
fmv.d.x f13, x8
li x8, 0x6e35210e8add407a
fmv.d.x f14, x8
li x8, 0x4a982f5be7c4161
fmv.d.x f15, x8
li x8, 0xa8ad36f9a9a18c2a
fmv.d.x f16, x8
li x8, 0xc2c4f7d95f275f86
fmv.d.x f17, x8
li x8, 0x6354148a113c41b2
fmv.d.x f18, x8
li x8, 0x7a4c9957ffa5f4ce
fmv.d.x f19, x8
li x8, 0x269bac2f1eb2a45
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca4ea92a7602ac47
sd x10, 0(x9)
li x10, 0x60174ae472c94dd7
sd x10, 8(x9)
li x10, 0x5f678cb40e08077b
sd x10, 16(x9)
li x10, 0x87b15f826f6f3978
sd x10, 24(x9)
li x10, 0xa4d76f9b7515289d
sd x10, 32(x9)
li x10, 0xd58240864ec9f9c5
sd x10, 40(x9)
li x10, 0x9eff095d32d3708e
sd x10, 48(x9)
li x10, 0xce03560e7a48c059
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
slt x19, x17, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
c.li x13, -21
fmsub.s f15, f14, f13, f13, dyn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x20
fmul.s f17, f14, f19, dyn
csrrs x16, fflags, x0
fmaxm.s f18, f18, f18
csrrs x19, fflags, x0
mulw x19, x16, x20
fence.i
fmadd.s f14, f17, f13, f14, dyn
csrrs x18, fflags, x0
fcvt.s.d f16, f13, dyn
csrrs x13, fflags, x0
fence.i
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f17, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 4(sp)
fnmadd.s f19, f16, f19, f20, rup
csrrs x15, fflags, x0
fence.i
fltq.s x19, f20, f17
csrrs x13, fflags, x0
c.ebreak
fmul.s f14, f20, f19, rup
csrrs x13, fflags, x0
fleq.d x20, f16, f13
csrrs x15, fflags, x0
feq.d x14, f18, f16
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
fadd.d f18, f17, f13, dyn
csrrs x16, fflags, x0
fence.i
fcvt.d.lu f15, x16, rdn
csrrs x15, fflags, x0
fcvt.d.lu f20, x13, dyn
csrrs x13, fflags, x0
fence.i
fcvt.l.d x16, f13, rne
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x18, x15
fadd.s f14, f18, f20, rmm
csrrs x18, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 3(x11)
c.srai x15, 31
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x16
fcvt.s.l f19, x14, rmm
csrrs x20, fflags, x0
li x8, 2415919046
flw f17, 16(x8)
csrrs x20, fflags, x0
fmaxm.d f19, f14, f15
csrrs x16, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 6(x8)
csrrs x16, fflags, x0
fli.s f15, 1.75
csrrs x19, fflags, x0
remw x16, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x19, x14
fmv.w.x f15, x16
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, dyn
csrrs x16, fflags, x0
li x20, 2011815752800174359
csrrw x15, dscratch0, x20
fmadd.s f20, f13, f17, f16, dyn
csrrs x14, fflags, x0
fmsub.s f18, f20, f16, f14, dyn
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
li x10, 2415919056
c.sw x14, 8(x10)
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 3(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
and x17, x14, x13
fence.i
c.nop
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x20, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x17, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x14, x13
fcvt.s.lu f15, x19, rup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x20, x20
fli.s f13, 65536.0
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
and x16, x17, x17
fmin.d f13, f13, f14
csrrs x18, fflags, x0
fence.i
fsgnjn.d f20, f20, f18
csrrs x17, fflags, x0
li x8, 2415919070
lbu x16, 14(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x16, -1810
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x13
fence.i
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919052
fld f18, 8(x12)
csrrs x15, fflags, x0
fltq.d x18, f14, f14
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x18
divuw x18, x16, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 18
fmv.x.w x19, f14
csrrs x19, fflags, x0
c.sub x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x20
andi x15, x20, -428
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -1622
divw x14, x16, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
and x18, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup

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