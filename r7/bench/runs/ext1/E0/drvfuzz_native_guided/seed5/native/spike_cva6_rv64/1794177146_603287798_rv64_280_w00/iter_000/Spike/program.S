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
li x13, 0x813ecb394a297864
li x14, 0xdf56ba2077e1e73c
li x15, 0x43d46cc99594840a
li x16, 0xad29f45b680942ea
li x17, 0x351060a0fcc1b76
li x18, 0xb2383c732700880c
li x19, 0x4bd9d06dc2ff807b
li x20, 0x943e9c723446746
li x8, 0x9b2f591be734f8d5
fmv.d.x f13, x8
li x8, 0xa78aaa3584007253
fmv.d.x f14, x8
li x8, 0xa9ac0031ac5704a1
fmv.d.x f15, x8
li x8, 0x88ee141033f8c3c4
fmv.d.x f16, x8
li x8, 0x15c0336659e36ab1
fmv.d.x f17, x8
li x8, 0x7eaa5b9d35cb0b35
fmv.d.x f18, x8
li x8, 0x33993f2df3498589
fmv.d.x f19, x8
li x8, 0x414ed9a85997a7ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x239f35400edf9064
sd x10, 0(x9)
li x10, 0xfbe447fbba1af49d
sd x10, 8(x9)
li x10, 0xd701631f03293647
sd x10, 16(x9)
li x10, 0x1172be56a3fbaa5e
sd x10, 24(x9)
li x10, 0x1a6bac1688ba1a4b
sd x10, 32(x9)
li x10, 0xac98dba392be99ba
sd x10, 40(x9)
li x10, 0x9cc27c511abafafd
sd x10, 48(x9)
li x10, 0x563cce41e70556d7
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
fsub.d f20, f15, f13, dyn
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x17, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x17, x15
fdiv.d f16, f19, f16, rmm
csrrs x13, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 15(x12)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
fmv.x.d x14, f15
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
csrrwi x18, mcause, 6
fnmsub.d f20, f16, f19, f19, rup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x17, x17
fcvt.s.lu f14, x15, rne
csrrs x16, fflags, x0
fcvt.s.wu f16, x14, rtz
csrrs x19, fflags, x0
fli.s f15, -1.0
csrrs x16, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x9)
li x9, 2415919037
c.ld x13, 16(x9)
fence.i
li x8, 2415919041
sd x14, 16(x8)
c.slli x17, 32
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 12(sp)
li x17, 1107468240
csrrw x17, dcsr, x17
li x12, 2415919072
c.sd x14, 8(x12)
sraiw x18, x13, 31
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f19, f14, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x16
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x16
froundnx.d f14, f18, rne
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
add x15, x13, x20
fleq.s x15, f13, f18
csrrs x17, fflags, x0
fcvt.wu.s x16, f14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
xori x18, x13, -367
fcvt.l.d x19, f16, rmm
csrrs x19, fflags, x0
addiw x14, x20, 206
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x17, x20, -55
fence.i
li x15, 1107985668
csrrc x19, dcsr, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srli x17, x16, 26
li x2, 2415919056
c.sdsp x13, 0(sp)
fence.i
remw x13, x19, x15
li x2, 2415919055
c.ldsp x17, 8(sp)
divu x17, x19, x20
div x19, x19, x14
li x8, 2415919037
lwu x13, 15(x8)
fle.d x19, f17, f19
csrrs x14, fflags, x0
fminm.s f20, f13, f13
csrrs x18, fflags, x0
sra x15, x15, x14
fence.i
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 13(x11)
csrrs x16, fflags, x0
lui x17, 77824
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x18, f20, f15
csrrs x18, fflags, x0
fle.s x19, f20, f18
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x13, x16, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2013895880881521133
csrrw x13, mtval2, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 0(sp)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 13(x11)
fmax.d f16, f19, f13
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x14
li x10, 2415919054
sw x18, 14(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919043
lb x18, 3(x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rmm
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 5(x11)
fmax.d f18, f17, f15
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x16, x19, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 39
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x16, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.s x20, f17, f17
csrrs x14, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 4(x9)
csrrs x15, fflags, x0
c.srai x13, 63
fleq.d x15, f16, f13
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x18, x13
c.sub x13, x13
fleq.s x20, f13, f18
csrrs x18, fflags, x0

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