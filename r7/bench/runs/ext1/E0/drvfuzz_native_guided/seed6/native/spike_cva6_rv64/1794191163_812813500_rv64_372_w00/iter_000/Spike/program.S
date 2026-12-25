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
li x13, 0xdb08f38e6f03b97c
li x14, 0x10078a131d594bef
li x15, 0x84f969b378d08c1d
li x16, 0xec0493595abc6d8e
li x17, 0x130abbd14b178fee
li x18, 0x5a18d2ad41b26bad
li x19, 0x5ca7df8242aabab4
li x20, 0x100e28c752abad25
li x8, 0xa30dd461911139cb
fmv.d.x f13, x8
li x8, 0x682a0bde541898a4
fmv.d.x f14, x8
li x8, 0x28dab571b3aa8006
fmv.d.x f15, x8
li x8, 0xf5e0cbe4cc3c4fe9
fmv.d.x f16, x8
li x8, 0xc89b7f70075576a1
fmv.d.x f17, x8
li x8, 0x1cae91c4780493a1
fmv.d.x f18, x8
li x8, 0xe588ccec20fad0df
fmv.d.x f19, x8
li x8, 0xe84a4b8ada9c2fb2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x53f66f57f1c2fe7b
sd x10, 0(x9)
li x10, 0x99e1f01c8f1dc50d
sd x10, 8(x9)
li x10, 0xbd538bf426a4b97c
sd x10, 16(x9)
li x10, 0x33aaa5a2868d0db2
sd x10, 24(x9)
li x10, 0xa938b1b7fe64d8f7
sd x10, 32(x9)
li x10, 0xc5440c944554b5cf
sd x10, 40(x9)
li x10, 0xc43176c29b9b80e6
sd x10, 48(x9)
li x10, 0xdbe1342bb935e535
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
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
li x17, -8126058439969105337
csrrc x13, mtval2, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x17
li x8, 2415919047
c.sd x15, 8(x8)
rem x17, x20, x16
li x11, 2415919052
c.sw x13, 4(x11)
fmv.d.x f13, x14
csrrs x19, fflags, x0
fmsub.s f14, f19, f17, f14, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x16, x14
c.addw x13, x13
fmin.s f20, f20, f20
csrrs x14, fflags, x0
fence.i
mulh x14, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fdiv.s f15, f19, f20, dyn
csrrs x17, fflags, x0
fcvt.s.l f16, x14, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x17
fminm.s f20, f14, f18
csrrs x19, fflags, x0
srai x15, x16, 52
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 9(x8)
fsgnjx.d f13, f17, f16
csrrs x19, fflags, x0
add x17, x18, x14
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x15, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.s f19, f20, rdn
csrrs x15, fflags, x0
fsgnj.d f16, f19, f16
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x15, 62
div x19, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x15
fmin.d f13, f19, f20
csrrs x19, fflags, x0
fmv.d.x f13, x20
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x14
fcvt.d.wu f16, x14
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2576361890 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3797689615 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 12(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.wu f13, x16
csrrs x18, fflags, x0
fence.i
fcvt.l.d x13, f20, dyn
csrrs x14, fflags, x0
fmsub.s f15, f17, f19, f13, rdn
csrrs x16, fflags, x0
slt x13, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrwi x18, dscratch0, 21
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
fmsub.d f19, f16, f14, f13, dyn
csrrs x14, fflags, x0
c.addi x20, 6
csrrci x16, dpc, 16
mul x15, x18, x17
srlw x13, x15, x20
fcvt.wu.s x13, f16, dyn
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
froundnx.d f18, f13, rup
csrrs x13, fflags, x0
c.ebreak
c.srli x15, 33
lui x20, 700416
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 16(x11)
fence.i
li x2, 2415919063
c.lwsp x17, 4(sp)
fcvt.w.s x17, f18, rne
csrrs x13, fflags, x0
fence.i
li x15, -602457171861682303
csrrw x17, mtval2, x15
fence.i
c.slli x18, 28
li x20, 0 # SDModel boundary_value: integer boundary operand
and x15, x20, x13
fmv.d.x f19, x17
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addi x17, -26
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x14
fence iow, io
mulhsu x19, x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup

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