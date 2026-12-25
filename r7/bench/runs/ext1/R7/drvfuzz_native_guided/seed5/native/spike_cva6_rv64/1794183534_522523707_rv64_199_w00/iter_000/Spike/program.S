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
li x13, 0x2dc850b00378e5c2
li x14, 0x82fbed773592be74
li x15, 0x5f581b846bfe9360
li x16, 0x2726bfc84a764c52
li x17, 0x77d6987d8a08f316
li x18, 0x2ef9694a76cfa70d
li x19, 0x76e97d1a91ac847a
li x20, 0x463582cb896b763
li x8, 0x1625a48a70579a45
fmv.d.x f13, x8
li x8, 0x659e4937be54770c
fmv.d.x f14, x8
li x8, 0x392da8941d1b29ed
fmv.d.x f15, x8
li x8, 0x4c486a7cef923a61
fmv.d.x f16, x8
li x8, 0xdd09bc6732642c4
fmv.d.x f17, x8
li x8, 0x6027f53e4123c325
fmv.d.x f18, x8
li x8, 0x52d439850376079f
fmv.d.x f19, x8
li x8, 0xaf08943c1d85d0ad
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xee4dcd13b4a568f2
sd x10, 0(x9)
li x10, 0xca8488414f61654d
sd x10, 8(x9)
li x10, 0xc76feaa23e18ac4e
sd x10, 16(x9)
li x10, 0x3f135c29ec5ad7ad
sd x10, 24(x9)
li x10, 0x3d1d14f7a1efb5ba
sd x10, 32(x9)
li x10, 0x84861bf5f15bfb98
sd x10, 40(x9)
li x10, 0x58fadbd9012aa18f
sd x10, 48(x9)
li x10, 0x9415e80e08f2c072
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
remu x17, x17, x20
fnmsub.d f15, f18, f18, f13, rne
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x16, x18, 9
fence.i
sltu x15, x19, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 23
li x8, 2415919034
fsd f17, 12(x8)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 40
fsqrt.s f17, f14, rup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.and x14, x13
fcvt.wu.s x18, f18, rtz
csrrs x14, fflags, x0
sraw x13, x19, x18
c.lui x20, 0xffff0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x20, x19, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.x.w x16, f17
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x14
csrrsi x17, dscratch0, 2
li x8, 2415919047
lbu x16, 4(x8)
fmul.s f18, f15, f15, dyn
csrrs x19, fflags, x0
fsub.s f19, f16, f13, rne
csrrs x20, fflags, x0
rem x18, x19, x13
csrrsi x15, mcause, 19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x14, x14
divuw x13, x15, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x18, 87
mul x20, x19, x14
froundnx.s f16, f20, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi16sp sp, 16
c.addi16sp sp, 16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x16, -1587
divuw x13, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x16
fli.s f19, 1.25
csrrs x20, fflags, x0
rem x16, x17, x14
fcvt.d.s f14, f14
csrrs x16, fflags, x0
slli x16, x14, 24
fleq.s x16, f20, f20
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
fmaxm.d f14, f20, f19
csrrs x17, fflags, x0
srliw x13, x20, 22
fmaxm.s f20, f15, f20
csrrs x16, fflags, x0
fclass.d x17, f16
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x16, x19, 60
srai x20, x13, 56
fence.i
c.or x14, x14
c.subw x13, x14
fcvt.wu.d x17, f13, dyn
csrrs x20, fflags, x0
fli.s f16, 0.375
csrrs x13, fflags, x0
fcvt.w.d x19, f19, dyn
csrrs x20, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
csrrci x15, instret, 16
fence.i
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x16
fdiv.d f17, f15, f18, rup
csrrs x19, fflags, x0
li x17, 16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, fflags, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 63
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f19, f20, f19
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
fnmadd.d f17, f15, f15, f13, dyn
csrrs x17, fflags, x0
fmadd.s f14, f13, f16, f14, dyn
csrrs x13, fflags, x0
lui x13, 270336
fence.i
fcvt.d.lu f19, x17, dyn
csrrs x16, fflags, x0
li x12, 2415919048
lh x17, 9(x12)
fence.i
fsqrt.d f15, f15, rmm
csrrs x16, fflags, x0
c.xor x13, x13
fsgnj.d f17, f18, f15
csrrs x15, fflags, x0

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