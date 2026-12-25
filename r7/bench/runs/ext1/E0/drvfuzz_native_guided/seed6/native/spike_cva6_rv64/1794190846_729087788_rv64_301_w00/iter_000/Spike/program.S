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
li x13, 0xe16bae33e8962749
li x14, 0xea988aac9301c4b2
li x15, 0xf7d4d02135a32f85
li x16, 0x4a0558f78e27168f
li x17, 0xc5295ef6e41bdbbe
li x18, 0xde08f17f5103f034
li x19, 0x83305e59697dacd0
li x20, 0xcb24c56bf491b375
li x8, 0x4c066d9ad3478a35
fmv.d.x f13, x8
li x8, 0x8e66af036cdee891
fmv.d.x f14, x8
li x8, 0xa61299f0063fe7d1
fmv.d.x f15, x8
li x8, 0x40812648d557211a
fmv.d.x f16, x8
li x8, 0x304ac9e28d714df7
fmv.d.x f17, x8
li x8, 0xe492ebf05606d311
fmv.d.x f18, x8
li x8, 0xb4d39820db74e4ad
fmv.d.x f19, x8
li x8, 0x3586ab415bb1ca8c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb23dd0a2fa8d4687
sd x10, 0(x9)
li x10, 0xa6690976555d4c35
sd x10, 8(x9)
li x10, 0x78733cde22c68316
sd x10, 16(x9)
li x10, 0x98718cf7ef9f63f2
sd x10, 24(x9)
li x10, 0x21dfaaf47fa4ffa3
sd x10, 32(x9)
li x10, 0xb8d0bac0af2bd16b
sd x10, 40(x9)
li x10, 0x7cf0a87d29422d05
sd x10, 48(x9)
li x10, 0xd28faa2b44010a35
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
c.ebreak
fli.s f16, 0.75
csrrs x15, fflags, x0
mulh x19, x16, x14
fmaxm.d f16, f20, f14
csrrs x15, fflags, x0
slliw x14, x13, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x15, 1380
fence.i
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 9(x12)
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addi x19, -19
fcvtmod.w.d x13, f16, rtz
csrrs x17, fflags, x0
fsgnjx.d f17, f19, f13
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x20, f15, rtz
csrrs x16, fflags, x0
fmsub.d f15, f16, f19, f16, dyn
csrrs x13, fflags, x0
fence.i
fnmsub.s f20, f13, f16, f13, rtz
csrrs x15, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x17, x15
fence.i
li x2, 2415919033
c.swsp x17, 4(sp)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, rne
csrrs x15, fflags, x0
fnmsub.s f14, f14, f14, f20, dyn
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x20, x18
flt.s x13, f15, f15
csrrs x19, fflags, x0
fence.i
fcvt.s.lu f14, x16, dyn
csrrs x20, fflags, x0
fli.s f15, 128.0
csrrs x15, fflags, x0
mulw x16, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x16, x19
c.add x14, x17
fle.d x14, f17, f18
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x13
li x11, 2415919059
fsd f16, 10(x11)
csrrs x13, fflags, x0
fmv.x.d x16, f19
csrrs x13, fflags, x0
li x15, 54
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x15, fcsr, x15
csrrsi x16, instret, 0
li x8, 2415919059
sb x16, 14(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919060
c.sw x13, 12(x12)
li x10, 2415919070
fsw f20, 13(x10)
csrrs x13, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 15(x9)
li x16, -297268932206327426
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x15, cycle, x16
c.addw x15, x14
c.ebreak
feq.d x17, f17, f17
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x17
csrrs x17, fflags, x0
fence.i
li x2, 2415919064
c.sdsp x13, 0(sp)
froundnx.d f20, f20, rne
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x13, x13, x20
fadd.d f15, f17, f16, rne
csrrs x17, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 8(x10)
c.addw x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x18, x16, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x20
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 5(x9)
csrrs x20, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x19
c.li x19, 1
c.and x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
remw x15, x15, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x19
fence.i
fnmadd.s f20, f13, f20, f20, rne
csrrs x15, fflags, x0
li x12, 2415919049
sd x13, 0(x12)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x18, x15, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.w.d x17, f19, dyn
csrrs x20, fflags, x0
fsgnj.s f15, f13, f16
csrrs x19, fflags, x0
fcvt.lu.s x18, f15, rne
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 51
froundnx.s f14, f16, dyn
csrrs x13, fflags, x0
c.slli x13, 17
fsgnjx.d f14, f17, f19
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x17
sltu x16, x18, x17
c.addi x20, -31
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x14, x13, -852
flt.s x20, f14, f13
csrrs x19, fflags, x0
csrrsi x18, dcsr, 13
fltq.s x18, f13, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup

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