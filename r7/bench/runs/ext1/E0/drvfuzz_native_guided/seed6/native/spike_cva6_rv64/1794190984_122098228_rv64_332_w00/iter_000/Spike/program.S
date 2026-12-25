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
li x13, 0x6df657d2a7f8bddf
li x14, 0xe8369f09bcb0735a
li x15, 0x381edca069e8a061
li x16, 0x2c51f28f68b0e945
li x17, 0x431e13e5f5c89960
li x18, 0xb9887269ab1168be
li x19, 0x4d8d8e9efe29919f
li x20, 0xed9514b1dce1b4bb
li x8, 0x10e3ab144a50caa4
fmv.d.x f13, x8
li x8, 0xf51c39972a5cabf9
fmv.d.x f14, x8
li x8, 0x82c7366f8c8f6db8
fmv.d.x f15, x8
li x8, 0xfeaa320dc34a376c
fmv.d.x f16, x8
li x8, 0xc615fd198ea86f03
fmv.d.x f17, x8
li x8, 0x54c920297322a619
fmv.d.x f18, x8
li x8, 0xa7669209b8aa9c2d
fmv.d.x f19, x8
li x8, 0xd71db2ec9dedfc63
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5944de4d6f77dc01
sd x10, 0(x9)
li x10, 0xe9e750fe043f5383
sd x10, 8(x9)
li x10, 0x1738c30c5ba89f6
sd x10, 16(x9)
li x10, 0x7f1c31030155b898
sd x10, 24(x9)
li x10, 0x46fa87ca96ec98a6
sd x10, 32(x9)
li x10, 0x17515e323c74b2c9
sd x10, 40(x9)
li x10, 0x4a8991d7575abb5
sd x10, 48(x9)
li x10, 0x33641fef70698e66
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
csrrwi x14, dcsr, 19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x13, x14
fence.i
fadd.d f20, f20, f17, rdn
csrrs x17, fflags, x0
fround.d f16, f17, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
c.lui x13, 0xfffe3
c.addi16sp sp, 16
li x12, 2415919054
sh x18, 14(x12)
fltq.d x19, f17, f15
csrrs x16, fflags, x0
li x10, 2415919067
sw x14, 8(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f15, f18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x16, x15, x15
li x12, 2415919059
lbu x15, 12(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.d f15, f18, f20, f15, dyn
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x20, x19
fcvt.s.wu f14, x13, rmm
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 2
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4282126219 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2665658734 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x20, x14
fleq.d x19, f20, f17
csrrs x14, fflags, x0
c.and x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 4
fmax.d f20, f14, f13
csrrs x15, fflags, x0
c.addw x13, x14
fround.s f16, f18, rdn
csrrs x17, fflags, x0
c.li x14, -3
li x9, 2415919063
lh x17, 0(x9)
feq.s x15, f18, f13
csrrs x14, fflags, x0
fdiv.d f18, f18, f17, dyn
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x17
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 16(x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
slt x16, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmin.d f14, f18, f14
csrrs x13, fflags, x0
fcvt.d.lu f16, x20, dyn
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x17
fminm.s f17, f20, f13
csrrs x14, fflags, x0
mulhsu x19, x19, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x17
c.mv x15, x14
fence io, orw
mulw x15, x20, x14
li x14, -6272549946240793218
csrrw x17, dscratch0, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fcvt.d.wu f15, x17
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, rmm
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x15
li x11, 2415919057
fsw f20, 15(x11)
csrrs x19, fflags, x0
fmv.w.x f17, x13
csrrs x15, fflags, x0
fence.i
li x11, 2415919032
sh x17, 16(x11)
li x12, 2415919056
c.ld x13, 16(x12)
fli.s f17, 0x1.0p-4
csrrs x16, fflags, x0
fence.i
li x2, 2415919042
c.swsp x20, 12(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x14
addiw x17, x14, -288
mulhsu x15, x13, x14
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 3(x12)
slti x19, x17, -1046
li x19, 29
li x19, 1 # SDModel boundary_value: integer boundary operand
csrrw x14, fflags, x19
li x9, 2415919062
lwu x20, 10(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
divu x16, x17, x19
li x12, 2415919037
c.ld x14, 8(x12)
fsub.d f19, f18, f15, rup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 683448560 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 348930452 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f13, f18, f19
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
c.li x13, -7
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x16, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sltu x17, x16, x17
fround.s f20, f14, rtz
csrrs x15, fflags, x0
div x20, x13, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x13, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup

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