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
li x13, 0x5de3fbadb1f97d43
li x14, 0x6f98ae3670943d35
li x15, 0xbfe123a5c6bd7084
li x16, 0x4c0286e8b0ef683f
li x17, 0x51fa733447b9752b
li x18, 0xc23658e81b3757e0
li x19, 0x3a9980f327b28a96
li x20, 0x1bd13cd4e6ce397e
li x8, 0x2c5fca6339d36fd9
fmv.d.x f13, x8
li x8, 0x164963dd275f0ece
fmv.d.x f14, x8
li x8, 0xf2172a50a523bfa8
fmv.d.x f15, x8
li x8, 0x7f281cb5c94f54e2
fmv.d.x f16, x8
li x8, 0x55952e90494cd91a
fmv.d.x f17, x8
li x8, 0x309e98092b3ef306
fmv.d.x f18, x8
li x8, 0xde30ed1b2b800601
fmv.d.x f19, x8
li x8, 0x9a61cda2dbeae230
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf0c2a78c7c5857b7
sd x10, 0(x9)
li x10, 0xa86c906b7763e260
sd x10, 8(x9)
li x10, 0xff67fb56b1d92af8
sd x10, 16(x9)
li x10, 0xdc6da7aaac407b6f
sd x10, 24(x9)
li x10, 0x91368de327cccff3
sd x10, 32(x9)
li x10, 0xf04881f9a6251d9f
sd x10, 40(x9)
li x10, 0x383167bd29892ad1
sd x10, 48(x9)
li x10, 0xd923b757d7262b9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 16(sp)
fsgnjn.s f16, f19, f20
csrrs x20, fflags, x0
fmsub.d f16, f13, f20, f14, dyn
csrrs x15, fflags, x0
fence.i
sltiu x16, x14, -201
fence.i
li x12, 2415919068
fld f15, 3(x12)
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x14, x20
mulh x13, x17, x13
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -3
c.nop
fence.i
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 3(x11)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f15, 0.3125
csrrs x17, fflags, x0
li x8, 2415919054
lhu x17, 8(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4530856300532117457 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -9215116018875014700 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addw x15, x15
li x11, 2415919053
flw f15, 14(x11)
csrrs x14, fflags, x0
c.slli x18, 63
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x17, x17
sltiu x16, x13, -1352
sra x15, x16, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
c.andi x15, 7
fsub.s f14, f18, f19, rtz
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x13, x20
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 15(x9)
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f18, f14, f14
csrrs x17, fflags, x0
mul x13, x13, x20
remw x15, x19, x14
slliw x19, x20, 20
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rdn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
c.slli x18, 9
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mul x19, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
fmv.x.w x17, f20
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919060
fsd f19, 10(x12)
csrrs x13, fflags, x0
fsub.s f14, f19, f14, rdn
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fmv.w.x f20, x16
csrrs x14, fflags, x0
fence.i
fsgnj.d f20, f15, f19
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x20
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 2(x10)
csrrs x13, fflags, x0
c.add x14, x20
li x2, 2415919048
c.lwsp x20, 16(sp)
fence.i
fmadd.s f16, f14, f19, f19, dyn
csrrs x14, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x19, cycle, 8
li x18, -438502199029811987
csrrs x19, dscratch0, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
slliw x13, x20, 1
mul x20, x18, x13
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 4(x11)
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 12
divu x20, x15, x19
feq.d x14, f19, f19
csrrs x13, fflags, x0
remw x19, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x13, f13, rne
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x17, x18, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
remuw x20, x18, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x17, 723
fnmadd.d f15, f17, f14, f15, dyn
csrrs x13, fflags, x0
fence.i
c.ebreak
fmadd.s f18, f14, f16, f16, rne
csrrs x19, fflags, x0
fround.d f15, f13, rup
csrrs x14, fflags, x0
fmin.d f19, f13, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919048
ld x14, 1(x9)
fdiv.s f14, f18, f13, dyn
csrrs x17, fflags, x0
fence.i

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