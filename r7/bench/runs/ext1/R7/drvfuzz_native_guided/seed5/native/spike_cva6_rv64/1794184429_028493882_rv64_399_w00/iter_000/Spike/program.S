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
li x13, 0xcf92c1da5f4776b6
li x14, 0x41c5d5bdc2c1738d
li x15, 0xbce175c2e54034c8
li x16, 0x175efcf90388428a
li x17, 0x606240b68f2d42b8
li x18, 0xd2cae0f33c07e965
li x19, 0x66d8c7a8191cc90a
li x20, 0x198e6fa0f06b4b14
li x8, 0x42093dcf8eeab3c9
fmv.d.x f13, x8
li x8, 0xd0558149724e3aa2
fmv.d.x f14, x8
li x8, 0xf795747ae6d32c5b
fmv.d.x f15, x8
li x8, 0x116cc606c81ca48d
fmv.d.x f16, x8
li x8, 0x5340096e997fefef
fmv.d.x f17, x8
li x8, 0x2e38fc16766534a2
fmv.d.x f18, x8
li x8, 0xa19561d2a39c9d20
fmv.d.x f19, x8
li x8, 0xdf5849ea2630c0cf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7486f7a2a943a8f1
sd x10, 0(x9)
li x10, 0x93b274445c9bb4d7
sd x10, 8(x9)
li x10, 0xeea6e374d38b4ff4
sd x10, 16(x9)
li x10, 0x628a9643c05d102
sd x10, 24(x9)
li x10, 0x9b222e4d76354f7
sd x10, 32(x9)
li x10, 0xb3458a71350e6898
sd x10, 40(x9)
li x10, 0x2c43a7c71707edc
sd x10, 48(x9)
li x10, 0x231bce23ae6616a4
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
fltq.d x16, f13, f13
csrrs x19, fflags, x0
fence.i
csrrci x15, cycle, 17
li x2, 2415919064
c.lwsp x16, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fsqrt.s f18, f16, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x20, -31
subw x19, x17, x19
fmadd.s f14, f14, f13, f16, rmm
csrrs x14, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
mul x14, x19, x19
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 13(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.s x16, f19, f14
csrrs x16, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -4186482707580687953
csrrs x20, mtval2, x17
c.slli x16, 6
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fence iow, iorw
fcvt.d.lu f13, x18, dyn
csrrs x18, fflags, x0
fltq.d x20, f17, f14
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x13
fnmsub.d f18, f18, f17, f14, rup
csrrs x16, fflags, x0
fround.s f13, f13, rup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
slli x14, x17, 56
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, dyn
csrrs x13, fflags, x0
fle.d x15, f18, f15
csrrs x18, fflags, x0
fmv.d.x f14, x14
csrrs x15, fflags, x0
fsgnjn.s f15, f14, f14
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919038
lb x19, 16(x8)
c.addiw x20, -25
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f13, f18, f18
csrrs x15, fflags, x0
fsgnjx.d f16, f18, f14
csrrs x13, fflags, x0
li x2, 2415919071
c.ldsp x20, 16(sp)
fcvt.lu.s x14, f20, rdn
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
remu x18, x13, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x16
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x18, fflags, x0
srai x19, x14, 20
c.addiw x20, 11
subw x13, x13, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x14
fmaxm.s f18, f18, f14
csrrs x13, fflags, x0
add x14, x15, x14
divuw x14, x15, x13
csrrci x16, dpc, 6
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 15(x10)
fcvt.d.lu f19, x16, rup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x19
ori x16, x16, 1572
c.lui x13, 0x1f
mulw x15, x20, x18
fcvt.s.lu f18, x16, rdn
csrrs x13, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 15(x8)
fence.i
c.srli x14, 60
fmul.d f14, f19, f20, rmm
csrrs x14, fflags, x0
fcvtmod.w.d x13, f13, rtz
csrrs x15, fflags, x0
div x16, x18, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -159
fli.d f13, 8.0
csrrs x13, fflags, x0
c.li x14, -3
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x17, x20
and x15, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
srli x13, x20, 35
li x10, 2415919063
c.sd x14, 8(x10)
li x10, 2415919052
sb x15, 3(x10)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x10)
c.ebreak
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x17
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 9(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x13, x18
li x18, -4257765976258270824
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x18, cycle, x18
mulw x14, x20, x17
fence.i
fadd.s f18, f14, f20, dyn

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